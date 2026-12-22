(* The logic analyser on the hardware, next to the model. *)

open! Core
open Spec_test

let%expect_test "a capture: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  let rate = 12 in
  let trigger_at = (300 * rate) + 7 in
  let c = Test_logic_analyser.capture chip ~step:23 ~rate ~trigger_at ~after:100 in
  (match Test_logic_analyser.samples_after ~step:23 ~rate ~trigger_at c.samples with
   | Some n when c.ready ->
     printf "all 256 samples are the pins as they were: %d before the trigger, %d after\n" (256 - n) n
   | _ -> print_endline "THE SAMPLES ARE NOT WHAT THE PINS WERE");
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    all 256 samples are the pins as they were: 155 before the trigger, 101 after
    4883 cycles: the hardware and the model agree
    |}]
;;
