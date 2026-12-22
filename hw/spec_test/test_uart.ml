(* UART programs on the reference model. The timing checks are exact: [decode_uart]
   fails unless every bit is held for precisely the bit time. *)

open! Core
open Spec
open Harness

let bit_cycles = 434 (* 115200 baud from a 50 MHz clock *)
let tx_pin = 12 (* uo4 *)
let rx_pin = 11 (* ui3 *)
let system = Cfg.Clock_ctrl.default

let start_transmitter model ~thread =
  load model (program "uart_tx.s");
  Model.configure_clock model ~clock:0 ~period:bit_cycles system;
  Model.start_thread model ~thread ~pc:0
;;

let start_receiver model ~thread ~origin =
  load model (program "uart_rx.s" ~origin);
  Model.configure_clock
    model
    ~clock:1
    ~period:1
    { system with source = Edges; polarity = Falling; pin = rx_pin };
  Model.configure_clock model ~clock:2 ~period:(bit_cycles / 2) system;
  Model.start_thread model ~thread ~pc:origin
;;

let%expect_test "transmitter: every bit lasts exactly one bit time" =
  let model = Model.create () in
  start_transmitter model ~thread:0;
  let bytes = [ 0x55; 0xa3; 0x00; 0xff ] in
  List.iter bytes ~f:(fun byte -> assert (Model.host_push model ~thread:0 byte));
  let trace = run model ~cycles:(45 * bit_cycles) ~pins:(fun () -> 0) in
  let sent = decode_uart (levels trace ~pin:tx_pin) ~bit_cycles in
  print_s [%message "" ~sent:(hex sent : string) ~overruns:(overruns model : int list)];
  [%expect {| ((sent "55 a3 00 ff") (overruns ())) |}]
;;

let%expect_test "transmitter: a byte that arrives later starts a new frame at once" =
  let model = Model.create () in
  start_transmitter model ~thread:0;
  let cycle = ref 0 in
  let trace =
    run model ~cycles:(40 * bit_cycles) ~pins:(fun () ->
      incr cycle;
      if !cycle = 1000 || !cycle = 9000 then assert (Model.host_push model ~thread:0 !cycle);
      0)
  in
  let sent = decode_uart (levels trace ~pin:tx_pin) ~bit_cycles in
  print_s [%message "" ~sent:(hex sent : string) ~overruns:(overruns model : int list)];
  [%expect {| ((sent "e8 28") (overruns ())) |}]
;;

let receive ?(sender_bit_cycles = bit_cycles) ?gap bytes =
  let model = Model.create () in
  start_receiver model ~thread:0 ~origin:0;
  let wave = uart_wave bytes ~bit_cycles:sender_bit_cycles ?gap in
  let cycle = ref 0 in
  let received = Queue.create () in
  let (_ : int array) =
    run
      model
      ~cycles:(Array.length wave + (2 * bit_cycles))
      ~pins:(fun () ->
        Option.iter (Model.host_pop model ~thread:0) ~f:(Queue.enqueue received);
        let level = !cycle >= Array.length wave || wave.(!cycle) in
        incr cycle;
        Bool.to_int level lsl rx_pin)
  in
  print_s
    [%message
      "" ~received:(hex (Queue.to_list received) : string) ~overruns:(overruns model : int list)]
;;

let%expect_test "receiver" =
  let bytes = [ 0x55; 0xa3; 0x00; 0xff; 0x01; 0x80 ] in
  receive bytes;
  [%expect {| ((received "55 a3 00 ff 01 80") (overruns ())) |}];
  (* A sender whose clock is 3% fast or slow is still within the half-bit margin. *)
  receive bytes ~sender_bit_cycles:421;
  receive bytes ~sender_bit_cycles:447 ~gap:5;
  [%expect {|
    ((received "55 a3 00 ff 01 80") (overruns ()))
    ((received "55 a3 00 ff 01 80") (overruns ()))
    |}]
;;

let%expect_test "two threads: the transmitter's output wired to the receiver's input" =
  let model = Model.create () in
  start_transmitter model ~thread:0;
  start_receiver model ~thread:1 ~origin:64;
  let bytes = List.init 40 ~f:(fun i -> (i * 37) land 0xff) in
  let to_send = Queue.of_list bytes in
  let received = Queue.create () in
  let (_ : int array) =
    run
      model
      ~cycles:(41 * 10 * bit_cycles)
      ~pins:(fun () ->
        (match Queue.peek to_send with
         | Some byte -> if Model.host_push model ~thread:0 byte then ignore (Queue.dequeue_exn to_send : int)
         | None -> ());
        Option.iter (Model.host_pop model ~thread:1) ~f:(Queue.enqueue received);
        Bool.to_int (pin_bit (Model.pin_out model) tx_pin) lsl rx_pin)
  in
  print_s
    [%message
      ""
        ~all_received_in_order:(List.equal Int.equal bytes (Queue.to_list received) : bool)
        ~overruns:(overruns model : int list)];
  [%expect {| ((all_received_in_order true) (overruns ())) |}]
;;

(* The waveform must not depend on how the threads are scheduled, or on what else the
   machine is doing. *)
let%expect_test "the transmitter's waveform is the same under every schedule" =
  let waveform ~slot_table ~busy_threads =
    let model = Model.create () in
    start_transmitter model ~thread:0;
    let spin = Asm.assemble_exn ~origin:100 "spin: add x, 1\n jmp spin" in
    load model spin;
    List.iter busy_threads ~f:(fun thread -> Model.start_thread model ~thread ~pc:100);
    Model.set_slot_table model slot_table;
    List.iter [ 0x12; 0x34; 0x56; 0x78 ] ~f:(fun byte ->
      assert (Model.host_push model ~thread:0 byte));
    let trace = run model ~cycles:(45 * bit_cycles) ~pins:(fun () -> 0) in
    let tx = levels trace ~pin:tx_pin in
    assert (List.is_empty (overruns model));
    (* Line everything up on the falling edge of the first start bit. *)
    let high = Array.findi_exn tx ~f:(fun _ level -> level) |> fst in
    let start =
      Array.findi_exn tx ~f:(fun i level -> i > high && not level) |> fst
    in
    Array.sub tx ~pos:start ~len:(41 * bit_cycles)
  in
  let round_robin = Array.init Params.num_slots ~f:(fun i -> i % Params.num_threads) in
  let reference = waveform ~slot_table:round_robin ~busy_threads:[] in
  let same name ~slot_table ~busy_threads =
    let equal = Array.equal Bool.equal reference (waveform ~slot_table ~busy_threads) in
    printf "%-45s %s\n" name (if equal then "identical" else "DIFFERENT")
  in
  same "seven other threads running" ~slot_table:round_robin ~busy_threads:[ 1; 2; 3; 4; 5; 6; 7 ];
  same
    "one slot in sixteen"
    ~slot_table:(Array.init Params.num_slots ~f:(fun i -> if i = 5 then 0 else 1 + (i % 7)))
    ~busy_threads:[ 1; 2; 3; 4; 5; 6; 7 ];
  same
    "every other slot"
    ~slot_table:(Array.init Params.num_slots ~f:(fun i -> if i % 2 = 0 then 0 else 1))
    ~busy_threads:[ 1 ];
  [%expect {|
    seven other threads running                   identical
    one slot in sixteen                           identical
    every other slot                              identical
    |}]
;;

(* {1 One copy of a program on several threads} *)

let%expect_test "three transmitters from one copy of the program, each at its own speed" =
  let model = Model.create () in
  load model (program "uart_tx.s");
  (* The program names pin uo4 and clock c0. Thread t gets pin uo(4 + t), clock c(t). *)
  let speeds = [ 434; 100; 37 ] in
  List.iteri speeds ~f:(fun thread bit_cycles ->
    Model.configure_clock model ~clock:thread ~period:bit_cycles system;
    Model.set_thread_base model ~thread { pin = thread; clock = thread };
    Model.start_thread model ~thread ~pc:0);
  Model.set_slot_table model (Array.init Params.num_slots ~f:(fun slot -> slot % 3));
  let messages = [ "one"; "second"; "the third" ] in
  let to_send =
    List.map messages ~f:(fun message ->
      Queue.of_list (String.to_list message |> List.map ~f:Char.to_int))
  in
  let trace =
    run model ~cycles:(35 * 434) ~pins:(fun () ->
      List.iteri to_send ~f:(fun thread queue ->
        match Queue.peek queue with
        | Some byte ->
          if Model.host_push model ~thread byte then ignore (Queue.dequeue_exn queue : int)
        | None -> ());
      0)
  in
  List.iteri speeds ~f:(fun thread bit_cycles ->
    let sent = decode_uart (levels trace ~pin:(tx_pin + thread)) ~bit_cycles in
    printf
      "pin uo%d, %3d cycles a bit: %S\n"
      (4 + thread)
      bit_cycles
      (String.of_char_list (List.map sent ~f:Char.of_int_exn)));
  print_s [%message "" ~overruns:(overruns model : int list)];
  [%expect {|
    pin uo4, 434 cycles a bit: "one"
    pin uo5, 100 cycles a bit: "second"
    pin uo6,  37 cycles a bit: "the third"
    (overruns ())
    |}]
;;

let%expect_test "a thread's clock offset moves the registers of the clocks it names" =
  let model = Model.create () in
  load
    model
    (Asm.assemble_exn
       {|
        li    x, 123
        cfgw  c0.limit, x         ; the thread's own clock
        cfgw  c1.phase, x         ; and the next one
        cfgw  c7.out, x
        cfgr  y, c0.limit
        push  y
        cfgw  crc0.poly, x        ; not a clock: stays where it is
        halt
|});
  Model.set_thread_base model ~thread:0 { pin = 0; clock = 6 };
  Model.start_thread model ~thread:0 ~pc:0;
  let (_ : int array) = run model ~cycles:100 ~pins:(fun () -> 0) in
  let written =
    List.filter_map (List.range 0 0x40) ~f:(fun addr ->
      match Model.cfg_read model ~addr with
      | 0 -> None
      | value -> Some (sprintf "%02x: %d" addr value))
  in
  (* c6.limit is 0x18, c7.phase 0x1e, c5.out 0x35, crc0.poly 0x29. *)
  print_s
    [%message
      "" (written : string list) ~read_back:(Model.host_pop model ~thread:0 : int option)];
  [%expect {| ((written ("18: 123" "1e: 123" "29: 123" "35: 27")) (read_back (123))) |}]
;;

let%expect_test "a thread's pin offset moves the pins it reads, tests and drives" =
  let model = Model.create () in
  load
    model
    (Asm.assemble_exn
       {|
wait:   jnpin ui0, wait  for 1    ; wait for the input to go high
        in    ui0, 2
        push  isr
        set   uio1, 1
        out   uio6, 3    for 1    ; three pins from the low bits of osr
        halt
|});
  Model.configure_clock model ~clock:0 ~period:2 system;
  let run_with ~base ~input =
    Model.set_thread_base model ~thread:0 { pin = base; clock = 0 };
    Model.start_thread model ~thread:0 ~pc:0;
    Model.cfg_write model ~addr:Cfg.out_clear 0xFFFF;
    Model.cfg_write model ~addr:Cfg.drive_clear 0xFF;
    Model.set_slot_table model (Array.create ~len:Params.num_slots 0);
    (* osr is zero after a start, so [out] drives its three pins low. *)
    let (_ : int array) = run model ~cycles:40 ~pins:(fun () -> input) in
    printf
      "offset %2d: read %04x, out %04x, driven %02x\n"
      base
      (Option.value_exn (Model.host_pop model ~thread:0))
      (Model.pin_out model)
      (Model.pin_oe model)
  in
  (* Inputs: pin 8 is ui0. With offset 3 the program watches pin 11, and reads 11 and 12. *)
  run_with ~base:0 ~input:0b0000_0011_0000_0000;
  run_with ~base:3 ~input:0b0001_1000_0000_0000;
  (* Pin numbers wrap: with offset 9, ui0 is pin 1 and [in] reads pins 1 and 2; uio6 is
     pin 15, and [out] goes on to pins 0 and 1. *)
  run_with ~base:9 ~input:0b0000_0000_0000_0110;
  [%expect {|
    offset  0: read c000, out 0002, driven c2
    offset  3: read c000, out 0010, driven 10
    offset  9: read c000, out 0400, driven 03
    |}]
;;
