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
