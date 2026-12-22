(* The machine without its program memory: clock objects, threads, the shared execute
   stage, pins, FIFOs and the host's registers. Mirrors [step_host] in the reference
   model (hw/spec/model.ml), which is the description of what all this does. *)
open! Core
open! Hardcaml
open! Signal
open Spec
open State

(** The host's access in this cycle. See hw/spec/host.ml. *)
module Host_bus = struct
  type 'a t =
    { valid : 'a
    ; write : 'a
    ; addr : 'a [@bits Host.addr_bits]
    ; wdata : 'a [@bits Host.data_bits]
    }
  [@@deriving hardcaml]
end

(** To the program memory, which gives the word at [addr] in the next cycle. *)
module Program_port = struct
  type 'a t =
    { addr : 'a [@bits pc_bits]
    ; write : 'a [@bits instruction_bits / word_bits]
    (** bit 0: write the low half of the word, bit 1: the high half *)
    ; wdata : 'a [@bits instruction_bits]
    }
  [@@deriving hardcaml]
end

(** Every register of the machine, for the tests to compare with the reference model. *)
module All_state = struct
  type 'a t =
    { sync0 : 'a [@bits pin_bits]
    ; pin_in : 'a [@bits pin_bits]
    ; prev_in : 'a [@bits pin_bits]
    ; pin_out : 'a [@bits pin_bits]
    ; pin_oe : 'a [@bits bidirectional_bits]
    ; open_drain : 'a [@bits bidirectional_bits]
    ; slot : 'a [@bits slot_index_bits]
    ; slot_table : 'a list [@length Params.num_slots] [@bits thread_index_bits]
    ; ex_valid : 'a
    ; ex_thread : 'a [@bits thread_index_bits]
    ; ex_instr : 'a [@bits instruction_bits] (** zero unless [ex_valid] *)
    ; clocks : 'a Clock.t list [@length Params.num_clocks]
    ; crcs : 'a Crc.t list [@length Params.num_crcs]
    ; threads : 'a Thread.t list [@length Params.num_threads]
    ; to_thread_count : 'a list [@length Params.num_threads] [@bits fifo_count_bits]
    ; to_host_count : 'a list [@length Params.num_threads] [@bits fifo_count_bits]
    ; lost : 'a [@bits Params.num_threads]
    ; bases : 'a list [@length Params.num_threads] [@bits Host.Thread_base.bits]
    ; load_valid : 'a (** a word read from the memory is on its way to a register *)
    ; load_thread : 'a [@bits thread_index_bits] (** zero unless [load_valid], like ... *)
    ; load_reg : 'a [@bits reg_index_bits]
    ; load_high_half : 'a
    }
  [@@deriving hardcaml]
end

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; pins : 'a [@bits pin_bits]
    (** the input pins, straight from the pads: bits 0-7 bidirectional, 8-15 inputs *)
    ; host : 'a Host_bus.t
    ; program_rdata : 'a [@bits instruction_bits]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { pin_out : 'a [@bits pin_bits] (** bits 0-7 bidirectional, 8-15 outputs *)
    ; pin_oe : 'a [@bits bidirectional_bits]
    ; host_rdata : 'a [@bits Host.data_bits]
    (** what the host read in the previous cycle; zero if it did not read *)
    ; program : 'a Program_port.t
    ; state : 'a All_state.t
    }
  [@@deriving hardcaml]
end

let () =
  assert (Int.is_pow2 Params.num_threads);
  assert (Int.is_pow2 Params.num_clocks);
  assert (Int.is_pow2 Params.num_slots);
  assert (Isa.field_bits Isa.Layout.cfg_addr = Int.ceil_log2 Host.cfg_size)
;;

let create scope ({ clocking; pins; host; program_rdata } : _ I.t) : _ O.t =
  let spec = Clocking.to_spec clocking in
  (* {1 Input pins}

     Two flip-flops bring each pin into the chip's clock domain. *)
  let%hw sync0 = reg spec pins in
  let%hw pin_in = reg spec sync0 in
  let%hw prev_in = reg spec pin_in in
  let rise = pin_in &: ~:prev_in in
  let fall = ~:pin_in &: prev_in in
  (* {1 The host's access} *)
  let host_in ~base ~size =
    assert (Int.is_pow2 size && base % size = 0);
    host.valid &: (host.addr.:[Host.addr_bits - 1, Int.ceil_log2 size] ==:. base / size)
  in
  let%hw host_cfg = host_in ~base:0 ~size:Host.cfg_size in
  let%hw host_program =
    host_in ~base:(Host.program ~addr:0) ~size:(1 lsl pc_bits)
  in
  let%hw host_thread_ctrl =
    host_in ~base:(Host.thread_ctrl ~thread:0) ~size:Params.num_threads
  in
  let%hw host_fifo = host_in ~base:(Host.fifo ~thread:0) ~size:Params.num_threads in
  let%hw host_thread_base =
    host_in ~base:(Host.thread_base ~thread:0) ~size:Params.num_threads
  in
  let host_at addr = host.valid &: (host.addr ==:. addr) in
  let%hw host_fifo_status = host_at Host.fifo_status in
  let%hw host_fifo_lost = host_at Host.fifo_lost in
  let%hw host_slot = host_in ~base:(Host.slot ~index:0) ~size:Params.num_slots in
  let host_thread = host.addr.:[thread_index_bits - 1, 0] in
  let host_word = host.wdata.:[word_bits - 1, 0] in
  (* A write to a thread's control register restarts or stops the thread, unless it says
     to keep the thread as it is. *)
  let host_writes_thread_ctrl = host_thread_ctrl &: host.write in
  let host_changes_thread =
    host_writes_thread_ctrl &: ~:(host.wdata.:(Host.Thread_ctrl.keep_bit))
  in
  (* {1 Signals defined further down} *)
  let%hw pin_out = wire pin_bits in
  let%hw pin_oe = wire bidirectional_bits in
  let clock_restart = wire Params.num_clocks in
  let ex = Execute.O.Of_signal.wires () in
  let load_valid = wire 1 in
  let load_thread = wire thread_index_bits in
  let load_reg = wire reg_index_bits in
  let load_high_half = wire 1 in
  let%hw ex_run = wire 1 in
  let%hw ex_valid = wire 1 in
  let%hw ex_thread = wire thread_index_bits in
  let executes index = ex_run &: (ex_thread ==:. index) in
  (* A thread's [start] or [stop] does to another thread, or to itself, what the host's
     write to that thread's control register does. If both come for one thread in one
     cycle, the host's is the one that counts. *)
  let%hw thread_changes_thread = ex_run &: ex.thread_ctrl in
  let%hw thread_changed = ex_thread +: ex.thread_offset in
  let host_changes index = host_changes_thread &: (host_thread ==:. index) in
  let thread_changes index = thread_changes_thread &: (thread_changed ==:. index) in
  (* {1 Configuration space}

     One port, which the host takes whenever it wants it; a thread instruction that needs
     it in the same cycle waits. *)
  let%hw cfg_addr = mux2 host_cfg host.addr.:[Int.ceil_log2 Host.cfg_size - 1, 0] ex.cfg_addr in
  let%hw cfg_write = mux2 host_cfg host.write (ex_run &: ex.cfg_write) in
  let%hw cfg_wdata = mux2 host_cfg host_word ex.cfg_wdata in
  let clock_reg_bits = Int.ceil_log2 (List.length Cfg.Clock_reg.all) in
  let cfg_is_clock = cfg_addr <:. Params.num_clocks * List.length Cfg.Clock_reg.all in
  let cfg_clock = cfg_addr.:[clock_reg_bits + clock_index_bits - 1, clock_reg_bits] in
  let clocks =
    List.init Params.num_clocks ~f:(fun index ->
      Clock_unit.hierarchical
        ~instance:[%string "clock_%{index#Int}"]
        scope
        { clocking
        ; pin_in
        ; rise
        ; fall
        ; restart = clock_restart.:(index)
        ; write = cfg_write &: cfg_is_clock &: (cfg_clock ==:. index)
        ; write_reg = cfg_addr.:[clock_reg_bits - 1, 0]
        ; write_out = cfg_write &: (cfg_addr ==:. Cfg.Clock_out.addr ~clock:index)
        ; write_data = cfg_wdata
        })
  in
  let cfg_in ~base ~size =
    assert (Int.is_pow2 size && base % size = 0);
    cfg_addr.:[width cfg_addr - 1, Int.ceil_log2 size] ==:. base / size
  in
  let crc_reg_bits = Int.ceil_log2 (List.length Cfg.Crc_reg.all) in
  let crc_regs = Params.num_crcs * List.length Cfg.Crc_reg.all in
  let cfg_is_crc = cfg_in ~base:Cfg.Crc_reg.base ~size:crc_regs in
  let cfg_is_clock_out = cfg_in ~base:Cfg.Clock_out.base ~size:Params.num_clocks in
  let crcs =
    List.init Params.num_crcs ~f:(fun index ->
      Crc_unit.hierarchical
        ~instance:[%string "crc_%{index#Int}"]
        scope
        { clocking
        ; write =
            cfg_write
            &: cfg_is_crc
            &: (cfg_addr.:[Int.ceil_log2 crc_regs - 1, crc_reg_bits] ==:. index)
        ; write_reg = cfg_addr.:[crc_reg_bits - 1, 0]
        ; write_data = cfg_wdata
        ; serial = ex_run &: ex.serial
        ; serial_from_out = ex.serial_from_out
        ; serial_bit = ex.serial_bit
        ; serial_thread = ex_thread
        })
  in
  let%hw open_drain =
    reg
      spec
      ~enable:(cfg_write &: (cfg_addr ==:. Cfg.open_drain))
      cfg_wdata.:[bidirectional_bits - 1, 0]
  in
  let%hw cfg_rdata =
    let clock_regs =
      List.concat_map clocks ~f:(fun clock ->
        List.sort
          Cfg.Clock_reg.all
          ~compare:(Comparable.lift Int.compare ~f:Cfg.Clock_reg.offset)
        |> List.map ~f:(function
          | Limit -> clock.state.limit
          | Ctrl -> clock.state.ctrl
          | Phase -> clock.state.phase
          | Capture -> clock.state.capture))
    in
    let crc_regs =
      List.concat_map crcs ~f:(fun crc ->
        List.sort Cfg.Crc_reg.all ~compare:(Comparable.lift Int.compare ~f:Cfg.Crc_reg.offset)
        |> List.map ~f:(function
          | Value -> crc.state.value
          | Poly -> crc.state.poly
          | Ctrl -> uresize crc.state.ctrl ~width:word_bits
          | Feed -> zero word_bits))
    in
    let clock_outs =
      (* The layout of [Cfg.Clock_out]. *)
      List.map clocks ~f:(fun clock ->
        let () = assert (snd Cfg.Clock_out.Layout.all = 0) in
        clock.state.level @: uresize clock.state.out ~width:(word_bits - 1))
    in
    mux2 cfg_is_clock (mux cfg_addr.:[clock_reg_bits + clock_index_bits - 1, 0] clock_regs)
    @@ mux2 cfg_is_crc (mux cfg_addr.:[Int.ceil_log2 (List.length crc_regs) - 1, 0] crc_regs)
    @@ mux2 cfg_is_clock_out (mux cfg_addr.:[clock_index_bits - 1, 0] clock_outs)
    @@ mux2 (cfg_addr ==:. Cfg.open_drain) (uresize open_drain ~width:word_bits)
    @@ mux2 (cfg_addr ==:. Cfg.pins_now) pin_in
    @@ mux2 ((cfg_addr ==:. Cfg.out_set) |: (cfg_addr ==:. Cfg.out_clear)) pin_out
    @@ mux2
         ((cfg_addr ==:. Cfg.drive_set) |: (cfg_addr ==:. Cfg.drive_clear))
         (uresize pin_oe ~width:word_bits)
         (zero word_bits)
  in
  (* Each thread's pin and clock offsets, which only the host changes. *)
  let bases =
    List.init Params.num_threads ~f:(fun index ->
      reg
        spec
        ~enable:(host_thread_base &: host.write &: (host_thread ==:. index))
        host.wdata.:[Host.Thread_base.bits - 1, 0])
  in
  let () =
    let module B = Host.Thread_base in
    assert (B.pin_shift = 0 && B.clock_shift = pin_index_bits);
    assert (B.bits = pin_index_bits + clock_index_bits)
  in
  (* {1 Threads} *)
  let threads =
    List.init Params.num_threads ~f:(fun index ->
      Thread_unit.hierarchical
        ~instance:[%string "thread_%{index#Int}"]
        scope
        { clocking
        ; ticks = concat_lsb (List.map clocks ~f:(fun clock -> clock.tick))
        ; ticks_from_edge = concat_lsb (List.map clocks ~f:(fun clock -> clock.tick_from_edge))
        ; pin_in
        ; execute = executes index
        ; executed = ex.next
        ; ctrl_write = host_changes index |: thread_changes index
        ; ctrl_run =
            mux2 (host_changes index) host.wdata.:(Host.Thread_ctrl.run_bit) ex.thread_run
        ; ctrl_pc = mux2 (host_changes index) host.wdata.:[pc_bits - 1, 0] ex.thread_pc
        ; clock_base =
            (List.nth_exn bases index).:[Host.Thread_base.bits - 1, pin_index_bits]
        ; load = load_valid &: (load_thread ==:. index)
        ; load_reg
        ; load_data =
            mux2
              load_high_half
              program_rdata.:[instruction_bits - 1, word_bits]
              program_rdata.:[word_bits - 1, 0]
        })
  in
  let states = List.map threads ~f:(fun thread -> thread.state) in
  let base = mux ex_thread bases in
  (* {1 FIFOs between the host and each thread} *)
  let fifos =
    List.init Params.num_threads ~f:(fun index ->
      let host_here = host_thread ==:. index in
      let flush =
        host_writes_thread_ctrl &: host_here &: host.wdata.:(Host.Thread_ctrl.flush_bit)
      in
      let to_thread =
        Word_fifo.hierarchical
          ~instance:[%string "to_thread_%{index#Int}"]
          scope
          { clocking
          ; flush
          ; push = host_fifo &: host.write &: host_here
          ; push_data = host_word
          ; pop = executes index &: ex.pull
          }
      in
      let to_host =
        Word_fifo.hierarchical
          ~instance:[%string "to_host_%{index#Int}"]
          scope
          { clocking
          ; flush
          ; push = executes index &: ex.push
          ; push_data = ex.push_data
          ; pop = host_fifo &: ~:(host.write) &: host_here
          }
      in
      to_thread, to_host)
  in
  let to_thread = List.map fifos ~f:fst in
  let to_host = List.map fifos ~f:snd in
  (* Words the host sent to a full FIFO are dropped, and remembered here until the host
     reads this register. *)
  let%hw lost =
    reg_fb spec ~width:Params.num_threads ~f:(fun lost ->
      let dropped =
        List.mapi to_thread ~f:(fun index (fifo : _ Word_fifo.O.t) ->
          host_fifo &: host.write &: (host_thread ==:. index) &: fifo.full)
        |> concat_lsb
      in
      mux2 (host_fifo_lost &: ~:(host.write)) (zero Params.num_threads) lost |: dropped)
  in
  (* {1 Execute stage}

     At most one thread executes one instruction per cycle. It sees its own state after
     this cycle's deadline step, so that a deadline falling in this very cycle counts. A
     thread that executes is not sealed, and then the deadline step can only change these
     registers. *)
  let th =
    let q = Thread.Of_signal.mux ex_thread states in
    let d =
      Thread.Of_signal.mux ex_thread (List.map threads ~f:(fun thread -> thread.after_deadline))
    in
    { q with
      elapsed = d.elapsed
    ; snapshot = d.snapshot
    ; ev = d.ev
    ; armed = d.armed
    ; fresh = d.fresh
    ; relaxed = d.relaxed
    }
  in
  ex_run <-- (ex_valid &: th.enabled &: ~:(th.halted) &: ~:(th.sealed));
  Execute.O.Of_signal.assign
    ex
    (Execute.hierarchical
       scope
       { th
       ; instr = program_rdata
       ; pin_in
       ; pin_out
       ; pin_oe
       ; open_drain
       ; cfg_rdata
       ; cfg_busy = host_cfg
       ; program_busy = host_program
       ; deadline_now =
           mux ex_thread (List.map threads ~f:(fun thread -> thread.deadline_now))
       ; pin_base = base.:[pin_index_bits - 1, 0]
       ; clock_base = base.:[Host.Thread_base.bits - 1, pin_index_bits]
       ; pull_data =
           mux ex_thread (List.map to_thread ~f:(fun (fifo : _ Word_fifo.O.t) -> fifo.head))
       ; pull_empty =
           mux ex_thread (List.map to_thread ~f:(fun (fifo : _ Word_fifo.O.t) -> fifo.empty))
       ; push_full =
           mux ex_thread (List.map to_host ~f:(fun (fifo : _ Word_fifo.O.t) -> fifo.full))
       });
  (* {1 Fetch stage}

     The schedule names the thread that fetches in each cycle. A thread cannot fetch in
     the cycle it executes: its pc is changing. Nothing is fetched while the host uses the
     program memory, and an instruction fetched for a thread that the host or a thread
     is restarting or stopping is dropped. *)
  let%hw slot = reg_fb spec ~width:slot_index_bits ~f:(fun slot -> slot +:. 1) in
  let slot_table =
    List.init Params.num_slots ~f:(fun index ->
      reg
        spec
        ~reset_to:(Bits.of_unsigned_int ~width:thread_index_bits (index % Params.num_threads))
        ~enable:(host_slot &: host.write &: (host.addr.:[slot_index_bits - 1, 0] ==:. index))
        host.wdata.:[thread_index_bits - 1, 0])
  in
  let%hw fetch_thread = mux slot slot_table in
  let fetching = Thread.Of_signal.mux fetch_thread states in
  (* {1 The memory as data}

     An instruction that reads or writes a memory cell has the memory's port for the
     cycle in which it executes, unless the host wants the port; then the instruction
     waits. A word read goes into its register in the next cycle. *)
  let%hw memory_select = ex_run &: ex.uses_memory in
  let memory_access = memory_select &: ~:host_program in
  let memory_word = ex.memory_cell.:[width ex.memory_cell - 1, 1] in
  let memory_high_half = ex.memory_cell.:(0) in
  load_valid
  <-- reg
        spec
        (memory_access
         &: ~:(ex.memory_store)
         &: ~:(host_changes_thread &: (host_thread ==: ex_thread)));
  load_thread <-- reg spec ex_thread;
  load_reg <-- reg spec ex.memory_reg;
  load_high_half <-- reg spec memory_high_half;
  let%hw fetch =
    fetching.enabled
    &: ~:(fetching.halted)
    &: ~:(ex_valid &: (ex_thread ==: fetch_thread))
    &: ~:host_program
    &: ~:memory_select
    &: ~:(host_changes_thread &: (host_thread ==: fetch_thread))
    &: ~:(thread_changes_thread &: (thread_changed ==: fetch_thread))
  in
  ex_valid <-- reg spec fetch;
  ex_thread <-- reg spec fetch_thread;
  (* {1 Pins}

     Changes are applied on a thread's deadline, or straight from the execute stage when
     a thread is late or starts afresh. When two threads change the same pin in the same
     cycle, the lower-numbered thread wins. *)
  let commits =
    List.mapi threads ~f:(fun index thread ->
      ( thread.commit |: (executes index &: ex.commit)
      , Staged.Of_signal.mux2 thread.commit thread.state.staged ex.committed ))
  in
  let apply current ~mask ~value = current &: ~:mask |: (value &: mask) in
  (* A write to the pin registers of the configuration space comes last, so it wins. *)
  let written addr ~width =
    mux2 (cfg_write &: (cfg_addr ==:. addr)) cfg_wdata.:[width - 1, 0] (zero width)
  in
  let write_pins pins ~set ~clear =
    let width = width pins in
    (pins |: written set ~width) &: ~:(written clear ~width)
  in
  pin_out
  <-- reg
        spec
        (List.fold (List.rev commits) ~init:pin_out ~f:(fun pins (valid, (c : _ Staged.t)) ->
           mux2 valid (apply pins ~mask:c.mask ~value:c.value) pins)
         |> write_pins ~set:Cfg.out_set ~clear:Cfg.out_clear);
  pin_oe
  <-- reg
        spec
        (List.fold (List.rev commits) ~init:pin_oe ~f:(fun oe (valid, (c : _ Staged.t)) ->
           mux2 valid (apply oe ~mask:c.oe_mask ~value:c.oe) oe)
         |> write_pins ~set:Cfg.drive_set ~clear:Cfg.drive_clear);
  clock_restart
  <-- (List.init Params.num_clocks ~f:(fun clock ->
         List.map commits ~f:(fun (valid, (c : _ Staged.t)) ->
           valid &: c.clock_valid &: c.restart &: (c.clock ==:. clock))
         |> reduce ~f:( |: ))
       |> concat_lsb);
  (* {1 What the host reads} *)
  let host_rdata =
    let word v = uresize v ~width:Host.data_bits in
    let status (th : _ Thread.t) =
      (* The layout of [Host.Thread_status]. *)
      concat_msb [ th.enabled; th.halted; th.fault; th.overrun; th.sealed; th.armed; th.pc ]
    in
    let fifo = Word_fifo.O.Of_signal.mux host_thread to_host in
    let slot_entry = mux host.addr.:[slot_index_bits - 1, 0] slot_table in
    let fifo_status =
      (* The layout of [Host.Fifo_status]. *)
      List.map to_host ~f:(fun (fifo : _ Word_fifo.O.t) -> ~:(fifo.empty))
      @ List.map to_thread ~f:(fun (fifo : _ Word_fifo.O.t) -> ~:(fifo.full))
      |> concat_lsb
    in
    let levels fifos =
      (* The layout of [Host.Fifo_levels]. *)
      List.map fifos ~f:(fun (fifo : _ Word_fifo.O.t) ->
        uresize fifo.count ~width:Host.Fifo_levels.bits)
      |> concat_lsb
    in
    let rdata =
      onehot_select
        [ { With_valid.valid = host_cfg; value = word cfg_rdata }
        ; { valid = host_thread_ctrl; value = word (mux host_thread (List.map states ~f:status)) }
        ; { valid = host_fifo &: ~:(fifo.empty); value = word (vdd @: fifo.head) }
        ; { valid = host_fifo_status; value = word fifo_status }
        ; { valid = host_fifo_lost; value = word lost }
        ; { valid = host_at Host.fifo_levels_to_host; value = word (levels to_host) }
        ; { valid = host_at Host.fifo_levels_from_host; value = word (levels to_thread) }
        ; { valid = host_slot; value = word slot_entry }
        ; { valid = host_thread_base; value = word (mux host_thread bases) }
        ]
    in
    let reads = host.valid &: ~:(host.write) in
    let%hw rdata = reg spec (mux2 reads rdata (zero Host.data_bits)) in
    (* The program memory gives its word a cycle later too. *)
    let%hw read_program = reg spec (host_program &: ~:(host.write)) in
    mux2 read_program program_rdata rdata
  in
  (* A clock that drives a pin by itself has it, whatever the threads have set; of
     several such clocks, the lowest-numbered. *)
  let module Out = Cfg.Clock_out.Layout in
  let clock_pin =
    List.init Params.num_pins ~f:(fun pin ->
      List.map clocks ~f:(fun clock ->
        let out = clock.state.out in
        { With_valid.valid = out.:(fst Out.enable) &: (out.:[fst Out.pin, snd Out.pin] ==:. pin)
        ; value = clock.state.level
        })
      |> priority_select)
  in
  let pads_out =
    List.mapi clock_pin ~f:(fun pin (clock : _ With_valid.t) ->
      mux2 clock.valid clock.value pin_out.:(pin))
    |> concat_lsb
  in
  let pads_oe =
    List.mapi (List.take clock_pin Params.num_bidirectional_pins) ~f:(fun pin clock ->
      clock.valid |: pin_oe.:(pin))
    |> concat_lsb
  in
  { pin_out = pads_out
  ; pin_oe = pads_oe
  ; host_rdata
  ; program =
      { addr =
          mux2 host_program host.addr.:[pc_bits - 1, 0]
          @@ mux2 memory_select (uresize memory_word ~width:pc_bits) fetching.pc
      ; write =
          mux2 host_program (repeat host.write ~count:2)
          @@ mux2
               (memory_select &: ex.memory_store)
               (memory_high_half @: ~:memory_high_half)
               (zero 2)
      ; wdata = mux2 host_program host.wdata (ex.cfg_wdata @: ex.cfg_wdata)
      }
  ; state =
      { sync0
      ; pin_in
      ; prev_in
      ; pin_out
      ; pin_oe
      ; open_drain
      ; slot
      ; slot_table
      ; ex_valid
      ; ex_thread
      ; ex_instr = mux2 ex_valid program_rdata (zero instruction_bits)
      ; clocks = List.map clocks ~f:(fun clock -> clock.state)
      ; crcs = List.map crcs ~f:(fun crc -> crc.state)
      ; threads = states
      ; to_thread_count = List.map to_thread ~f:(fun (fifo : _ Word_fifo.O.t) -> fifo.count)
      ; to_host_count = List.map to_host ~f:(fun (fifo : _ Word_fifo.O.t) -> fifo.count)
      ; lost
      ; bases
      ; load_valid
      ; load_thread = mux2 load_valid load_thread (zero thread_index_bits)
      ; load_reg = mux2 load_valid load_reg (zero reg_index_bits)
      ; load_high_half = load_valid &: load_high_half
      }
  }
;;

let hierarchical scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"engine" create
;;
