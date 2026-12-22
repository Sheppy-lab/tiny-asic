(* The chip as a 1-Wire temperature sensor, [onewire_sensor.s]: first with a master
   written from the data sheet's timing, then with the chip's own master program on
   another thread and another pin, the two pins tied together. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let wire = 0 (* uio0 *)
let us = 50 (* cycles of a 50 MHz clock *)
let crc8 = Test_onewire.crc8
let hex = Test_onewire.hex

(** Loads the sensor's program, sets its clocks and CRC object, and starts it. *)
let start (chip : Chip.t) =
  let program = program "onewire_sensor.s" in
  chip.load program;
  chip.cfg_write ~addr:Cfg.open_drain 0b11;
  chip.configure_clock
    ~clock:0
    ~period:(300 * us)
    { Cfg.Clock_ctrl.default with
      on_edge = Resync
    ; polarity = Falling
    ; pin = wire
    ; gate = Some (wire, false)
    };
  chip.configure_clock
    ~clock:1
    ~period:1
    { Cfg.Clock_ctrl.default with source = Edges; polarity = Falling; pin = wire };
  chip.configure_clock ~clock:2 ~period:us Cfg.Clock_ctrl.default;
  chip.cfg_write ~addr:(Cfg.Crc_reg.addr ~crc:0 Poly) 0x8C;
  chip.cfg_write
    ~addr:(Cfg.Crc_reg.addr ~crc:0 Ctrl)
    (Cfg.Crc_ctrl.to_int { follow_in = false; follow_out = true; thread = 1 });
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "watch");
  program
;;

(** What the host does to set the temperature, in sixteenths of a degree. *)
let set_temperature (chip : Chip.t) program sixteenths =
  let t = sixteenths land 0xffff in
  chip.host_write
    ~addr:(Host.program ~addr:(Asm.Program.label_exn program "scratchpad"))
    (t land 0xff lor ((t lsr 8) lsl 16))
;;

let device_low (chip : Chip.t) pin =
  pin_bit (Model.pin_oe chip.model) pin && not (pin_bit (Model.pin_out chip.model) pin)
;;

(** A master, with the timing of the sensor's data sheet. [slot] and [sample] are in
    microseconds: how long a bit takes, and when the master looks at a bit it reads. *)
module Master = struct
  type t =
    { chip : Chip.t
    ; slot : int
    ; sample : int
    ; mutable cycle : int
    ; mutable line : bool
    ; mutable fell : int (** when the master last pulled the wire low *)
    ; mutable sensor_was_low : bool
    ; mutable sensor_fell : int
    ; mutable slowest : int (** most cycles from the master's edge to the sensor's *)
    ; mutable lows : int list (** how long the sensor held the wire low, each time *)
    }

  let create ?(slot = 70) ?(sample = 12) chip =
    { chip
    ; slot
    ; sample
    ; cycle = 0
    ; line = true
    ; fell = 0
    ; sensor_was_low = false
    ; sensor_fell = 0
    ; slowest = 0
    ; lows = []
    }
  ;;

  let step t ~low =
    let sensor = device_low t.chip wire in
    if sensor && not t.sensor_was_low
    then (
      t.sensor_fell <- t.cycle;
      if not t.line then t.slowest <- Int.max t.slowest (t.cycle - t.fell));
    if t.sensor_was_low && not sensor then t.lows <- (t.cycle - t.sensor_fell) :: t.lows;
    t.sensor_was_low <- sensor;
    t.line <- not (low || sensor);
    t.chip.step ~pins:(Bool.to_int t.line lsl wire);
    t.cycle <- t.cycle + 1
  ;;

  let hold t ~low micros =
    for _ = 1 to micros * us do
      step t ~low
    done
  ;;

  (** A reset. Returns when the sensor's presence pulse began and how long it was, in
      microseconds after the master let go, if there was one. *)
  let reset t =
    hold t ~low:true 480;
    let released = t.cycle in
    t.lows <- [];
    hold t ~low:false 480;
    match t.lows with
    | [ length ] -> Some ((t.sensor_fell - released) / us, length / us)
    | _ -> None
  ;;

  let write_bit t bit =
    t.fell <- t.cycle;
    let low = if bit then 6 else 60 in
    hold t ~low:true low;
    hold t ~low:false (t.slot - low)
  ;;

  let read_bit t =
    t.fell <- t.cycle;
    hold t ~low:true 3;
    hold t ~low:false (t.sample - 3);
    let bit = t.line in
    hold t ~low:false (t.slot - t.sample);
    bit
  ;;

  let write t byte = List.iter (List.range 0 8) ~f:(fun i -> write_bit t (pin_bit byte i))

  let read t =
    List.fold (List.range 0 8) ~init:0 ~f:(fun acc i -> acc lor (Bool.to_int (read_bit t) lsl i))
  ;;

  let read_bytes t n = List.map (List.range 0 n) ~f:(fun _ -> read t)
end

let with_crc bytes =
  sprintf "%s, CRC %s" (hex bytes)
    (if crc8 bytes = 0 then "right" else "WRONG")
;;

let temperature bytes =
  match bytes with
  | low :: high :: _ ->
    let t = low lor (high lsl 8) in
    let t = if t >= 0x8000 then t - 0x10000 else t in
    sprintf "%.4f degrees" (Float.of_int t /. 16.)
  | _ -> "?"
;;

let presence = function
  | Some (after, length) ->
    sprintf "the sensor answers %d us after the master lets go, for %d us" after length
  | None -> "NO ANSWER"
;;

let%expect_test "a master reads the serial number and the temperature" =
  let chip = Chip.of_model (Model.create ()) in
  let program = start chip in
  let m = Master.create chip in
  Master.hold m ~low:false 100;
  printf "reset: %s\n" (presence (Master.reset m));
  Master.write m 0x33;
  printf "serial number: %s\n" (with_crc (Master.read_bytes m 8));
  let read_temperature () =
    ignore (Master.reset m : (int * int) option);
    Master.write m 0xCC;
    Master.write m 0xBE;
    let bytes = Master.read_bytes m 9 in
    printf "scratchpad: %s: %s\n" (with_crc bytes) (temperature bytes)
  in
  read_temperature ();
  set_temperature chip program (-168);
  read_temperature ();
  set_temperature chip program 1364;
  read_temperature ();
  let lows = List.filter m.lows ~f:(fun l -> l < 100 * us) in
  printf
    "to send a 0 the sensor has the wire low %d cycles after the master's edge at most, for %d \
     to %d us\n"
    m.slowest
    (List.fold lows ~init:Int.max_value ~f:Int.min / us)
    (List.fold lows ~init:0 ~f:Int.max / us);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    reset: the sensor answers 32 us after the master lets go, for 120 us
    serial number: 28 4a 91 07 d6 01 3c 49, CRC right
    scratchpad: 91 01 4b 46 7f ff 0f 10 25, CRC right: 25.0625 degrees
    scratchpad: 58 ff 4b 46 7f ff 0f 10 ac, CRC right: -10.5000 degrees
    scratchpad: 54 05 4b 46 7f ff 0f 10 5c, CRC right: 85.2500 degrees
    to send a 0 the sensor has the wire low 3 cycles after the master's edge at most, for 30 to 30 us
    (threads_that_were_late ())
    |}]
;;

let%expect_test "a reset in the middle, a command it does not know, the fastest master allowed" =
  let chip = Chip.of_model (Model.create ()) in
  let (_ : Asm.Program.t) = start chip in
  let m = Master.create chip in
  Master.hold m ~low:false 100;
  ignore (Master.reset m : (int * int) option);
  Master.write m 0x33;
  printf "three bytes of the serial number: %s\n" (hex (Master.read_bytes m 3));
  printf "reset: %s\n" (presence (Master.reset m));
  Master.write m 0x33;
  printf "serial number: %s\n" (with_crc (Master.read_bytes m 8));
  ignore (Master.reset m : (int * int) option);
  Master.write m 0x44;
  printf "after a command it does not know: %s\n" (hex (Master.read_bytes m 2));
  (* Bits of 61 us with 1 us between them, looked at 14 us in. *)
  let m = Master.create chip ~slot:62 ~sample:14 in
  ignore (Master.reset m : (int * int) option);
  Master.write m 0xCC;
  Master.write m 0xBE;
  printf "the fastest master: scratchpad %s\n" (with_crc (Master.read_bytes m 9));
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    three bytes of the serial number: 28 4a 91
    reset: the sensor answers 30 us after the master lets go, for 120 us
    serial number: 28 4a 91 07 d6 01 3c 49, CRC right
    after a command it does not know: ff ff
    the fastest master: scratchpad 91 01 4b 46 7f ff 0f 10 25, CRC right
    (threads_that_were_late ())
    |}]
;;

(** The chip's own master program on thread 2, with its pin moved to uio1 and its clock
    to c3, and the two pins tied together. Returns the master's answers. *)
let own_master (chip : Chip.t) words =
  let sensor = start chip in
  let master = program ~origin:(Array.length sensor.words) "onewire_master.s" in
  chip.load master;
  chip.host_write
    ~addr:(Host.thread_base ~thread:2)
    (Host.Thread_base.to_int { pin = 1; clock = 3 });
  chip.configure_clock ~clock:3 ~period:(3 * us) Cfg.Clock_ctrl.default;
  chip.start_thread ~thread:2 ~pc:master.origin;
  let answers = Queue.create () in
  let to_send = ref words in
  let cycle = ref 0 in
  let limit = List.length words * 30 * 22 * 3 * us in
  while Queue.length answers < List.length words && !cycle < limit do
    (match !to_send with
     | word :: rest when Queue.length answers = List.length words - List.length !to_send ->
       chip.host_write ~addr:(Host.fifo ~thread:2) word;
       to_send := rest
     | _ -> ());
    let line = not (device_low chip 0 || device_low chip 1) in
    chip.step ~pins:(if line then 0b11 else 0);
    incr cycle;
    if !cycle % 64 = 0 then Option.iter (chip.pop ~thread:2) ~f:(Queue.enqueue answers)
  done;
  Queue.to_list answers
;;

let%expect_test "the chip's 1-Wire master reads the chip's 1-Wire sensor: two pins tied together" =
  let chip = Chip.of_model (Model.create ()) in
  let reset = Test_onewire.reset
  and write = Test_onewire.write
  and read = Test_onewire.read in
  let answers =
    own_master chip ([ reset; write 0xCC; write 0xBE ] @ List.init 9 ~f:(fun _ -> read))
  in
  (match answers with
   | presence :: _ :: _ :: bytes ->
     printf "reset: %s\n" (if presence = 0 then "a sensor answered" else "NO SENSOR");
     printf "scratchpad: %s: %s\n" (with_crc bytes) (temperature bytes)
   | _ -> print_endline "NO ANSWERS");
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    reset: a sensor answered
    scratchpad: 91 01 4b 46 7f ff 0f 10 25, CRC right: 25.0625 degrees
    (threads_that_were_late ())
    |}]
;;
