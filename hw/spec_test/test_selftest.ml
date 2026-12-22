(* The self-test program: the chip checks itself with nothing connected.

   The bidirectional pins read as what the chip drives on them, as a pin does through
   its own pad. The tests then break something and show that the program notices. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

(** The demo board's display, from the eight output pins: segments a to g and the
    decimal point. *)
let display pins =
  let on i = pin_bit pins (8 + i) in
  let seg i text = if on i then text else String.make (String.length text) ' ' in
  String.concat
    ~sep:"\n"
    [ " " ^ seg 0 "_"
    ; seg 5 "|" ^ seg 6 "_" ^ seg 1 "|"
    ; seg 4 "|" ^ seg 3 "_" ^ seg 2 "|" ^ seg 7 "."
    ]
;;

(** Runs the self-test until thread 0 halts. [pads] gives what the bidirectional pins
    read as, from what the chip drives. Returns the words the program sent. *)
let run_selftest ?(edit = Fn.id) ?(pads = fun ~driven -> driven) ?(limit = 20_000) (chip : Chip.t) =
  let model = chip.model in
  chip.load (Asm.assemble_exn (edit (In_channel.read_all "../programs/selftest.s")));
  chip.start_thread ~thread:0 ~pc:0;
  let cycles = ref 0 in
  while (not (Model.thread model 0).halted) && !cycles < limit do
    let out = Model.pin_out model
    and oe = Model.pin_oe model in
    (* A pin that nothing drives reads high here. *)
    chip.step ~pins:(pads ~driven:(out lor lnot oe land 0xff));
    incr cycles
  done;
  let rec words acc =
    match chip.pop ~thread:0 with
    | Some word -> words (word :: acc)
    | None -> List.rev acc
  in
  let words = words [] in
  let result =
    match words with
    | [ 0 ] -> "passed"
    | [ check; got; wanted ] -> sprintf "check %d failed: got %04x, wanted %04x" check got wanted
    | _ when not (Model.thread model 0).halted ->
      sprintf "stuck at address %d" (Model.thread model 0).pc
    | words -> sprintf "?? %s" (Sexp.to_string [%sexp (words : int list)])
  in
  printf "%s, after %d cycles\n%s\n" result !cycles (display (Model.pin_out model));
  print_s
    [%message
      ""
        ~pins_still_driven:(Model.pin_oe model land 0xff : int)
        ~threads_that_were_late:(overruns model : int list)]
;;

let model_chip () = Chip.of_model (Model.create ())

let%expect_test "a good chip passes" =
  run_selftest (model_chip ());
  [%expect {|
    passed, after 3506 cycles
     _
    |_|
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    |}]
;;

let%expect_test "a pin that is stuck, or two that are joined" =
  run_selftest (model_chip ()) ~pads:(fun ~driven -> driven land lnot 0x08);
  run_selftest (model_chip ()) ~pads:(fun ~driven ->
    (* Pins 5 and 6 shorted: both read low if either is driven low. *)
    if pin_bit driven 5 && pin_bit driven 6 then driven else driven land lnot 0x60);
  run_selftest (model_chip ()) ~pads:(fun ~driven -> driven lor 0x01);
  [%expect {|
    check 3 failed: got 52a5, wanted 5aa5, after 1378 cycles
     _
    |_
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    check 3 failed: got 1a85, wanted 5aa5, after 1378 cycles
     _
    |_
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    check 3 failed: got 5ba5, wanted 5aa5, after 1378 cycles
     _
    |_
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    |}]
;;

let%expect_test "a clock that is one cycle out" =
  (* The program expects 100 cycles between edges; this makes the wave 101. *)
  let edit source =
    let changed =
      String.substr_replace_first
        source
        ~pattern:"li    x, 99\n        cfgw  WAVE.limit"
        ~with_:"li    x, 100\n        cfgw  WAVE.limit"
    in
    assert (not (String.equal source changed));
    changed
  in
  run_selftest (model_chip ()) ~edit;
  [%expect {|
    check 6 failed: got 0064, wanted 0063, after 2834 cycles
     _
    |_
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    |}]
;;
