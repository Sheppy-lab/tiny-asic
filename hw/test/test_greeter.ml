open! Core
open! Hardcaml
open Protocol_emulator
module Sim = Cyclesim.With_interface (Tt_top.I) (Tt_top.O)

let clocks_per_bit = 5

(* A software UART receiver: watches the TX pin cycle by cycle and decodes 8N1 frames,
   checking that every bit is held for exactly [clocks_per_bit] cycles. *)
let receive_bytes sim ~count =
  let inputs : _ Tt_top.I.t = Cyclesim.inputs sim in
  let outputs : _ Tt_top.O.t = Cyclesim.outputs sim in
  let tx () =
    Cyclesim.cycle sim;
    Bits.to_bool (Bits.( .:() ) !(outputs.uo_out) Tt_top.uart_tx_pin)
  in
  let bit () =
    let levels = List.init clocks_per_bit ~f:(fun _ -> tx ()) in
    match List.dedup_and_sort levels ~compare:Bool.compare with
    | [ level ] -> level
    | _ -> raise_s [%message "TX changed in the middle of a bit" (levels : bool list)]
  in
  inputs.rst_n := Bits.gnd;
  Cyclesim.cycle ~n:4 sim;
  inputs.rst_n := Bits.vdd;
  (* Explicit loops: the order in which the pin is sampled matters, and [List.init] does
     not promise to call its function in index order. *)
  let received = Buffer.create count in
  for _ = 1 to count do
    (* Skip idle time; the cycle that ends the loop is the first of the start bit. *)
    while tx () do
      ()
    done;
    for _ = 2 to clocks_per_bit do
      assert (not (tx ()))
    done;
    let data = ref 0 in
    for i = 0 to 7 do
      if bit () then data := !data lor (1 lsl i)
    done;
    assert (bit ());
    Buffer.add_char received (Char.of_int_exn !data)
  done;
  Buffer.contents received
;;

let%expect_test "the chip prints its greeting over UART, repeatedly" =
  let scope = Scope.create ~flatten_design:true () in
  let sim = Sim.create (Tt_top.create ~clocks_per_bit scope) in
  let received = receive_bytes sim ~count:(2 * String.length Greeter.message) in
  print_endline (String.escaped received);
  [%expect {| Hello, Tiny Tapeout!\r\nHello, Tiny Tapeout!\r\n |}];
  let outputs : _ Tt_top.O.t = Cyclesim.outputs sim in
  print_s [%message "" ~uio_oe:(!(outputs.uio_oe) : Bits.Hex.t)];
  [%expect {| (uio_oe 8'h00) |}]
;;
