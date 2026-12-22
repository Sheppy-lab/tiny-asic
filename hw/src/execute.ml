(* Executes one instruction: works out the thread's next state and what the instruction
   does to the rest of the machine. Purely combinational. Mirrors [execute] in the
   reference model. *)
open! Core
open! Hardcaml
open! Signal
open Spec
open State

module I = struct
  type 'a t =
    { th : 'a Thread.t (** the thread, after this cycle's deadline step *)
    ; instr : 'a [@bits instruction_bits]
    ; pin_in : 'a [@bits pin_bits]
    ; pin_out : 'a [@bits pin_bits]
    ; pin_oe : 'a [@bits bidirectional_bits]
    ; open_drain : 'a [@bits bidirectional_bits]
    ; cfg_rdata : 'a [@bits word_bits]
    ; cfg_busy : 'a (** the host is using the configuration space in this cycle *)
    ; program_busy : 'a (** the host is using the program memory in this cycle *)
    ; deadline_now : 'a (** the thread's deadline is this very cycle *)
    ; pin_base : 'a [@bits pin_index_bits]
    (** the thread's offsets: added to the instruction's pin and clock numbers *)
    ; clock_base : 'a [@bits clock_index_bits]
    ; pull_data : 'a [@bits word_bits] (** the next word from the host *)
    ; pull_empty : 'a
    ; push_full : 'a
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { next : 'a Thread.t (** the thread's next state *)
    ; commit : 'a (** the changes in [committed] are applied in this cycle *)
    ; committed : 'a Staged.t
    ; cfg_addr : 'a [@bits Isa.field_bits Isa.Layout.cfg_addr]
    ; cfg_write : 'a
    ; cfg_wdata : 'a [@bits word_bits]
    ; push : 'a (** send [push_data] to the host *)
    ; push_data : 'a [@bits word_bits]
    ; pull : 'a (** take [pull_data] *)
    ; uses_memory : 'a
    (** the instruction reads or writes a memory cell, whether or not it can run in this
        cycle: decoded from the instruction alone, because it steers the memory's address *)
    ; memory_store : 'a (** ... it writes [cfg_wdata] to the cell *)
    ; memory_cell : 'a [@bits Int.ceil_log2 Params.memory_cells]
    ; memory_reg : 'a [@bits reg_index_bits] (** the register a read is for *)
    ; thread_ctrl : 'a (** a [start] or [stop] runs ... *)
    ; thread_offset : 'a [@bits thread_index_bits]
    (** ... for the thread this many after the one that executes, *)
    ; thread_run : 'a (** to start it at [thread_pc]; otherwise, to stop it *)
    ; thread_pc : 'a [@bits pc_bits]
    ; serial : 'a (** an [in] or [out] runs: [serial_bit] is the bit of its first pin *)
    ; serial_from_out : 'a
    ; serial_bit : 'a
    }
  [@@deriving hardcaml]
end

let ( <<: ) a by = log_shift ~f:sll a ~by
let ( >>: ) a by = log_shift ~f:srl a ~by

(** Stages changes to pins on top of what the thread has staged already. For each pin,
    at most one of [low], [high], [release] and [toggle] is set. Mirrors [stage_pin] in
    the reference model. *)
let stage_pins (i : _ I.t) ~low ~high ~release ~toggle : _ Staged.t =
  let staged = i.th.staged in
  let pins =
    List.init Params.num_pins ~f:(fun pin ->
      let bidirectional = pin < Params.num_bidirectional_pins in
      let open_drain = if bidirectional then i.open_drain.:(pin) else gnd in
      let is_high =
        let driven_high = mux2 staged.mask.:(pin) staged.value.:(pin) i.pin_out.:(pin) in
        if bidirectional
        then (
          let released = ~:(mux2 staged.oe_mask.:(pin) staged.oe.:(pin) i.pin_oe.:(pin)) in
          mux2 open_drain released driven_high)
        else driven_high
      in
      let low = low.:(pin) |: (toggle.:(pin) &: is_high) in
      let high = high.:(pin) |: (toggle.:(pin) &: ~:is_high) in
      let drive_high = high &: ~:open_drain in
      let release = release.:(pin) |: (high &: open_drain) in
      let drive = low |: drive_high in
      let value = drive_high |: (staged.value.:(pin) &: ~:low) in
      let mask = staged.mask.:(pin) |: drive in
      if bidirectional
      then
        ( value
        , mask
        , Some (drive |: (staged.oe.:(pin) &: ~:release))
        , Some (staged.oe_mask.:(pin) |: drive |: release) )
      else value, mask, None, None)
  in
  { staged with
    value = concat_lsb (List.map pins ~f:(fun (value, _, _, _) -> value))
  ; mask = concat_lsb (List.map pins ~f:(fun (_, mask, _, _) -> mask))
  ; oe = concat_lsb (List.filter_map pins ~f:(fun (_, _, oe, _) -> oe))
  ; oe_mask = concat_lsb (List.filter_map pins ~f:(fun (_, _, _, oe_mask) -> oe_mask))
  }
;;

let create scope (i : _ I.t) : _ O.t =
  let th = i.th in
  let module L = Isa.Layout in
  let module Code = Isa.Opcode in
  let field (hi, lo) = i.instr.:[hi, lo] in
  let reg_value index = mux index th.regs in
  let%hw opcode = field L.opcode in
  let alu_fn = field L.alu_fn in
  let br_cond = field L.br_cond in
  let is code = opcode ==:. code in
  let op_nop = is Code.nop in
  let op_wait = is Code.wait in
  let op_li = is Code.li in
  let op_alu = is Code.alu &: (alu_fn <:. List.length Isa.Alu.all) in
  let op_set = is Code.set in
  let op_out = is Code.out in
  let op_in = is Code.in_ in
  let op_jmp = is Code.jmp in
  let op_br = is Code.br &: (br_cond <:. List.length Isa.Cond.all) in
  let op_djnz = is Code.djnz in
  let op_jpin = is Code.jpin in
  let op_jev = is Code.jev in
  let op_jfifo = is Code.jfifo in
  let op_jal = is Code.jal in
  let op_jr = is Code.jr in
  let op_load = is Code.load in
  let op_store = is Code.store in
  let uses_memory = op_load |: op_store in
  let op_use = is Code.use in
  let op_cfg_write = is Code.cfg_write in
  let op_cfg_read = is Code.cfg_read in
  let op_thread = is Code.thread in
  let op_push = is Code.push in
  let op_pull = is Code.pull in
  let op_rebase = is Code.rebase in
  let op_halt = is Code.halt in
  let%hw op_illegal =
    ~:(reduce
         ~f:( |: )
         [ op_nop
         ; op_wait
         ; op_li
         ; op_alu
         ; op_set
         ; op_out
         ; op_in
         ; op_jmp
         ; op_br
         ; op_djnz
         ; op_jpin
         ; op_jev
         ; op_jfifo
         ; op_jal
         ; op_jr
         ; op_load
         ; op_store
         ; op_use
         ; op_cfg_write
         ; op_cfg_read
         ; op_thread
         ; op_push
         ; op_pull
         ; op_rebase
         ; op_halt
         ])
  in
  let stops = op_halt |: op_illegal in
  (* {1 Time: instructions that look at pins}

     They wait for the deadline. On a fresh timebase the deadline is now. *)
  let needs_snapshot = op_in |: op_jpin |: op_jev in
  let%hw wait_for_deadline = needs_snapshot &: th.armed in
  let%hw fresh_snapshot = needs_snapshot &: ~:(th.armed) &: th.fresh in
  let snapshot = mux2 fresh_snapshot i.pin_in th.snapshot in
  let ev = th.ev &: ~:fresh_snapshot in
  let elapsed = mux2 fresh_snapshot (zero word_bits) th.elapsed in
  let clock = mux2 (fresh_snapshot &: th.staged.clock_valid) th.staged.clock th.clock in
  (* {1 Registers} *)
  let reg_a = field L.br_ra in
  let reg_b = field L.br_rb in
  let () = assert (Poly.equal L.br_ra L.cfg_reg) in
  let () = assert (Poly.equal L.br_ra L.mem_reg && Poly.equal L.br_rb L.mem_addr) in
  let a = reg_value reg_a in
  let b = reg_value reg_b in
  (* A load or store can add one to the register that holds the cell number. The word a
     load reads comes a cycle later, by another way (see the thread unit). *)
  let increments = uses_memory &: field L.mem_increment in
  let osr = List.nth_exn th.regs (Isa.Reg.to_int Osr) in
  let isr = List.nth_exn th.regs (Isa.Reg.to_int Isr) in
  let%hw alu_result =
    let a = reg_value (field L.alu_rs) in
    let b =
      mux2
        (field L.alu_is_imm)
        (uresize (field L.alu_imm) ~width:word_bits)
        (reg_value (field L.alu_rt))
    in
    let shift = b.:[3, 0] in
    let result (fn : Isa.Alu.t) =
      match fn with
      | Add -> a +: b
      | Sub -> a -: b
      | And -> a &: b
      | Or -> a |: b
      | Xor -> a ^: b
      | Shl -> a <<: shift
      | Shr -> a >>: shift
    in
    mux
      alu_fn
      (List.sort Isa.Alu.all ~compare:(Comparable.lift Int.compare ~f:Isa.Alu.to_int)
       |> List.map ~f:result)
  in
  (* Shifting [count] bits: [count - 1] is what the instruction holds, 0 to 15. *)
  let%hw pin = field L.pin +: i.pin_base in
  let count_minus_1 = field L.io_count_minus_1 in
  let msb_first = field L.io_msb_first in
  let count_mask =
    List.init word_bits ~f:(fun index -> count_minus_1 >=:. index) |> concat_lsb
  in
  let shift_right_count v = srl (v >>: count_minus_1) ~by:1 in
  let shift_left_count v = sll (v <<: count_minus_1) ~by:1 in
  let sixteen_minus_count = ~:count_minus_1 in
  (* [out]: the bits leaving osr, bit 0 for the first pin. *)
  let%hw out_bits = mux2 msb_first (osr >>: sixteen_minus_count) (osr &: count_mask) in
  let osr_next = mux2 msb_first (shift_left_count osr) (shift_right_count osr) in
  (* [in]: the sampled pins entering isr, bit 0 from the first pin. *)
  let%hw in_bits = log_shift ~f:rotr snapshot ~by:pin &: count_mask in
  let isr_next =
    mux2
      msb_first
      (shift_left_count isr |: in_bits)
      (shift_right_count isr |: (in_bits <<: sixteen_minus_count))
  in
  let djnz_value = a -:. 1 in
  let write_reg =
    priority_select_with_default
      ~default:(zero reg_index_bits)
      [ { With_valid.valid = op_li; value = field L.li_rd }
      ; { With_valid.valid = op_alu; value = field L.alu_rd }
      ; { With_valid.valid = op_out; value = of_unsigned_int ~width:reg_index_bits (Isa.Reg.to_int Osr) }
      ; { With_valid.valid = op_in; value = of_unsigned_int ~width:reg_index_bits (Isa.Reg.to_int Isr) }
      ; { With_valid.valid = op_djnz |: op_cfg_read |: op_pull |: op_jal; value = reg_a }
      ; { With_valid.valid = increments; value = reg_b }
      ]
  in
  let write_data =
    priority_select_with_default
      ~default:(zero word_bits)
      [ { With_valid.valid = op_li; value = field L.li_imm }
      ; { With_valid.valid = op_alu; value = alu_result }
      ; { With_valid.valid = op_out; value = osr_next }
      ; { With_valid.valid = op_in; value = isr_next }
      ; { With_valid.valid = op_djnz; value = djnz_value }
      ; { With_valid.valid = op_cfg_read; value = i.cfg_rdata }
      ; { With_valid.valid = op_pull; value = i.pull_data }
      ; { With_valid.valid = op_jal; value = uresize (th.pc +:. 1) ~width:word_bits }
      ; { With_valid.valid = increments; value = b +:. 1 }
      ]
  in
  let writes_reg =
    op_li |: op_alu |: op_out |: op_in |: op_djnz |: op_cfg_read |: op_pull |: op_jal |: increments
  in
  let regs =
    List.mapi th.regs ~f:(fun index value ->
      mux2 (writes_reg &: (write_reg ==:. index)) write_data value)
  in
  (* {1 Program counter} *)
  let%hw taken =
    let condition (cond : Isa.Cond.t) =
      match cond with
      | Eq -> a ==: b
      | Ne -> a <>: b
      | Ltu -> a <: b
      | Geu -> a >=: b
      | Z -> a ==:. 0
      | Nz -> a <>:. 0
    in
    let level = field L.jump_level in
    op_jmp
    |: op_jal
    |: op_jr
    |: (op_br
        &: mux
             br_cond
             (List.sort Isa.Cond.all ~compare:(Comparable.lift Int.compare ~f:Isa.Cond.to_int)
              |> List.map ~f:condition))
    |: (op_djnz &: (djnz_value <>:. 0))
    |: (op_jpin &: (mux pin (bits_lsb snapshot) ==: level))
    |: (op_jev &: (ev ==: level))
    |: (op_jfifo &: (mux2 (field L.fifo_to_host) ~:(i.push_full) ~:(i.pull_empty) ==: level))
  in
  let pc =
    mux2 stops th.pc
    @@ mux2 taken (mux2 op_jr a.:[pc_bits - 1, 0] (field L.target)) (th.pc +:. 1)
  in
  (* {1 Pins and clock: what the instruction stages} *)
  let staged =
    let pin_is = binary_to_onehot pin in
    let level = field L.set_level in
    let set (l : Isa.Level.t) = mux2 (op_set &: (level ==:. Isa.Level.to_int l)) pin_is (zero pin_bits) in
    let out_pins = mux2 op_out (log_shift ~f:rotl count_mask ~by:pin) (zero pin_bits) in
    let out_levels = log_shift ~f:rotl out_bits ~by:pin in
    let staged =
      stage_pins
        i
        ~low:(set Low |: (out_pins &: ~:out_levels))
        ~high:(set High |: (out_pins &: out_levels))
        ~release:(set Release)
        ~toggle:(set Toggle)
    in
    let staged =
      { staged with
        clock_valid = staged.clock_valid |: op_use
      ; clock = mux2 op_use (field L.use_clock +: i.clock_base) staged.clock
      ; restart = mux2 op_use (field L.use_restart) staged.restart
      }
    in
    (* A fresh snapshot has just applied everything staged. *)
    Staged.Of_signal.mux2 fresh_snapshot (Staged.Of_signal.zero ()) staged
  in
  let staged_is_empty =
    (staged.mask ==:. 0) &: (staged.oe_mask ==:. 0) &: ~:(staged.clock_valid)
  in
  (* {1 Configuration space}

     The thread's clock offset moves the addresses of a clock's own registers. *)
  let%hw cfg_addr =
    let addr = field L.cfg_addr in
    let bits = width addr in
    let moved ~first ~per_clock =
      (* The addresses [first] to [first + num_clocks * per_clock - 1]. *)
      let low = Int.ceil_log2 per_clock in
      let high = low + clock_index_bits in
      assert (Int.is_pow2 per_clock && first % (1 lsl high) = 0);
      let clock = addr.:[high - 1, low] +: i.clock_base in
      ( addr.:[bits - 1, high] ==:. first lsr high
      , concat_msb
          ([ addr.:[bits - 1, high]; clock ] @ if low = 0 then [] else [ addr.:[low - 1, 0] ]) )
    in
    let is_clock_reg, clock_reg = moved ~first:0 ~per_clock:(List.length Cfg.Clock_reg.all) in
    let is_clock_out, clock_out = moved ~first:Cfg.Clock_out.base ~per_clock:1 in
    mux2 is_clock_reg clock_reg @@ mux2 is_clock_out clock_out addr
  in
  (* {1 Things that can make the instruction wait} *)
  let uses_cfg = op_cfg_write |: op_cfg_read in
  let%hw stall =
    (uses_cfg &: i.cfg_busy)
    |: (op_push &: i.push_full)
    |: (op_pull &: i.pull_empty)
    |: (uses_memory &: i.program_busy)
  in
  (* {1 Time: the duration} *)
  let dur = field L.dur in
  let%hw has_duration = ~:stops &: (op_wait |: (dur <>:. 0)) in
  let%hw duration =
    mux2 op_wait (field L.wait_ticks)
    @@ mux2
         (dur >=:. Isa.dur_field_first_reg)
         (reg_value dur.:[reg_index_bits - 1, 0])
         (uresize dur ~width:word_bits)
  in
  let () = assert (Isa.dur_field_first_reg % Params.num_regs = 0) in
  let fresh = (th.fresh &: ~:fresh_snapshot) |: (op_rebase &: ~:(th.armed)) in
  (* On time: stop here until the deadline, which then starts this duration. *)
  let%hw seal = has_duration &: th.armed in
  (* No deadline is pending: it has passed, or the timebase is fresh. Whatever is staged
     is applied now. *)
  let%hw commit_now = has_duration &: ~:(th.armed) in
  let late = ~:fresh &: ~:(i.deadline_now) &: ~:staged_is_empty in
  let missed = ~:fresh &: (duration <>:. 0) &: (elapsed >=: duration) in
  let executed =
    { th with
      halted = stops
    ; fault = th.fault |: op_illegal
    ; pc
    ; regs
    ; clock = mux2 (commit_now &: staged.clock_valid) staged.clock clock
    ; elapsed = mux2 (commit_now &: (fresh |: missed)) (zero word_bits) elapsed
    ; target = mux2 commit_now duration th.target
    ; armed = th.armed |: commit_now
    ; sealed = th.sealed |: seal
    ; next_valid = th.next_valid |: seal
    ; next_dur = mux2 seal duration th.next_dur
    ; fresh = fresh &: ~:commit_now
    ; relaxed = th.relaxed |: (op_rebase &: th.armed)
    ; overrun = th.overrun |: (commit_now &: (late |: missed))
    ; ev = ev &: ~:(commit_now &: fresh)
    ; snapshot = mux2 (commit_now &: fresh) i.pin_in snapshot
    ; staged = Staged.Of_signal.mux2 commit_now (Staged.Of_signal.zero ()) staged
    }
  in
  let waiting = { th with sealed = vdd; next_valid = gnd } in
  let runs = ~:wait_for_deadline &: ~:stall in
  { next =
      Thread.Of_signal.mux2 wait_for_deadline waiting @@ Thread.Of_signal.mux2 stall th executed
  ; commit = runs &: (fresh_snapshot |: commit_now)
  ; committed = Staged.Of_signal.mux2 fresh_snapshot th.staged staged
  ; cfg_addr
  ; cfg_write = runs &: op_cfg_write
  ; cfg_wdata = a
  ; push = runs &: op_push
  ; push_data = a
  ; pull = runs &: op_pull
  ; uses_memory
  ; memory_store = op_store
  ; memory_cell = b.:[Int.ceil_log2 Params.memory_cells - 1, 0]
  ; memory_reg = reg_a
  ; thread_ctrl = runs &: op_thread
  ; thread_offset = field L.thread_offset
  ; thread_run = field L.thread_run
  ; thread_pc = field L.target
  ; serial = runs &: (op_in |: op_out)
  ; serial_from_out = op_out
  ; serial_bit = mux2 op_out out_bits.:(0) in_bits.:(0)
  }
;;

let hierarchical scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"execute" create
;;
