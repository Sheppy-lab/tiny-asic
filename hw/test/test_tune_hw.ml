(* The tune on the hardware, next to the model. *)

open! Core
open Spec_test

let%expect_test "the first two notes: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  let beat = 625 in
  let notes = Test_tune.listen chip ~beat ~cycles:(810 * beat) in
  List.iter notes ~f:(fun (hz, ticks) ->
    printf "%6.1f Hz  %-18s for %3.0f ticks\n" hz (Test_tune.name hz) ticks);
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
     659.2 Hz  E5, 0.0 cents off  for 380 ticks
     659.2 Hz  E5, 0.0 cents off  for 380 ticks
    506288 cycles: the hardware and the model agree
    |}]
;;
