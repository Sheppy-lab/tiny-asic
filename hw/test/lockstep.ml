(* Runs the hardware and the reference model side by side, giving both the same inputs,
   and compares every register of the machine after every clock cycle. *)
open! Core
open! Hardcaml
open Spec
open Protocol_emulator
module Sim = Cyclesim.With_interface (Machine.I) (Machine.O)
module All_state = Engine.All_state

type t =
  { sim : Sim.t
  ; inputs : Bits.t ref Machine.I.t
  ; outputs : Bits.t ref Machine.O.t (** as they are after the clock edge *)
  ; model : Model.t
  ; mutable pins : int (** the input pins, held until changed *)
  ; mutable wiring : (pin_out:int -> pin_oe:int -> int) option
  (** if set, gives the input pins for the coming cycle from the outputs as they are *)
  ; trace : int Queue.t (** the output pins after every cycle *)
  ; mutable executed : (int * Isa.t) list
  (** the latest instructions to reach the execute stage, newest first, for error
      messages *)
  }

let create () =
  let scope = Scope.create ~flatten_design:true () in
  let sim = Sim.create (Machine.create scope) in
  let inputs = Cyclesim.inputs sim in
  (* Puts every register at its reset value, as the reset signal does on the chip. *)
  Cyclesim.reset sim;
  inputs.clocking.reset := Bits.gnd;
  { sim
  ; inputs
  ; outputs = Cyclesim.outputs ~clock_edge:After sim
  ; model = Model.create ()
  ; pins = 0
  ; wiring = None
  ; trace = Queue.create ()
  ; executed = []
  }
;;

(** The model's registers, laid out like the hardware's. *)
let model_state (m : Model.t) : int All_state.t =
  let bool = Bool.to_int in
  let thread (th : Model.Thread.t) : int State.Thread.t =
    { enabled = bool th.enabled
    ; halted = bool th.halted
    ; fault = bool th.fault
    ; pc = th.pc
    ; regs = Array.to_list th.regs
    ; clock = th.clock
    ; elapsed = th.elapsed
    ; target = th.target
    ; armed = bool th.armed
    ; sealed = bool th.sealed
    ; next_valid = bool th.next_valid
    ; next_dur = th.next_dur
    ; fresh = bool th.fresh
    ; relaxed = bool th.relaxed
    ; overrun = bool th.overrun
    ; ev = bool th.ev
    ; snapshot = th.snapshot
    ; staged =
        { value = th.staged.value
        ; mask = th.staged.mask
        ; oe = th.staged.oe
        ; oe_mask = th.staged.oe_mask
        ; clock_valid = bool (Option.is_some th.staged.clock)
        ; clock = Option.value th.staged.clock ~default:0
        ; restart = bool th.staged.restart
        }
    }
  in
  let clock ({ limit; ctrl; phase; count; capture; out; level } : Model.Clock.t)
    : int State.Clock.t
    =
    { limit; ctrl; phase; count; capture; out; level = bool level }
  in
  let crc ({ value; poly; ctrl } : Model.Crc.t) : int State.Crc.t = { value; poly; ctrl } in
  { sync0 = m.sync0
  ; pin_in = m.sync1
  ; prev_in = m.prev_in
  ; pin_out = m.pin_out
  ; pin_oe = m.pin_oe
  ; open_drain = m.open_drain
  ; slot = m.slot
  ; slot_table = Array.to_list m.slot_table
  ; ex_valid = bool m.ex_valid
  ; ex_thread = m.ex_thread
  ; ex_instr = (if m.ex_valid then m.ex_instr else 0)
  ; clocks = Array.to_list m.clocks |> List.map ~f:clock
  ; crcs = Array.to_list m.crcs |> List.map ~f:crc
  ; threads = Array.to_list m.threads |> List.map ~f:thread
  ; to_thread_count = Array.to_list m.to_thread |> List.map ~f:Queue.length
  ; to_host_count = Array.to_list m.to_host |> List.map ~f:Queue.length
  ; lost = m.lost
  ; bases = Array.to_list m.bases |> List.map ~f:Host.Thread_base.to_int
  ; load_valid = bool (Option.is_some m.load)
  ; load_thread = Option.value_map m.load ~default:0 ~f:(fun load -> load.thread)
  ; load_reg = Option.value_map m.load ~default:0 ~f:(fun load -> Isa.Reg.to_int load.reg)
  ; load_high_half = bool (Option.exists m.load ~f:(fun load -> load.high_half))
  }
;;

let state_names = All_state.to_list All_state.port_names

(** Advances both by one cycle and checks that they agree. Returns what the host reads. *)
let step ?pins t ~(host : Host.Op.t option) =
  Option.iter pins ~f:(fun pins -> t.pins <- pins);
  Option.iter t.wiring ~f:(fun wiring ->
    t.pins <- wiring ~pin_out:(Model.pin_out t.model) ~pin_oe:(Model.pin_oe t.model));
  let i = t.inputs in
  i.pins := Bits.of_unsigned_int ~width:Params.num_pins t.pins;
  let drive ~write ~addr ~data =
    i.host.valid := Bits.vdd;
    i.host.write := Bits.of_bool write;
    i.host.addr := Bits.of_unsigned_int ~width:Host.addr_bits addr;
    i.host.wdata := Bits.of_unsigned_int ~width:Host.data_bits data
  in
  (match host with
   | None -> i.host.valid := Bits.gnd
   | Some (Write { addr; data }) -> drive ~write:true ~addr ~data
   | Some (Read { addr }) -> drive ~write:false ~addr ~data:0);
  if t.model.ex_valid
  then
    t.executed
    <- List.take ((t.model.ex_thread, Isa.decode t.model.ex_instr) :: t.executed) 6;
  Cyclesim.cycle t.sim;
  let model_rdata = Model.step_host t.model ~pins:t.pins ~host in
  Queue.enqueue t.trace (Model.pin_out t.model);
  let rtl_rdata = Bits.to_int_trunc !(t.outputs.host_rdata) in
  let differences =
    List.zip_exn
      state_names
      (List.zip_exn
         (All_state.to_list (model_state t.model))
         (All_state.to_list t.outputs.state |> List.map ~f:(fun bits -> Bits.to_int_trunc !bits)))
    |> List.filter ~f:(fun (_, (model, rtl)) -> model <> rtl)
    |> List.map ~f:(fun (name, (model, rtl)) -> [%message name (model : int) (rtl : int)])
  in
  let differences =
    differences
    @ (if model_rdata = rtl_rdata
       then []
       else [ [%message "host_rdata" ~model:(model_rdata : int) ~rtl:(rtl_rdata : int)] ])
    @
    if Model.pin_out t.model = Bits.to_int_trunc !(t.outputs.pin_out)
       && Model.pin_oe t.model = Bits.to_int_trunc !(t.outputs.pin_oe)
    then []
    else [ [%message "the pin outputs differ"] ]
  in
  if not (List.is_empty differences)
  then
    raise_s
      [%message
        "The hardware and the reference model disagree"
          ~after_cycle:(Model.cycle t.model : int)
          (host : Host.Op.t option)
          ~latest_instructions_newest_first:(t.executed : (int * Isa.t) list)
          (differences : Sexp.t list)];
  rtl_rdata
;;

let run ?pins t ~cycles =
  for _ = 1 to cycles do
    ignore (step ?pins:(Option.map pins ~f:(fun f -> f ())) t ~host:None : int)
  done
;;

(* {1 What the host does, one access per cycle} *)

let write t ~addr data = ignore (step t ~host:(Some (Write { addr; data })) : int)
let read t ~addr = step t ~host:(Some (Read { addr }))

let load t (program : Asm.Program.t) =
  Array.iteri program.words ~f:(fun i word ->
    write t ~addr:(Host.program ~addr:(program.origin + i)) word)
;;

let configure_clock t ~clock ~period ?(phase = 0) (ctrl : Cfg.Clock_ctrl.t) =
  write t ~addr:(Cfg.Clock_reg.addr ~clock Limit) (period - 1);
  write t ~addr:(Cfg.Clock_reg.addr ~clock Phase) phase;
  write t ~addr:(Cfg.Clock_reg.addr ~clock Ctrl) (Cfg.Clock_ctrl.to_int ctrl)
;;

let start_thread t ~thread ~pc =
  write t ~addr:(Host.thread_ctrl ~thread) (Host.Thread_ctrl.to_int (Host.Thread_ctrl.start ~pc))
;;

let set_slot_table t table =
  Array.iteri table ~f:(fun index thread -> write t ~addr:(Host.slot ~index) thread)
;;

(** Sends a word to a thread, waiting until there is room for it. *)
let rec push t ~thread word =
  if read t ~addr:Host.fifo_status land Host.Fifo_status.writable ~thread <> 0
  then write t ~addr:(Host.fifo ~thread) word
  else push t ~thread word
;;

(** Takes a word a thread has sent, if there is one. *)
let pop t ~thread =
  let word = read t ~addr:(Host.fifo ~thread) in
  if word land Host.fifo_valid <> 0 then Some (word land Params.word_mask) else None
;;

let status t ~thread = Host.Thread_status.of_int (read t ~addr:(Host.thread_ctrl ~thread))
