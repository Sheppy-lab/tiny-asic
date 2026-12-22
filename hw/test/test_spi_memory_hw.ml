(* The SPI memory program on the hardware: one thread starting and stopping another.

   The session of spec_test/test_spi_memory.ml, with the hardware and the reference
   model side by side on the same inputs and every register compared after every
   cycle. *)
open! Core
open Spec_test

let%expect_test "an SPI master writes and reads the chip: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip : Test_spi_memory.Chip.t =
    { model = t.model
    ; step = (fun ~pins -> ignore (Lockstep.step t ~pins ~host:None : int))
    ; load = Lockstep.load t
    ; configure_clock = (fun ~clock ~period ctrl -> Lockstep.configure_clock t ~clock ~period ctrl)
    ; set_slot_table = Lockstep.set_slot_table t
    ; start_thread = (fun ~thread ~pc -> Lockstep.start_thread t ~thread ~pc)
    }
  in
  let b = Test_spi_memory.Bench.create ~chip ~fast:true ~lead:20 ~half:25 () in
  printf "%S\n" (Test_spi_memory.session b);
  Test_spi_memory.Bench.summary b;
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    "prTtocol"
    ((threads_that_were_late ()) (miso_driven_while_deselected 0)
     (miso_not_driven_when_read 0))
    13369 cycles: the hardware and the model agree
    |}]
;;
