(* The 1-Wire sensor and the 1-Wire master, on one chip, on the hardware next to the
   model. *)

open! Core
open Spec_test

let%expect_test "the chip's master reads the chip's sensor: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  let reset = Test_onewire.reset
  and write = Test_onewire.write
  and read = Test_onewire.read in
  let answers =
    Test_onewire_sensor.own_master
      chip
      ([ reset; write 0xCC; write 0xBE ] @ List.init 9 ~f:(fun _ -> read))
  in
  (match answers with
   | presence :: _ :: _ :: bytes ->
     printf "reset: %s\n" (if presence = 0 then "a sensor answered" else "NO SENSOR");
     printf
       "scratchpad: %s: %s\n"
       (Test_onewire_sensor.with_crc bytes)
       (Test_onewire_sensor.temperature bytes)
   | _ -> print_endline "NO ANSWERS");
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    reset: a sensor answered
    scratchpad: 91 01 4b 46 7f ff 0f 10 25, CRC right: 25.0625 degrees
    335907 cycles: the hardware and the model agree
    |}]
;;
