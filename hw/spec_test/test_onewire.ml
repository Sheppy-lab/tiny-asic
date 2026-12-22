(* The 1-Wire master program against a model of a temperature sensor on the wire. *)

open! Core
open Spec
open Harness

let wire = 0 (* uio0 *)
let us = 50 (* cycles of a 50 MHz clock *)
let tick = 3 * us

(** The CRC-8 of 1-Wire, as its documents give it: x^8 + x^5 + x^4 + 1, lowest bit of
    each byte first. *)
let crc8 bytes =
  List.fold bytes ~init:0 ~f:(fun crc byte ->
    List.fold (List.range 0 8) ~init:crc ~f:(fun crc i ->
      let mix = (crc lxor (byte lsr i)) land 1 in
      (crc lsr 1) lxor if mix = 1 then 0x8C else 0))
;;

let with_crc bytes = bytes @ [ crc8 bytes ]

(** A sensor in the style of the DS18B20. It answers a reset, takes the commands "read
    ROM" (0x33), "skip ROM" (0xCC) and "read scratchpad" (0xBE), and notes it when the
    master's timing is outside what its data sheet allows. *)
module Sensor = struct
  type t =
    { rom : int list
    ; scratchpad : int list
    ; mutable now : int
    ; mutable master_was_low : bool
    ; mutable line_was : bool
    ; mutable fell_at : int (** when the master last pulled the line low *)
    ; mutable rose_at : int (** when the line last went high *)
    ; mutable pull_from : int (** the sensor holds the line low between these *)
    ; mutable pull_until : int
    ; mutable sample_at : int option (** when it will look at a bit the master writes *)
    ; mutable shift : int
    ; mutable bits : int
    ; mutable sending : bool list
    ; mutable selected : bool
    ; mutable events : string list
    ; mutable shortest_low : int
    ; mutable shortest_gap : int
    }

  let create ~rom ~scratchpad =
    { rom
    ; scratchpad
    ; now = 0
    ; master_was_low = false
    ; line_was = true
    ; fell_at = 0
    ; rose_at = -1_000_000 (* the bus has been idle for a long time *)
    ; pull_from = 0
    ; pull_until = 0
    ; sample_at = None
    ; shift = 0
    ; bits = 0
    ; sending = []
    ; selected = false
    ; events = []
    ; shortest_low = Int.max_value
    ; shortest_gap = Int.max_value
    }
  ;;

  let event t fmt = ksprintf (fun s -> t.events <- s :: t.events) fmt
  let pulls t = t.pull_from <= t.now && t.now < t.pull_until

  let send t bytes =
    t.sending <- List.concat_map bytes ~f:(fun byte -> List.init 8 ~f:(pin_bit byte))
  ;;

  let command t byte =
    event t "command %02x" byte;
    match byte with
    | 0x33 -> send t t.rom
    | 0xCC -> t.selected <- true
    | 0xBE when t.selected -> send t t.scratchpad
    | _ -> event t "which it does not know"
  ;;

  (** One cycle. [master_low] is whether the master pulls the line low. Returns the
      level of the line. *)
  let step t ~master_low =
    let line = not (master_low || pulls t) in
    (match t.sample_at with
     | Some at when t.now = at ->
       t.sample_at <- None;
       t.shift <- t.shift lor (Bool.to_int line lsl t.bits);
       t.bits <- t.bits + 1;
       if t.bits = 8
       then (
         command t t.shift;
         t.shift <- 0;
         t.bits <- 0)
     | _ -> ());
    if master_low && not t.master_was_low
    then (
      (* The master starts a slot. *)
      if not t.line_was then event t "the master starts a slot while the line is low";
      t.shortest_gap <- Int.min t.shortest_gap (t.now - t.rose_at);
      t.fell_at <- t.now;
      match t.sending with
      | bit :: rest ->
        t.sending <- rest;
        (* A 0 is the line held low for 15 to 60 us; a 1 is nothing. *)
        if not bit
        then (
          t.pull_from <- t.now;
          t.pull_until <- t.now + (30 * us))
      | [] -> t.sample_at <- Some (t.now + (30 * us)))
    else if t.master_was_low && not master_low
    then (
      let low = t.now - t.fell_at in
      t.shortest_low <- Int.min t.shortest_low low;
      if low >= 480 * us
      then (
        (* A reset: answer 15 to 60 us later, for 60 to 240 us. *)
        event t "reset";
        t.sample_at <- None;
        t.sending <- [];
        t.selected <- false;
        t.shift <- 0;
        t.bits <- 0;
        t.pull_from <- t.now + (30 * us);
        t.pull_until <- t.now + (150 * us))
      else if low > 120 * us || (low > 15 * us && low < 60 * us)
      then event t "the line was low for %d us: not a 1, a 0 or a reset" (low / us));
    if line && not t.line_was then t.rose_at <- t.now;
    t.master_was_low <- master_low;
    t.line_was <- line;
    t.now <- t.now + 1;
    line
  ;;
end

(** Runs the program with the host sending [words], one after each answer. Returns the
    answers, the CRC object's value at the end, and the sensor. *)
let run_bus ?(sensor_there = true) words =
  let model = Model.create () in
  load model (program "onewire_master.s");
  Model.cfg_write model ~addr:Cfg.open_drain (1 lsl wire);
  Model.configure_clock model ~clock:0 ~period:tick Cfg.Clock_ctrl.default;
  Model.configure_crc
    model
    ~crc:0
    ~poly:0x8C
    { Cfg.Crc_ctrl.default with follow_in = true; thread = 0 };
  Model.start_thread model ~thread:0 ~pc:0;
  let sensor =
    Sensor.create
      ~rom:(with_crc [ 0x28; 0x4A; 0x91; 0x07; 0xD6; 0x01; 0x3C ])
      ~scratchpad:(with_crc [ 0x91; 0x01; 0x4B; 0x46; 0x7F; 0xFF; 0x0F; 0x10 ])
  in
  let answers = Queue.create () in
  let to_send = ref words in
  let (_ : int array) =
    run
      model
      ~cycles:((List.length words * 30 * 22 * tick) + (1000 * us))
      ~pins:(fun () ->
        (match !to_send with
         | word :: rest
           when Queue.length answers = List.length words - List.length !to_send ->
           assert (Model.host_push model ~thread:0 word);
           to_send := rest
         | _ -> ());
        Option.iter (Model.host_pop model ~thread:0) ~f:(Queue.enqueue answers);
        let master_low =
          pin_bit (Model.pin_oe model) wire && not (pin_bit (Model.pin_out model) wire)
        in
        let line =
          if sensor_there then Sensor.step sensor ~master_low else not master_low
        in
        Bool.to_int line lsl wire)
  in
  let status = Model.thread_status (Model.thread model 0) in
  assert (not status.overrun);
  Queue.to_list answers, Model.cfg_read model ~addr:(Cfg.Crc_reg.addr ~crc:0 Value), sensor
;;

let reset = 0x000
let write byte = 0x200 lor byte
let read = write 0xFF
let read_from_here = 0x300 lor 0xFF
let hex bytes = String.concat ~sep:" " (List.map bytes ~f:(sprintf "%02x"))

let%expect_test "reading a sensor's serial number" =
  let answers, crc, sensor =
    run_bus ([ reset; write 0x33; read_from_here ] @ List.init 7 ~f:(fun _ -> read))
  in
  let presence, rest = List.hd_exn answers, List.tl_exn answers in
  print_s [%message "" ~a_device_answered:(presence = 0 : bool)];
  printf "the command as it was on the line: %s\n" (hex (List.take rest 1));
  printf "serial number: %s\n" (hex (List.drop rest 1));
  print_s [%message "" ~crc_object_at_the_end:(crc : int)];
  print_s
    [%message
      "what the sensor saw"
        ~events:(List.rev sensor.events : string list)
        ~shortest_low_in_us:(sensor.shortest_low / us : int)
        ~shortest_gap_between_slots_in_us:(sensor.shortest_gap / us : int)];
  [%expect {|
    (a_device_answered true)
    the command as it was on the line: 33
    serial number: 28 4a 91 07 d6 01 3c 49
    (crc_object_at_the_end 0)
    ("what the sensor saw" (events (reset "command 33")) (shortest_low_in_us 3)
     (shortest_gap_between_slots_in_us 6))
    |}]
;;

let%expect_test "reading the temperature" =
  let answers, crc, sensor =
    run_bus
      ([ reset; write 0xCC; write 0xBE; read_from_here ] @ List.init 8 ~f:(fun _ -> read))
  in
  let scratchpad = List.drop answers 3 in
  printf "scratchpad: %s\n" (hex scratchpad);
  (match scratchpad with
   | low :: high :: _ ->
     printf "temperature: %.4f degrees\n" (Float.of_int ((high lsl 8) lor low) /. 16.)
   | _ -> ());
  print_s
    [%message
      "" ~crc_object_at_the_end:(crc : int) ~events:(List.rev sensor.events : string list)];
  [%expect {|
    scratchpad: 91 01 4b 46 7f ff 0f 10 25
    temperature: 25.0625 degrees
    ((crc_object_at_the_end 0) (events (reset "command cc" "command be")))
    |}]
;;

let%expect_test "what the CRC is for, and an empty bus" =
  (* The host stops one byte early: the CRC object does not come to 0. *)
  let _, crc, _ =
    run_bus ([ reset; write 0x33; read_from_here ] @ List.init 6 ~f:(fun _ -> read))
  in
  print_s [%message "an answer cut short" ~crc_object_at_the_end:(crc : int)];
  let answers, _, _ = run_bus ~sensor_there:false [ reset; read ] in
  print_s [%message "nothing on the bus" (answers : int list)];
  [%expect {|
    ("an answer cut short" (crc_object_at_the_end 73))
    ("nothing on the bus" (answers (1 255)))
    |}]
;;
