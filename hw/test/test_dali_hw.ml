(* The DALI lamp on the hardware, next to the model. *)

open! Core
open Spec_test

let%expect_test "a level, a question and its answer: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  let bit = 400 in
  let program = Test_dali.start chip ~bit ~address:5 in
  let bus = Test_dali.Bus.create chip in
  Test_dali.Bus.idle bus 1000;
  let frame = Test_dali.frame bus program ~bit ~sender:1.07 in
  frame ~address:0x0a ~data:100 "lamp 5: level 100";
  frame ~address:0x0b ~data:0xa0 "lamp 5: your level?";
  frame ~address:0xff ~data:0x00 "every lamp: off";
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    0a 64  lamp 5: level 100                  no answer
           level 100, the lamp is on  39.2% of the time
    0b a0  lamp 5: your level?                answers 64, 6.4 ms after the frame's last rising edge
           level 100, the lamp is on  39.2% of the time
    ff 00  every lamp: off                    no answer
           level   0, the lamp is on   0.0% of the time
    631420 cycles: the hardware and the model agree
    |}]
;;
