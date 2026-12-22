(* The SPI and I2C memory programs on the hardware: one thread starting and stopping
   another.

   The sessions of spec_test/test_spi_memory.ml and test_i2c_memory.ml, with the
   hardware and the reference model side by side on the same inputs and every register
   compared after every cycle. *)
open! Core
open Spec_test

let chip (t : Lockstep.t) : Test_spi_memory.Chip.t =
  { model = t.model
  ; step = (fun ~pins -> ignore (Lockstep.step t ~pins ~host:None : int))
  ; load = Lockstep.load t
  ; configure_clock = (fun ~clock ~period ctrl -> Lockstep.configure_clock t ~clock ~period ctrl)
  ; cfg_write = (fun ~addr data -> Lockstep.write t ~addr data)
  ; host_write = (fun ~addr data -> Lockstep.write t ~addr data)
  ; set_slot_table = Lockstep.set_slot_table t
  ; start_thread = (fun ~thread ~pc -> Lockstep.start_thread t ~thread ~pc)
  ; pop = (fun ~thread -> Lockstep.pop t ~thread)
  }
;;

let%expect_test "an I2C master writes and reads the chip: the hardware does what the model does" =
  let t = Lockstep.create () in
  let b = Test_i2c_memory.Bench.create ~chip:(chip t) ~quarter:31 () in
  printf "%S\n" (Test_i2c_memory.session b);
  Test_i2c_memory.Bench.summary b;
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    "I2C"
    ((threads_that_were_late ())
     (times_the_chip_changed_sda_while_scl_was_high 0))
    17248 cycles: the hardware and the model agree
    |}]
;;

let%expect_test "an SPI master writes and reads the chip: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = chip t in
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

let%expect_test "a PC's serial port, the bridge and the SPI memory: five threads, three protocols" =
  let t = Lockstep.create () in
  Test_bridge.memory_session
    (chip t)
    [ [ 0x06 ]; [ 0x02; 0x7f; Char.to_int 'h'; Char.to_int 'w' ]; [ 0x03; 0x7f; 0; 0 ] ];
  printf "%d cycles: the hardware and the model agree\n" (Spec.Model.cycle t.model);
  [%expect {|
    program memory in use: 228 of 256 words
    the PC got: ff ff ff ff ff ff ff 68 77
                .......hw
    (threads_that_were_late ())
    91628 cycles: the hardware and the model agree
    |}]
;;
