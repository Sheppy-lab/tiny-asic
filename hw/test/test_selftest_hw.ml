(* The self-test program on the hardware: the hardware and the reference model side by
   side, every register compared after every cycle. *)
open! Core
open Spec_test

let%expect_test "the hardware passes its own test, and agrees with the model on every cycle" =
  let t = Lockstep.create () in
  Test_selftest.run_selftest (Test_memory_chips_hw.chip t);
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    passed, after 3506 cycles
     _
    |_|
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    3636 cycles: the hardware and the model agree
    |}]
;;

let%expect_test "and fails it the way the model does when a pin is stuck" =
  let t = Lockstep.create () in
  Test_selftest.run_selftest
    (Test_memory_chips_hw.chip t)
    ~pads:(fun ~driven -> driven land lnot 0x80);
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    check 3 failed: got 5a25, wanted 5aa5, after 1378 cycles
     _
    |_
    |
    ((pins_still_driven 0) (threads_that_were_late ()))
    1510 cycles: the hardware and the model agree
    |}]
;;
