(* The PS/2 keyboard on the hardware next to the model. *)

open! Core
open Spec_test

let%expect_test "typing, and a reset from the PC: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  let (_ : Spec.Asm.Program.t) = Test_ps2.start chip in
  Test_ps2.type_ chip [ 0x1c; 0xf0 ];
  let pc = Test_ps2.Pc.create chip in
  Test_ps2.Pc.wait pc 3000;
  printf "the PC got: %s\n" (Test_ps2.Pc.got pc);
  let taken = Test_ps2.Pc.send pc 0xff in
  Test_ps2.Pc.wait pc 3000;
  printf
    "the PC sends ff: %s; the keyboard answers %s\n"
    (if taken then "taken" else "NOT TAKEN")
    (Test_ps2.Pc.got pc);
  let cycles = Spec.Model.cycle t.model in
  printf "the host gets %s\n" (Test_ps2.to_host chip);
  printf "%d cycles: the hardware and the model agree\n" cycles;
  [%expect {|
    the PC got: 1c f0
    the PC sends ff: taken; the keyboard answers fa aa
    the host gets ff
    351459 cycles: the hardware and the model agree
    |}]
;;
