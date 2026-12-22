(* The infrared remote and receiver on the hardware, next to the model. *)

open! Core
open Spec_test

let%expect_test "a frame from the chip's remote to the chip's receiver: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  Test_ir.both chip [ 0x59, 0x16 ];
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    sent address 59, command 16: received a659 e916
    450014 cycles: the hardware and the model agree
    |}]
;;
