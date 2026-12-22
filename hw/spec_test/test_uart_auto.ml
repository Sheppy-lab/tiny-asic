(* The UART receiver that finds the sender's speed by itself. *)

open! Core
open Spec
open Harness

let rx_pin = 11 (* ui3 *)
let hex bytes = String.concat ~sep:" " (List.map bytes ~f:(sprintf "%02x"))

(** Runs the receiver while the line carries [waves] one after another. Returns the bytes
    received and the bit time found, in cycles. *)
let receive ?(slots = Array.init Params.num_slots ~f:(fun slot -> slot % 8)) waves =
  let model = Model.create () in
  load model (program "uart_rx_auto.s");
  let on_edges : Cfg.Clock_ctrl.t =
    { Cfg.Clock_ctrl.default with polarity = Both; pin = rx_pin }
  in
  Model.configure_clock model ~clock:1 ~period:65536 { on_edges with on_edge = Tick };
  Model.configure_clock
    model
    ~clock:2
    ~period:65536
    ~phase:0
    { on_edges with on_edge = Resync };
  Model.set_slot_table model slots;
  Model.start_thread model ~thread:0 ~pc:0;
  (* The line is quiet before anything is sent. *)
  let wave = Array.concat (Array.create ~len:140_000 true :: waves) in
  let cycle = ref 0 in
  let received = Queue.create () in
  let (_ : int array) =
    run
      model
      ~cycles:(Array.length wave + 200_000)
      ~pins:(fun () ->
        Option.iter (Model.host_pop model ~thread:0) ~f:(Queue.enqueue received);
        let level = !cycle >= Array.length wave || wave.(!cycle) in
        incr cycle;
        Bool.to_int level lsl rx_pin)
  in
  let status = Model.thread_status (Model.thread model 0) in
  if status.overrun then print_endline "A DEADLINE WAS MISSED";
  ( Queue.to_list received
  , Model.cfg_read model ~addr:(Cfg.Clock_reg.addr ~clock:2 Limit) + 1 )
;;

let text = "AT+HELLO\r"
let bytes_of text = List.map (String.to_list text) ~f:Char.to_int
let text_of bytes = String.escaped (String.of_char_list (List.map bytes ~f:Char.of_int_exn))

let%expect_test "senders at any speed" =
  List.iter
    [ "9600 baud", 5208
    ; "115200 baud", 434
    ; "250000 baud", 200
    ; "a speed of no standard", 333
    ; "1200 baud", 41667
    ]
    ~f:(fun (name, bit_cycles) ->
      let received, found = receive [ uart_wave (bytes_of text) ~bit_cycles ] in
      printf
        "%-24s %5d cycles to a bit: found %5d, received %S\n"
        name
        bit_cycles
        found
        (text_of received));
  [%expect {|
    9600 baud                 5208 cycles to a bit: found  5208, received "AT+HELLO\\r"
    115200 baud                434 cycles to a bit: found   434, received "AT+HELLO\\r"
    250000 baud                200 cycles to a bit: found   200, received "AT+HELLO\\r"
    a speed of no standard     333 cycles to a bit: found   333, received "AT+HELLO\\r"
    1200 baud                41667 cycles to a bit: found 41667, received "AT+HELLO\\r"
    |}]
;;

let%expect_test "a thread with every second slot keeps up with faster senders" =
  List.iter [ "500000 baud", 100; "a million baud", 50 ] ~f:(fun (name, bit_cycles) ->
    let received, found =
      receive
        ~slots:(Array.init Params.num_slots ~f:(fun slot -> slot % 2))
        [ uart_wave (bytes_of text) ~bit_cycles ]
    in
    printf
      "%-24s %5d cycles to a bit: found %5d, received %S\n"
      name
      bit_cycles
      found
      (text_of received));
  [%expect {|
    500000 baud                100 cycles to a bit: found   100, received "AT+HELLO\\r"
    a million baud              50 cycles to a bit: found    50, received "AT+HELLO\\r"
    |}]
;;

let%expect_test "the sender's clock is not the one that was measured" =
  (* The first byte at one speed, the rest 4 % slower and 4 % faster: every edge puts
     the receiver's clock right again. *)
  List.iter [ 451; 417 ] ~f:(fun later ->
    let received, found =
      receive
        [ uart_wave [ Char.to_int 'A' ] ~bit_cycles:434
        ; uart_wave (bytes_of "T+HELLO\r") ~bit_cycles:later
        ]
    in
    printf "then %d cycles to a bit: found %d, received %S\n" later found (text_of received));
  [%expect {|
    then 451 cycles to a bit: found 434, received "AT+HELLO\\r"
    then 417 cycles to a bit: found 434, received "AT+HELLO\\r"
    |}]
;;

let%expect_test "the sender changes its speed" =
  (* The sender holds the line low for longer than a byte: the receiver finds no stop
     bit, waits for the line to be quiet, and measures again. *)
  List.iter [ "slower", 5208; "faster", 100 ] ~f:(fun (name, later) ->
    let received, found =
      receive
        [ uart_wave (bytes_of "AT\r") ~bit_cycles:434
        ; Array.create ~len:6000 false
        ; uart_wave (bytes_of "AT+AGAIN\r") ~bit_cycles:later ~idle:100_000
        ]
    in
    printf "then %s: found %d, received %S\n" name found (text_of received));
  [%expect {|
    then slower: found 5208, received "AT\\rAT+AGAIN\\r"
    then faster: found 100, received "AT\\rAT+AGAIN\\r"
    |}]
;;
