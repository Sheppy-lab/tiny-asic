(* The whole chip, driven through its pins, next to the reference model.

   The model has no SPI link. So the tests watch the accesses that the chip's SPI link
   makes to the host's registers, give the model the same accesses in the same cycles,
   and compare every register after every cycle, as [Lockstep] does. What the SPI link
   itself must do is checked separately: each transaction must produce exactly the
   accesses the protocol says, and return what those accesses read. *)
open! Core
open! Hardcaml
open Spec
open Protocol_emulator
module Sim = Cyclesim.With_interface (Tt_top.I) (Tt_top.O_with_debug)
module All_state = Engine.All_state

type t =
  { sim : Sim.t
  ; inputs : Bits.t ref Tt_top.I.t
  ; before : Bits.t ref Tt_top.O_with_debug.t (** outputs before the clock edge *)
  ; after : Bits.t ref Tt_top.O_with_debug.t (** and after it *)
  ; model : Model.t
  ; mutable ui_in : int
  ; mutable uio_in : int
  ; mutable accesses : (Host.Op.t * int) list
  (** the accesses the SPI link has made, newest first, with what each read *)
  ; uo_trace : int Queue.t (** uo_out after every cycle *)
  }

let bit value index = (value lsr index) land 1
let set_bit value index level = value land lnot (1 lsl index) lor (Bool.to_int level lsl index)
let to_int bits = Bits.to_int_trunc !bits

let state_names = All_state.to_list All_state.port_names

(** One clock cycle. *)
let step t =
  t.inputs.ui_in := Bits.of_unsigned_int ~width:8 t.ui_in;
  t.inputs.uio_in := Bits.of_unsigned_int ~width:8 t.uio_in;
  Cyclesim.cycle t.sim;
  let host : Host.Op.t option =
    let bus = t.before.debug.host in
    if to_int bus.valid = 0
    then None
    else if to_int bus.write = 1
    then Some (Write { addr = to_int bus.addr; data = to_int bus.wdata })
    else Some (Read { addr = to_int bus.addr })
  in
  let rdata = Model.step_host t.model ~pins:((t.ui_in lsl 8) lor t.uio_in) ~host in
  Option.iter host ~f:(fun op -> t.accesses <- (op, rdata) :: t.accesses);
  let differences =
    List.zip_exn
      state_names
      (List.zip_exn
         (All_state.to_list (Lockstep.model_state t.model))
         (All_state.to_list t.after.debug.state |> List.map ~f:to_int))
    |> List.filter ~f:(fun (_, (model, rtl)) -> model <> rtl)
    |> List.map ~f:(fun (name, (model, rtl)) -> [%message name (model : int) (rtl : int)])
  in
  let rtl_rdata = to_int t.after.debug.host_rdata in
  if (not (List.is_empty differences)) || rdata <> rtl_rdata
  then
    raise_s
      [%message
        "The chip and the reference model disagree"
          ~after_cycle:(Model.cycle t.model : int)
          (host : Host.Op.t option)
          ~model_rdata:(rdata : int)
          (rtl_rdata : int)
          (differences : Sexp.t list)];
  (* The pins are the machine's outputs, except while the SPI link answers. *)
  let uo_out = to_int t.after.pins.uo_out in
  let spi_active = bit t.model.sync1 (8 + Tt_top.spi_cs_n_pin) = 0 in
  let expected_uo = Model.pin_out t.model lsr 8 in
  let mask = if spi_active then lnot (1 lsl Tt_top.spi_miso_pin) land 0xFF else 0xFF in
  if uo_out land mask <> expected_uo land mask
     || to_int t.after.pins.uio_out <> Model.pin_out t.model land 0xFF
     || to_int t.after.pins.uio_oe <> Model.pin_oe t.model
  then raise_s [%message "The chip's pins are not the machine's outputs" (uo_out : int)];
  Queue.enqueue t.uo_trace uo_out
;;

let run t ~cycles =
  for _ = 1 to cycles do
    step t
  done
;;

let create () =
  let scope = Scope.create ~flatten_design:true () in
  let sim = Sim.create (Tt_top.create_with_debug scope) in
  let inputs = Cyclesim.inputs sim in
  let before = Cyclesim.outputs ~clock_edge:Before sim in
  (* Reset, with the SPI link idle. The model starts when the chip's registers are
     released. *)
  let ui_in = 1 lsl Tt_top.spi_cs_n_pin in
  inputs.ena := Bits.vdd;
  inputs.ui_in := Bits.of_unsigned_int ~width:8 ui_in;
  inputs.rst_n := Bits.gnd;
  Cyclesim.cycle ~n:4 sim;
  inputs.rst_n := Bits.vdd;
  Cyclesim.cycle sim;
  while to_int before.debug.clear = 1 do
    Cyclesim.cycle sim
  done;
  let t =
    { sim
    ; inputs
    ; before
    ; after = Cyclesim.outputs ~clock_edge:After sim
    ; model = Model.create ()
    ; ui_in
    ; uio_in = 0
    ; accesses = []
    ; uo_trace = Queue.create ()
    }
  in
  (* The cycle that ended the loop above was the first with the registers released. *)
  ignore (Model.step_host t.model ~pins:(ui_in lsl 8) ~host:None : int);
  t
;;

(* {1 The host's side of the SPI link} *)

let set_ui t pin level = t.ui_in <- set_bit t.ui_in pin level

(** One SPI transaction: sends [bytes], returns the bytes received. [half_period] is the
    time the SPI clock spends high, and low, in cycles of the chip's clock. *)
let spi t ?(half_period = 4) ?(stop_after_bits = Int.max_value) bytes =
  let received = Queue.create () in
  set_ui t Tt_top.spi_cs_n_pin false;
  run t ~cycles:half_period;
  let bits_sent = ref 0 in
  List.iter bytes ~f:(fun byte ->
    let input = ref 0 in
    for index = 7 downto 0 do
      if !bits_sent < stop_after_bits
      then (
        set_ui t Tt_top.spi_mosi_pin (bit byte index = 1);
        run t ~cycles:half_period;
        (* The host samples just before it raises the clock. *)
        input := (!input lsl 1) lor bit (to_int t.after.pins.uo_out) Tt_top.spi_miso_pin;
        set_ui t Tt_top.spi_sck_pin true;
        run t ~cycles:half_period;
        set_ui t Tt_top.spi_sck_pin false;
        incr bits_sent)
    done;
    Queue.enqueue received !input);
  run t ~cycles:half_period;
  set_ui t Tt_top.spi_cs_n_pin true;
  run t ~cycles:half_period;
  Queue.to_list received
;;

let write t ?half_period ?narrow ?increment ~addr words =
  ignore (spi t ?half_period (Spi.write_bytes ?narrow ?increment ~addr words) : int list)
;;

let read t ?half_period ?narrow ?increment ~addr ~count () =
  spi t ?half_period (Spi.read_bytes ?narrow ?increment ~addr ~count ())
  |> Spi.words_read ?narrow
;;

let load t (program : Asm.Program.t) =
  write
    t
    ~increment:true
    ~addr:(Host.program ~addr:program.origin)
    (Array.to_list program.words)
;;

let configure_clock t ~clock ~period ?(phase = 0) (ctrl : Cfg.Clock_ctrl.t) =
  let reg r = Cfg.Clock_reg.addr ~clock r in
  write t ~narrow:true ~addr:(reg Limit) [ period - 1 ];
  write t ~narrow:true ~addr:(reg Phase) [ phase ];
  write t ~narrow:true ~addr:(reg Ctrl) [ Cfg.Clock_ctrl.to_int ctrl ]
;;

let start_thread t ~thread ~pc =
  write
    t
    ~narrow:true
    ~addr:(Host.thread_ctrl ~thread)
    [ Host.Thread_ctrl.to_int (Host.Thread_ctrl.start ~pc) ]
;;

(** The accesses made since the last call, oldest first. *)
let take_accesses t =
  let accesses = List.rev t.accesses in
  t.accesses <- [];
  accesses
;;
