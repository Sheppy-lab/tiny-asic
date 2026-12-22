(* The USB device on the hardware.

   The session of spec_test/test_usb.ml (a PC finds the device, gives it an address,
   reads descriptors, sets a report and reads keys) is run on the reference model, which
   records the chip's inputs in every cycle: the two lines, and what the microcontroller
   does on the host link. Here the hardware gets the same inputs, cycle for cycle, next
   to a second copy of the model, and every register is compared after every cycle. *)
open! Core
open Spec_test

let replay name config =
  let bench, _pc = Test_usb.session config in
  let t = Lockstep.create () in
  Queue.iter bench.recording ~f:(fun (pins, host) ->
    ignore (Lockstep.step t ~pins ~host : int));
  printf
    "%s:\n  %d cycles, %d answers from the device: the hardware and the model agree\n"
    name
    (Queue.length bench.recording)
    bench.answers
;;

let%expect_test "a PC finds the keyboard: the hardware does what the model does" =
  replay "as designed" Usb_bench.Config.default;
  replay
    "the PC 1.75 % slower than the chip, its edges early and late, a busy microcontroller"
    { Usb_bench.Config.default with
      host_bit = 32. *. 1.0175
    ; host_jitter = 3.65
    ; spi_cycles = 24
    ; seed = 7
    };
  [%expect {|
    as designed:
      401994 cycles, 51 answers from the device: the hardware and the model agree
    the PC 1.75 % slower than the chip, its edges early and late, a busy microcontroller:
      375580 cycles, 34 answers from the device: the hardware and the model agree
    |}]
;;
