(* The reference model: what the machine does on every cycle of the chip's clock.

   It is written the way the hardware works. [step] computes every register's next value
   from the current state only, then replaces the state. The hardware is tested against
   this model cycle by cycle.

   {1 How time works}

   Each thread has a deadline [D], counted in ticks of the clock object it is bound to.
   A thread works ahead of time: it runs the instructions of one "instant", staging their
   pin changes, and when it reaches an instruction with a duration it stops and waits
   ("sealed"). On the exact cycle of the deadline the hardware applies the staged changes
   and samples the input pins, and the next deadline is the duration later. So pin
   changes land on exact cycles whatever the schedule, as long as the thread keeps up.

   - An instruction that looks at pins waits for the deadline first, and sees the sample
     taken on it.
   - A thread that reaches the end of an instant after its deadline has passed is late:
     its staged changes are applied at once and its [overrun] flag is set. An instant
     that ends in the deadline's own cycle is on time: its changes land on that cycle
     all the same.
   - [rebase], and starting a thread, make the next commit "fresh": it happens at once,
     is not late, and time is counted from it. *)

open! Core
open Isa

let m16 v = v land Params.word_mask
let bit v i = (v lsr i) land 1 = 1

module Clock = struct
  type t =
    { limit : int
    ; ctrl : int
    ; phase : int
    ; count : int
    ; capture : int
    ; out : int (** the register of [Cfg.Clock_out] *)
    ; level : bool (** the level the clock drives its pin to *)
    }
  [@@deriving sexp_of, equal]

  let reset =
    { limit = 0; ctrl = 0; phase = 0; count = 0; capture = 0; out = 0; level = false }
  ;;

  let drives t = (Cfg.Clock_out.of_int t.out).enable
  let out_pin t = (Cfg.Clock_out.of_int t.out).pin

  let write_out t value =
    let out = value land Isa.put Cfg.Clock_out.Layout.all (-1) in
    { t with out; level = t.level && (Cfg.Clock_out.of_int out).enable }
  ;;

  let read_out t = t.out lor Isa.put Cfg.Clock_out.Layout.level (Bool.to_int t.level)

  module Result = struct
    type nonrec t =
      { next : t
      ; tick : bool
      ; tick_from_edge : bool
      }
  end

  let step t ~pin_in ~rise ~fall ~note : Result.t =
    let ctrl = Cfg.Clock_ctrl.of_int t.ctrl in
    let edge =
      match ctrl.polarity with
      | Neither -> false
      | Rising -> bit rise ctrl.pin
      | Falling -> bit fall ctrl.pin
      | Both -> bit rise ctrl.pin || bit fall ctrl.pin
    in
    let gate_open =
      match ctrl.gate with
      | None -> true
      | Some (pin, level) -> Bool.equal (bit pin_in pin) level
    in
    let run = ctrl.enable && gate_open in
    let counts_system = Cfg.Clock_ctrl.Source.equal ctrl.source System in
    let advance = run && (counts_system || edge) in
    let wrap = advance && t.count >= t.limit in
    let on_edge (kind : Cfg.Clock_ctrl.On_edge.t) =
      run && counts_system && edge && Cfg.Clock_ctrl.On_edge.equal ctrl.on_edge kind
    in
    let edge_tick = on_edge Tick in
    let resync = on_edge Resync in
    let count =
      if edge_tick
      then 0
      else if resync
      then t.phase
      else if wrap
      then 0
      else if advance
      then t.count + 1
      else t.count
    in
    let capture = if edge_tick || resync then t.count else t.capture in
    if ctrl.enable && not gate_open then note "clock: held by its gate";
    if advance && not counts_system then note "clock: counted a pin edge";
    (* An edge that re-aligns the clock does not tick, even in the cycle in which the
       count would have wrapped: the tick comes where the new count puts it. *)
    let wrap_tick = wrap && not resync in
    if wrap_tick && not edge_tick then note "clock: tick";
    if edge_tick then note "clock: tick forced by a pin edge";
    if resync then note "clock: re-aligned by a pin edge";
    if resync && wrap then note "clock: re-aligned in the cycle of a tick, which is dropped";
    let tick = wrap_tick || edge_tick in
    if tick && drives t then note "clock: changes the level of its pin";
    { next = { t with count; capture; level = drives t && Bool.( <> ) t.level tick }
    ; tick
    ; tick_from_edge = edge_tick
    }
  ;;
end

module Crc = struct
  type t =
    { value : int
    ; poly : int
    ; ctrl : int
    }
  [@@deriving sexp_of, equal]

  let reset = { value = 0; poly = 0; ctrl = 0 }

  let feed t bit =
    let feedback = Bool.( <> ) (t.value land 1 = 1) bit in
    { t with value = (t.value lsr 1) lxor if feedback then t.poly else 0 }
  ;;

  (** Whether it takes the bit of an [in] ([from_out] false) or [out] of [thread]. *)
  let follows t ~thread ~from_out =
    let ctrl = Cfg.Crc_ctrl.of_int t.ctrl in
    ctrl.thread = thread && if from_out then ctrl.follow_out else ctrl.follow_in
  ;;
end

(** Changes a thread has staged, to be applied together on its deadline. *)
module Staged = struct
  type t =
    { value : int
    ; mask : int (** output pins to change *)
    ; oe : int
    ; oe_mask : int (** bidirectional pins whose direction changes *)
    ; clock : int option (** bind the thread to this clock *)
    ; restart : bool (** and restart that clock's count *)
    }
  [@@deriving sexp_of, equal]

  let empty = { value = 0; mask = 0; oe = 0; oe_mask = 0; clock = None; restart = false }
  let is_empty t = t.mask = 0 && t.oe_mask = 0 && Option.is_none t.clock
end

module Thread = struct
  type t =
    { enabled : bool
    ; halted : bool
    ; fault : bool (** halted by an illegal instruction *)
    ; pc : int
    ; regs : int array
    ; clock : int (** the clock object this thread counts time in *)
    ; elapsed : int (** ticks since the last deadline *)
    ; target : int (** the next deadline is when [elapsed] reaches this *)
    ; armed : bool (** a deadline is pending *)
    ; sealed : bool (** the thread has finished its instant and waits for the deadline *)
    ; next_valid : bool (** [next_dur] is the duration to start on that deadline *)
    ; next_dur : int
    ; fresh : bool (** the next commit happens at once and restarts time *)
    ; relaxed : bool
    (** if the thread misses the pending deadline, time restarts instead of the thread
        being late *)
    ; overrun : bool (** the thread was late at least once *)
    ; ev : bool (** the tick that made the last deadline was forced by a pin edge *)
    ; snapshot : int (** the input pins as they were on the last deadline *)
    ; staged : Staged.t
    }
  [@@deriving sexp_of]

  let reset =
    { enabled = false
    ; halted = false
    ; fault = false
    ; pc = 0
    ; regs = Array.create ~len:Params.num_regs 0
    ; clock = 0
    ; elapsed = 0
    ; target = 0
    ; armed = false
    ; sealed = false
    ; next_valid = false
    ; next_dur = 0
    ; fresh = true
    ; relaxed = false
    ; overrun = false
    ; ev = false
    ; snapshot = 0
    ; staged = Staged.empty
    }
  ;;

  (** Applies the staged clock change; the pin changes are the caller's to apply. *)
  let take_staged t =
    ( { t with staged = Staged.empty; clock = Option.value t.staged.clock ~default:t.clock }
    , if Staged.is_empty t.staged then None else Some t.staged )
  ;;

  (** What the deadline hardware does to a thread in one cycle, whether or not the
      thread executes an instruction in it. *)
  let deadline_step t ~tick ~tick_from_edge ~pin_in ~note =
    if t.armed && tick && m16 (t.elapsed + 1) = t.target
    then (
      let relaxed = t.relaxed in
      let t = { t with elapsed = 0; snapshot = pin_in; ev = tick_from_edge; relaxed = false } in
      if t.sealed
      then (
        note
          (if t.next_valid
           then "deadline: on time, the next duration starts"
           else "deadline: on time, the thread can look at the pins");
        let t, commit = take_staged t in
        ( { t with
            sealed = false
          ; armed = t.next_valid
          ; target = (if t.next_valid then t.next_dur else t.target)
          ; next_valid = false
          }
        , commit ))
      else if relaxed
      then (
        note "deadline: passed before the thread was ready, which rebase allows";
        { t with armed = false; fresh = true }, None)
      else (
        note "deadline: passed before the thread was ready";
        { t with armed = false }, None))
    else if tick
    then (
      (* While no deadline is pending, [elapsed] is how late the thread is, so it must
         not wrap. *)
      let elapsed =
        if t.armed then m16 (t.elapsed + 1) else Int.min Params.word_mask (t.elapsed + 1)
      in
      { t with elapsed }, None)
    else t, None
  ;;
end

(** What an instruction asks of the machine outside its own thread. *)
module Request = struct
  type t =
    | Cfg_write of
        { addr : int
        ; value : int
        }
    | Load of
        { reg : Reg.t
        ; cell : int
        }
    | Store of
        { cell : int
        ; value : int
        }
    | Serial_bit of
        { from_out : bool
        ; bit : bool
        }
    (** the bit of the first pin of an [in] or [out], for the CRC objects that follow
        the thread *)
    | Thread_ctrl of
        { thread : int
        ; ctrl : Host.Thread_ctrl.t
        } (** start or stop a thread, as the host does by writing its control register *)
end

(** A word read from the memory, on its way to a register. *)
module Pending_load = struct
  type t =
    { thread : int
    ; reg : Reg.t
    ; high_half : bool
    ; value : int
    }
end

type t =
  { mutable cycle : int
  ; mutable sync0 : int
  ; mutable sync1 : int
  ; mutable prev_in : int
  ; mutable pin_out : int
  ; mutable pin_oe : int
  ; mutable open_drain : int
  ; clocks : Clock.t array
  ; crcs : Crc.t array
  ; threads : Thread.t array
  ; bases : Host.Thread_base.t array (** each thread's pin and clock offsets *)
  ; mutable slot : int
  ; slot_table : int array
  ; mutable ex_valid : bool
  ; mutable ex_thread : int
  ; mutable ex_instr : int
  ; program : int array
  ; to_thread : int Queue.t array
  ; to_host : int Queue.t array
  ; mutable lost : int
  (** bit [t]: a word the host sent to thread [t] was dropped, its FIFO being full *)
  ; mutable load : Pending_load.t option
  ; mutable note : string -> unit
  (** called with the name of each noteworthy thing that happens; tests use it to
      measure what they have exercised *)
  }

let create () =
  { cycle = 0
  ; sync0 = 0
  ; sync1 = 0
  ; prev_in = 0
  ; pin_out = 0
  ; pin_oe = 0
  ; open_drain = 0
  ; clocks = Array.create ~len:Params.num_clocks Clock.reset
  ; crcs = Array.create ~len:Params.num_crcs Crc.reset
  ; threads = Array.create ~len:Params.num_threads Thread.reset
  ; bases = Array.create ~len:Params.num_threads Host.Thread_base.none
  ; slot = 0
  ; slot_table = Array.init Params.num_slots ~f:(fun i -> i % Params.num_threads)
  ; ex_valid = false
  ; ex_thread = 0
  ; ex_instr = 0
  ; program = Array.create ~len:Params.program_words 0
  ; to_thread = Array.init Params.num_threads ~f:(fun _ -> Queue.create ())
  ; to_host = Array.init Params.num_threads ~f:(fun _ -> Queue.create ())
  ; lost = 0
  ; load = None
  ; note = ignore
  }
;;

(* {1 Configuration space} *)

let cfg_read t ~addr =
  if addr < 4 * Params.num_clocks
  then (
    let clock = t.clocks.(addr / 4) in
    match addr % 4 with
    | 0 -> clock.limit
    | 1 -> clock.ctrl
    | 2 -> clock.phase
    | _ -> clock.capture)
  else if addr = Cfg.open_drain
  then t.open_drain
  else if addr = Cfg.pins_now
  then t.sync1
  else if addr = Cfg.out_set || addr = Cfg.out_clear
  then t.pin_out
  else if addr = Cfg.drive_set || addr = Cfg.drive_clear
  then t.pin_oe
  else if addr >= Cfg.Crc_reg.base && addr < Cfg.Crc_reg.base + (4 * Params.num_crcs)
  then (
    let crc = t.crcs.((addr - Cfg.Crc_reg.base) / 4) in
    match addr % 4 with
    | 0 -> crc.value
    | 1 -> crc.poly
    | 2 -> crc.ctrl
    | _ -> 0)
  else if addr >= Cfg.Clock_out.base && addr < Cfg.Clock_out.base + Params.num_clocks
  then Clock.read_out t.clocks.(addr - Cfg.Clock_out.base)
  else 0
;;

let cfg_write t ~addr value =
  let value = m16 value in
  if addr < 4 * Params.num_clocks
  then (
    let i = addr / 4 in
    let clock = t.clocks.(i) in
    t.clocks.(i)
    <- (match addr % 4 with
        | 0 -> { clock with limit = value }
        | 1 -> { clock with ctrl = value }
        | 2 -> { clock with phase = value }
        | _ -> clock))
  else if addr = Cfg.open_drain
  then t.open_drain <- value land 0xFF
  else if addr = Cfg.out_set
  then t.pin_out <- t.pin_out lor value
  else if addr = Cfg.out_clear
  then t.pin_out <- t.pin_out land lnot value
  else if addr = Cfg.drive_set
  then t.pin_oe <- t.pin_oe lor (value land 0xFF)
  else if addr = Cfg.drive_clear
  then t.pin_oe <- t.pin_oe land lnot value
  else if addr >= Cfg.Crc_reg.base && addr < Cfg.Crc_reg.base + (4 * Params.num_crcs)
  then (
    let i = (addr - Cfg.Crc_reg.base) / 4 in
    let crc = t.crcs.(i) in
    t.crcs.(i)
    <- (match addr % 4 with
        | 0 -> { crc with value }
        | 1 -> { crc with poly = value }
        | 2 -> { crc with ctrl = value land Isa.put Cfg.Crc_ctrl.Layout.all (-1) }
        | _ -> Crc.feed crc (bit value 0)))
  else if addr >= Cfg.Clock_out.base && addr < Cfg.Clock_out.base + Params.num_clocks
  then (
    let i = addr - Cfg.Clock_out.base in
    t.clocks.(i) <- Clock.write_out t.clocks.(i) value)
;;

(* {1 Executing one instruction} *)

(** Stages a change to one pin on top of what the thread has staged already. *)
let stage_pin t (staged : Staged.t) ~pin (level : Level.t) : Staged.t =
  let b = 1 lsl pin in
  let bidirectional = pin < Params.num_bidirectional_pins in
  let open_drain = bidirectional && bit t.open_drain pin in
  let drive high (s : Staged.t) =
    let s =
      { s with value = s.value land lnot b lor if high then b else 0; mask = s.mask lor b }
    in
    if bidirectional then { s with oe = s.oe lor b; oe_mask = s.oe_mask lor b } else s
  in
  let release (s : Staged.t) =
    if bidirectional then { s with oe = s.oe land lnot b; oe_mask = s.oe_mask lor b } else s
  in
  let high (s : Staged.t) = if open_drain then release s else drive true s in
  match level with
  | Low -> drive false staged
  | High -> high staged
  | Release -> release staged
  | Toggle ->
    let is_high =
      if open_drain
      then not (bit (if bit staged.oe_mask pin then staged.oe else t.pin_oe) pin)
      else bit (if bit staged.mask pin then staged.value else t.pin_out) pin
    in
    if is_high then drive false staged else high staged
;;

(** Runs the instruction in the execute stage for thread [index]. [th] is the thread
    after this cycle's [Thread.deadline_step], so the instruction sees a deadline that
    falls in this very cycle; [deadline_now] says that one did. [cfg_busy] and
    [program_busy] say that the host is using the configuration space, or the program
    memory, in this cycle. Returns the thread's next state, the changes it commits in
    this cycle if any, and what it asks of the rest of the machine, if anything. *)
let execute
  t
  ~index
  ~(th : Thread.t)
  ~pin_in
  ~cfg_busy
  ~program_busy
  ~deadline_now
  ({ op; dur } : Isa.t)
  =
  (* The thread's offsets move the pin and clock numbers of the instruction. *)
  let base = t.bases.(index) in
  let op : Op.t =
    let pin = Host.Thread_base.pin base in
    let cfg addr =
      let moved ~first ~per_clock =
        let clock = Host.Thread_base.clock base ((addr - first) / per_clock) in
        first + (clock * per_clock) + ((addr - first) % per_clock)
      in
      let within ~first ~per_clock =
        addr >= first && addr < first + (Params.num_clocks * per_clock)
      in
      let clock_regs = List.length Cfg.Clock_reg.all in
      if within ~first:0 ~per_clock:clock_regs
      then moved ~first:0 ~per_clock:clock_regs
      else if within ~first:Cfg.Clock_out.base ~per_clock:1
      then moved ~first:Cfg.Clock_out.base ~per_clock:1
      else addr
    in
    match op with
    | Set s -> Set { s with pin = pin s.pin }
    | Out o -> Out { o with pin = pin o.pin }
    | In i -> In { i with pin = pin i.pin }
    | Jpin j -> Jpin { j with pin = pin j.pin }
    | Use u -> Use { u with clock = Host.Thread_base.clock base u.clock }
    | Cfg_write w -> Cfg_write { w with addr = cfg w.addr }
    | Cfg_read r -> Cfg_read { r with addr = cfg r.addr }
    | Nop | Li _ | Alu _ | Jmp _ | Br _ | Djnz _ | Jev _ | Jfifo _ | Jal _ | Jr _ | Load _
    | Store _ | Start _ | Stop _ | Push _ | Pull _ | Rebase | Halt | Illegal -> op
  in
  if Op.needs_snapshot op && th.armed
  then (
    (* Wait for the deadline. Anything staged so far in this instant is applied on it. *)
    t.note "execute: waits for the deadline before looking at pins";
    { th with sealed = true; next_valid = false }, None, None)
  else (
    let th, commit =
      if Op.needs_snapshot op && th.fresh
      then (
        (* Looking at pins on a fresh timebase: the deadline is now. *)
        t.note "execute: looks at pins on a fresh timebase";
        let th, commit = Thread.take_staged th in
        { th with fresh = false; elapsed = 0; snapshot = pin_in; ev = false }, commit)
      else th, None
    in
    let regs = Array.copy th.regs in
    let get r = th.regs.(Reg.to_int r) in
    let set r v = regs.(Reg.to_int r) <- m16 v in
    let pc = ref ((th.pc + 1) land Params.pc_mask) in
    let staged = ref th.staged in
    let stall = ref false in
    let halted = ref false in
    let fault = ref false in
    let fresh = ref th.fresh in
    let relaxed = ref th.relaxed in
    let request : Request.t option ref = ref None in
    (match op with
     | Nop -> ()
     | Li (rd, v) -> set rd v
     | Alu { fn; rd; rs; operand } ->
       let b =
         match operand with
         | Reg rt -> get rt
         | Imm i -> i
       in
       set rd (Alu.eval fn (get rs) b)
     | Set { pin; level } -> staged := stage_pin t !staged ~pin level
     | Out { pin; count; order } ->
       let osr = get Osr in
       let bits, osr =
         match order with
         | Lsb_first -> osr land ((1 lsl count) - 1), osr lsr count
         | Msb_first -> osr lsr (16 - count), osr lsl count
       in
       set Osr osr;
       request := Some (Serial_bit { from_out = true; bit = bit bits 0 });
       for i = 0 to count - 1 do
         let pin = (pin + i) land (Params.num_pins - 1) in
         staged := stage_pin t !staged ~pin (if bit bits i then High else Low)
       done
     | In { pin; count; order } ->
       let data = ref 0 in
       for i = 0 to count - 1 do
         if bit th.snapshot ((pin + i) land (Params.num_pins - 1))
         then data := !data lor (1 lsl i)
       done;
       request := Some (Serial_bit { from_out = false; bit = bit !data 0 });
       let isr = get Isr in
       set
         Isr
         (match order with
          | Lsb_first -> (isr lsr count) lor (!data lsl (16 - count))
          | Msb_first -> (isr lsl count) lor !data)
     | Jmp target -> pc := target
     | Br { cond; ra; rb; target } -> if Cond.eval cond (get ra) (get rb) then pc := target
     | Djnz { reg; target } ->
       let v = m16 (get reg - 1) in
       set reg v;
       if v <> 0 then pc := target
     | Jpin { pin; level; target } ->
       if Bool.equal (bit th.snapshot pin) level then pc := target
     | Jev { level; target } -> if Bool.equal th.ev level then pc := target
     | Jfifo { fifo; level; target } ->
       let ready =
         match fifo with
         | From_host -> not (Queue.is_empty t.to_thread.(index))
         | To_host -> Queue.length t.to_host.(index) < Params.fifo_depth
       in
       if Bool.equal ready level then pc := target
     | Jal { rd; target } ->
       set rd !pc;
       pc := target
     | Jr rs -> pc := get rs land Params.pc_mask
     | Load { rd; addr; increment } ->
       if program_busy
       then stall := true
       else (
         request := Some (Load { reg = rd; cell = get addr });
         if increment then set addr (get addr + 1))
     | Store { rs; addr; increment } ->
       if program_busy
       then stall := true
       else (
         request := Some (Store { cell = get addr; value = get rs });
         if increment then set addr (get addr + 1))
     | Use { clock; restart } -> staged := { !staged with clock = Some clock; restart }
     | Cfg_write { addr; src } ->
       if cfg_busy
       then stall := true
       else request := Some (Cfg_write { addr; value = get src })
     | Cfg_read { dst; addr } ->
       if cfg_busy then stall := true else set dst (cfg_read t ~addr)
     | Start { thread; target } ->
       request
       := Some
            (Thread_ctrl
               { thread = (index + thread) land (Params.num_threads - 1)
               ; ctrl = { run = true; flush = false; keep = false; pc = target }
               })
     | Stop { thread } ->
       request
       := Some
            (Thread_ctrl
               { thread = (index + thread) land (Params.num_threads - 1)
               ; ctrl = Host.Thread_ctrl.stop
               })
     | Push rs ->
       let fifo = t.to_host.(index) in
       if Queue.length fifo >= Params.fifo_depth
       then stall := true
       else Queue.enqueue fifo (get rs)
     | Pull rd ->
       (match Queue.dequeue t.to_thread.(index) with
        | None -> stall := true
        | Some v -> set rd v)
     | Rebase ->
       (* Time restarts at the thread's next duration, unless the thread gets there
          before the pending deadline, in which case nothing changes. *)
       if th.armed
       then (
         t.note "execute: rebase with a deadline pending";
         relaxed := true)
       else fresh := true
     | Halt ->
       halted := true;
       pc := th.pc
     | Illegal ->
       halted := true;
       fault := true;
       pc := th.pc);
    if !stall
    then (
      t.note
        (match op with
         | Push _ -> "stall: the FIFO to the host is full"
         | Pull _ -> "stall: nothing from the host to pull"
         | Load _ | Store _ -> "stall: the host is using the program memory"
         | _ -> "stall: the host is using the configuration space");
      th, commit, None)
    else (
      let th' =
        { th with
          regs
        ; pc = !pc
        ; staged = !staged
        ; halted = !halted
        ; fault = th.fault || !fault
        ; fresh = !fresh
        ; relaxed = !relaxed
        }
      in
      let ticks =
        match dur with
        | No_wait -> None
        | Ticks n -> Some (m16 n)
        | Ticks_reg r -> Some (get r)
      in
      match ticks with
      | None -> th', commit, !request
      | Some _ when !halted -> th', commit, !request
      | Some d when th'.armed ->
        (* On time: stop here until the deadline, then start this duration. *)
        t.note "duration: early, the thread waits for its deadline";
        { th' with sealed = true; next_valid = true; next_dur = d }, commit, !request
      | Some d ->
        (* No deadline is pending: it has passed, or the timebase is fresh. Whatever is
           staged is applied now. If the deadline is this very cycle, now is on time. *)
        let late = (not th'.fresh) && (not deadline_now) && not (Staged.is_empty th'.staged) in
        let missed = (not th'.fresh) && d <> 0 && th'.elapsed >= d in
        let restart_time = th'.fresh || missed in
        let fresh = th'.fresh in
        t.note
          (if fresh
           then "duration: starts time afresh"
           else if late && missed
           then "duration: late with changes staged, and a whole duration behind"
           else if late
           then "duration: late with changes staged"
           else if missed
           then "duration: a whole duration behind"
           else if deadline_now && not (Staged.is_empty th'.staged)
           then "duration: just in time, in the deadline's own cycle"
           else "duration: deadline passed, nothing lost");
        let th', commit' = Thread.take_staged th' in
        ( { th' with
            fresh = false
          ; armed = true
          ; target = d
          ; elapsed = (if restart_time then 0 else th'.elapsed)
          ; snapshot = (if fresh then pin_in else th'.snapshot)
          ; ev = (if fresh then false else th'.ev)
          ; overrun = th'.overrun || late || missed
          }
        , Option.first_some commit' commit
        , !request )))
;;

(* {1 The host} *)

let in_range addr ~base ~size = addr >= base && addr < base + size

(** Which thread's register [addr] is, for a block of per-thread registers at [base]. *)
let thread_of addr ~base =
  if in_range addr ~base ~size:Params.num_threads then Some (addr - base) else None
;;

let is_cfg addr = in_range addr ~base:0 ~size:Host.cfg_size
let is_program addr = in_range addr ~base:(Host.program ~addr:0) ~size:(Params.pc_mask + 1)

(** The word of the program memory that a program address or a host address names: the
    memory repeats every [Params.program_words]. *)
let program_word addr = addr land (Params.program_words - 1)

let thread_status (th : Thread.t) : Host.Thread_status.t =
  { enabled = th.enabled
  ; halted = th.halted
  ; fault = th.fault
  ; overrun = th.overrun
  ; sealed = th.sealed
  ; armed = th.armed
  ; pc = th.pc
  }
;;

(** What the host reads at [addr]. Reading a FIFO register also takes the word out of
    the FIFO; that is [step_host]'s to do. *)
let host_read t ~addr =
  if is_cfg addr
  then cfg_read t ~addr
  else if is_program addr
  then t.program.(program_word addr)
  else if addr = Host.fifo_status
  then
    Array.foldi t.to_host ~init:0 ~f:(fun thread acc fifo ->
      if Queue.is_empty fifo then acc else acc lor Host.Fifo_status.readable ~thread)
    lor Array.foldi t.to_thread ~init:0 ~f:(fun thread acc fifo ->
      if Queue.length fifo >= Params.fifo_depth
      then acc
      else acc lor Host.Fifo_status.writable ~thread)
  else if addr = Host.fifo_lost
  then t.lost
  else if addr = Host.fifo_levels_to_host
  then Host.Fifo_levels.of_counts (Array.map t.to_host ~f:Queue.length)
  else if addr = Host.fifo_levels_from_host
  then Host.Fifo_levels.of_counts (Array.map t.to_thread ~f:Queue.length)
  else if in_range addr ~base:(Host.slot ~index:0) ~size:Params.num_slots
  then t.slot_table.(addr - Host.slot ~index:0)
  else (
    match thread_of addr ~base:(Host.thread_ctrl ~thread:0) with
    | Some thread -> Host.Thread_status.to_int (thread_status t.threads.(thread))
    | None ->
      (match thread_of addr ~base:(Host.fifo ~thread:0) with
       | Some thread ->
         (match Queue.peek t.to_host.(thread) with
          | Some word -> Host.fifo_valid lor word
          | None -> 0)
       | None ->
         (match thread_of addr ~base:(Host.thread_base ~thread:0) with
          | Some thread -> Host.Thread_base.to_int t.bases.(thread)
          | None -> 0)))
;;

(** Whether a host write to [addr] has any effect, decided on the state at the start of
    the cycle. Only writes to a full FIFO have none. *)
(** A write to a thread's control register: by the host, or by a thread with [start] or
    [stop]. *)
let thread_ctrl_write t ~thread ~by (ctrl : Host.Thread_ctrl.t) =
  if not ctrl.keep
  then (
    t.threads.(thread)
    <- (if ctrl.run
        then
          (* A thread starts on the clock that its program calls c0. *)
          { Thread.reset with
            enabled = true
          ; pc = ctrl.pc
          ; clock = Host.Thread_base.clock t.bases.(thread) 0
          }
        else { (t.threads.(thread)) with enabled = false });
    (* An instruction of this thread that is already on its way is dropped, and so is a
       word on its way to one of its registers. *)
    if t.ex_valid && t.ex_thread = thread
    then (
      t.note (sprintf "fetch: dropped, %s restarts or stops the thread" by);
      t.ex_valid <- false);
    if Option.exists t.load ~f:(fun load -> load.thread = thread)
    then (
      t.note (sprintf "load: dropped, %s restarts or stops the thread" by);
      t.load <- None));
  if ctrl.flush
  then (
    Queue.clear t.to_thread.(thread);
    Queue.clear t.to_host.(thread))
;;

let host_write_accepted t ~addr =
  match thread_of addr ~base:(Host.fifo ~thread:0) with
  | Some thread -> Queue.length t.to_thread.(thread) < Params.fifo_depth
  | None -> true
;;

(** Applies a host write to the state as it stands at the end of a cycle. *)
let host_write t ~addr ~data =
  if is_cfg addr
  then cfg_write t ~addr data
  else if is_program addr
  then t.program.(program_word addr) <- data land 0xFFFF_FFFF
  else if in_range addr ~base:(Host.slot ~index:0) ~size:Params.num_slots
  then t.slot_table.(addr - Host.slot ~index:0) <- data land (Params.num_threads - 1)
  else (
    match thread_of addr ~base:(Host.thread_ctrl ~thread:0) with
    | Some thread -> thread_ctrl_write t ~thread ~by:"the host" (Host.Thread_ctrl.of_int data)
    | None ->
      (match thread_of addr ~base:(Host.fifo ~thread:0) with
       | Some thread -> Queue.enqueue t.to_thread.(thread) (m16 data)
       | None ->
         (match thread_of addr ~base:(Host.thread_base ~thread:0) with
          | Some thread -> t.bases.(thread) <- Host.Thread_base.of_int data
          | None -> ())))
;;

(* {1 One clock cycle} *)

(** Advances the machine by one cycle. [pins] is the level on the 16 input pins during
    this cycle: bits 0-7 the bidirectional pins, bits 8-15 the input pins. [host] is the
    host's access in this cycle, if it makes one. Returns what the host reads (zero if it
    does not read); the host has it in the next cycle. *)
let step_host t ~pins ~(host : Host.Op.t option) =
  (* The host's access is decided on the state at the start of the cycle. *)
  let host_rdata, host_pop =
    match host with
    | Some (Read { addr }) ->
      ( host_read t ~addr
      , Option.filter
          (thread_of addr ~base:(Host.fifo ~thread:0))
          ~f:(fun thread -> not (Queue.is_empty t.to_host.(thread))) )
    | Some (Write _) | None -> 0, None
  in
  let host_write_request, lost_now =
    match host with
    | Some (Write { addr; data }) when host_write_accepted t ~addr -> Some (addr, data), 0
    | Some (Write { addr; _ }) ->
      t.note "host: write to a full FIFO ignored";
      ( None
      , (match thread_of addr ~base:(Host.fifo ~thread:0) with
         | Some thread -> Host.Fifo_lost.lost ~thread
         | None -> 0) )
    | Some (Read _) | None -> None, 0
  in
  let lost_is_read =
    match host with
    | Some (Read { addr }) -> addr = Host.fifo_lost
    | Some (Write _) | None -> false
  in
  let host_addr =
    Option.map host ~f:(function
      | Read { addr } | Write { addr; _ } -> addr)
  in
  let cfg_busy = Option.exists host_addr ~f:is_cfg in
  let program_busy = Option.exists host_addr ~f:is_program in
  let pin_in = t.sync1 in
  let rise = pin_in land lnot t.prev_in in
  let fall = lnot pin_in land t.prev_in in
  let note = t.note in
  let clock_results = Array.map t.clocks ~f:(Clock.step ~pin_in ~rise ~fall ~note) in
  (* Deadline hardware, for every thread. *)
  let commits = ref [] in
  let threads =
    Array.mapi t.threads ~f:(fun index th ->
      if not th.enabled
      then th
      else (
        let clock = clock_results.(th.clock) in
        let th, commit =
          Thread.deadline_step
            th
            ~tick:clock.tick
            ~tick_from_edge:clock.tick_from_edge
            ~pin_in
            ~note
        in
        Option.iter commit ~f:(fun commit -> commits := (index, commit) :: !commits);
        th))
  in
  (* A word read from the memory in the last cycle reaches its register now. Nothing
     executes in this cycle: the read took the place of the fetch. *)
  Option.iter t.load ~f:(fun { thread; reg; value; high_half = _ } ->
    let th = threads.(thread) in
    let regs = Array.copy th.regs in
    regs.(Reg.to_int reg) <- value;
    threads.(thread) <- { th with regs });
  (* Execute stage: at most one thread runs one instruction. *)
  let request =
    if not t.ex_valid
    then None
    else (
      let index = t.ex_thread in
      let before = t.threads.(index) in
      if (not before.enabled) || before.halted || before.sealed
      then None
      else (
        (* The thread is not sealed, so only its deadline can have disarmed it. *)
        let deadline_now = before.armed && not threads.(index).armed in
        if deadline_now then note "execute: in the very cycle of the thread's deadline";
        let th, commit, request =
          execute
            t
            ~index
            ~th:threads.(index)
            ~pin_in
            ~cfg_busy
            ~program_busy
            ~deadline_now
            (Isa.decode t.ex_instr)
        in
        threads.(index) <- th;
        Option.iter commit ~f:(fun commit -> commits := (index, commit) :: !commits);
        request))
  in
  (* An instruction that reads or writes the memory as data has it for this cycle. *)
  let cell_word cell = (cell lsr 1) land (Params.program_words - 1) in
  let cell_is_high_half cell = cell land 1 = 1 in
  let memory_busy, load =
    match request with
    | Some (Load { reg; cell }) ->
      let word = t.program.(cell_word cell) in
      let high_half = cell_is_high_half cell in
      ( true
      , Some
          { Pending_load.thread = t.ex_thread
          ; reg
          ; high_half
          ; value = (if high_half then word lsr Params.word_bits else word) land Params.word_mask
          } )
    | Some (Store _) -> true, None
    | Some (Cfg_write _ | Serial_bit _ | Thread_ctrl _) | None -> false, None
  in
  (* Fetch stage. A thread cannot fetch in the cycle it executes: its pc is changing. *)
  let fetch_thread = t.slot_table.(t.slot) in
  let fetching = t.threads.(fetch_thread) in
  let ex_valid =
    fetching.enabled
    && (not fetching.halted)
    && (not (t.ex_valid && t.ex_thread = fetch_thread))
    && (not program_busy)
    && not memory_busy
  in
  if fetching.enabled && not fetching.halted
  then
    if program_busy
    then note "fetch: skipped, the host is using the program memory"
    else if memory_busy
    then note "fetch: skipped, a thread is reading or writing the memory"
    else if not ex_valid
    then note "fetch: skipped, the thread is executing";
  let ex_instr = t.program.(program_word fetching.pc) in
  (* Pins: when two threads change the same pin in the same cycle, the lower-numbered
     thread wins. *)
  let restart = Array.create ~len:Params.num_clocks false in
  let pin_out = ref t.pin_out in
  let pin_oe = ref t.pin_oe in
  let changed = ref 0 in
  List.sort !commits ~compare:(fun (a, _) (b, _) -> Int.descending a b)
  |> List.iter ~f:(fun (_, (c : Staged.t)) ->
    if c.mask land !changed <> 0 then note "pins: two threads change one pin in the same cycle";
    changed := !changed lor c.mask;
    pin_out := !pin_out land lnot c.mask lor (c.value land c.mask);
    pin_oe := !pin_oe land lnot c.oe_mask lor (c.oe land c.oe_mask);
    match c.clock with
    | Some clock when c.restart ->
      note "clock: restarted by a thread";
      restart.(clock) <- true
    | Some _ | None -> ());
  if List.length !commits > 1 then note "pins: two threads apply changes in the same cycle";
  (* Replace the state. *)
  Array.iteri clock_results ~f:(fun i result ->
    t.clocks.(i) <- (if restart.(i) then { result.next with count = 0 } else result.next));
  Array.blit ~src:threads ~src_pos:0 ~dst:t.threads ~dst_pos:0 ~len:Params.num_threads;
  t.pin_out <- !pin_out land ((1 lsl Params.num_pins) - 1);
  t.pin_oe <- !pin_oe land ((1 lsl Params.num_bidirectional_pins) - 1);
  (* A thread's write to the configuration space comes after the timed pin changes of
     this cycle, so a write to the pin registers wins over them. *)
  (match request with
   | Some (Cfg_write { addr; value }) -> cfg_write t ~addr value
   | Some (Store { cell; value }) ->
     let word = t.program.(cell_word cell) in
     t.program.(cell_word cell)
     <- (if cell_is_high_half cell
         then word land Params.word_mask lor (value lsl Params.word_bits)
         else word land lnot Params.word_mask lor value)
   | Some (Serial_bit { from_out; bit }) ->
     (* A value the host writes in this very cycle wins, and so does a bit it feeds. *)
     let host_has crc =
       match host_write_request with
       | Some (addr, _) ->
         addr = Cfg.Crc_reg.addr ~crc Value || addr = Cfg.Crc_reg.addr ~crc Feed
       | None -> false
     in
     Array.iteri t.crcs ~f:(fun i crc ->
       if Crc.follows crc ~thread:t.ex_thread ~from_out
       then
         if host_has i
         then note "crc: a bit from a thread lost to the host's write"
         else (
           note "crc: took a bit from a thread";
           t.crcs.(i) <- Crc.feed crc bit))
   | Some (Load _ | Thread_ctrl _) | None -> ());
  t.load <- load;
  t.ex_valid <- ex_valid;
  t.ex_thread <- fetch_thread;
  t.ex_instr <- ex_instr;
  t.slot <- (t.slot + 1) % Params.num_slots;
  t.prev_in <- pin_in;
  t.sync1 <- t.sync0;
  t.sync0 <- pins land ((1 lsl Params.num_pins) - 1);
  t.cycle <- t.cycle + 1;
  (* A thread started or stopped by another loses the instruction just fetched for it. *)
  (match request with
   | Some (Thread_ctrl { thread; ctrl }) ->
     note (if ctrl.run then "thread: started by a thread" else "thread: stopped by a thread");
     thread_ctrl_write t ~thread ~by:"a thread" ctrl
   | Some (Cfg_write _ | Load _ | Store _ | Serial_bit _) | None -> ());
  (* The host's access takes effect last, so the host wins over the threads. *)
  Option.iter host_pop ~f:(fun thread -> ignore (Queue.dequeue t.to_host.(thread) : int option));
  t.lost <- (if lost_is_read then 0 else t.lost) lor lost_now;
  Option.iter host_write_request ~f:(fun (addr, data) -> host_write t ~addr ~data);
  host_rdata
;;

let step t ~pins = ignore (step_host t ~pins ~host:None : int)

(* {1 Shortcuts for tests}

   These change the state between cycles, as the host could with one access each, without
   spending the cycles. *)

let load_program t ?(at = 0) words =
  Array.iteri words ~f:(fun i word -> host_write t ~addr:(Host.program ~addr:(at + i)) ~data:word)
;;

let set_slot_table t table =
  assert (Array.length table = Params.num_slots);
  Array.iteri table ~f:(fun index thread -> host_write t ~addr:(Host.slot ~index) ~data:thread)
;;

let start_thread t ~thread ~pc =
  host_write
    t
    ~addr:(Host.thread_ctrl ~thread)
    ~data:(Host.Thread_ctrl.to_int { run = true; flush = false; keep = false; pc })
;;

let stop_thread t ~thread =
  host_write t ~addr:(Host.thread_ctrl ~thread) ~data:(Host.Thread_ctrl.to_int Host.Thread_ctrl.stop)
;;

(** Sends a word to a thread. Returns false, sending nothing, if its FIFO is full. *)
let host_push t ~thread value =
  let addr = Host.fifo ~thread in
  let accepted = host_write_accepted t ~addr in
  if accepted then host_write t ~addr ~data:value;
  accepted
;;

(** Takes the next word a thread has sent, if there is one. *)
let host_pop t ~thread = Queue.dequeue t.to_host.(thread)

let configure_clock t ~clock ~period ?(phase = 0) (ctrl : Cfg.Clock_ctrl.t) =
  assert (period >= 1 && period <= 65536);
  cfg_write t ~addr:(Cfg.Clock_reg.addr ~clock Limit) (period - 1);
  cfg_write t ~addr:(Cfg.Clock_reg.addr ~clock Phase) phase;
  cfg_write t ~addr:(Cfg.Clock_reg.addr ~clock Ctrl) (Cfg.Clock_ctrl.to_int ctrl)
;;

let set_thread_base t ~thread (base : Host.Thread_base.t) =
  host_write t ~addr:(Host.thread_base ~thread) ~data:(Host.Thread_base.to_int base)
;;

let configure_crc t ~crc ~poly ?(value = 0) (ctrl : Cfg.Crc_ctrl.t) =
  host_write t ~addr:(Cfg.Crc_reg.addr ~crc Poly) ~data:poly;
  host_write t ~addr:(Cfg.Crc_reg.addr ~crc Value) ~data:value;
  host_write t ~addr:(Cfg.Crc_reg.addr ~crc Ctrl) ~data:(Cfg.Crc_ctrl.to_int ctrl)
;;

let crc_value t ~crc = t.crcs.(crc).value

let configure_clock_out t ~clock (out : Cfg.Clock_out.t) =
  host_write t ~addr:(Cfg.Clock_out.addr ~clock) ~data:(Cfg.Clock_out.to_int out)
;;

let cycle t = t.cycle
(** The pins a clock drives by itself: for each, the lowest-numbered such clock. *)
let clock_pins t =
  Array.foldi t.clocks ~init:[] ~f:(fun _ pins (clock : Clock.t) ->
    let pin = Clock.out_pin clock in
    if Clock.drives clock && not (List.Assoc.mem pins pin ~equal:Int.equal)
    then (pin, clock.level) :: pins
    else pins)
;;

(** The output levels at the pins: what the threads have set, except where a clock
    drives the pin. *)
let pin_out t =
  List.fold (clock_pins t) ~init:t.pin_out ~f:(fun out (pin, level) ->
    let b = 1 lsl pin in
    if level then out lor b else out land lnot b)
;;

(** The bidirectional pins the chip drives. *)
let pin_oe t =
  List.fold (clock_pins t) ~init:t.pin_oe ~f:(fun oe (pin, _) ->
    if pin < Params.num_bidirectional_pins then oe lor (1 lsl pin) else oe)
;;
let thread t index = t.threads.(index)
