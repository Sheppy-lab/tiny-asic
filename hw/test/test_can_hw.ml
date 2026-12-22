(* The CAN listener on the hardware: the hardware and the reference model side by side
   on the same bus, every register compared after every cycle. *)
open! Core
open Spec_test

let%expect_test "frames at a million bits a second: the hardware does what the model does" =
  let t = Lockstep.create () in
  let chip = Test_memory_chips_hw.chip t in
  let program = Test_can.start chip ~bit:50 in
  let ok =
    Test_can.session
      chip
      program
      ~bit:50
      ~bit_cycles:50.4
      [ Test_can.Frame.data 0x123 [ 0xde; 0xad; 0xbe; 0xef ]
      ; Test_can.Frame.data 0x400 [ 0; 0; 0; 0; 0; 0; 0; 0 ]
      ; Test_can.Frame.data 0x2aa [ 0x11; 0x22 ] ~wrong_crc:true
      ; Test_can.Frame.remote 0x321 ~length:4
      ; Test_can.Frame.data 0x010 [ 0x00; 0x33 ] ~missing_stuff_bit:true
      ; Test_can.Frame.data 0x7ff [ 0xff ]
      ]
  in
  printf "ok: %b. %d cycles: the hardware and the model agree\n" ok (Spec.Model.cycle t.model);
  [%expect {|
    123 [de ad be ef]
        acknowledged, bus held low from 0.03 to 0.98 of the slot; the host has 123 [de ad be ef]
    400 [00 00 00 00 00 00 00 00]
        acknowledged, bus held low from 0.06 to 1.01 of the slot; the host has 400 [00 00 00 00 00 00 00 00]
    2aa [11 22], sent with a wrong CRC
        not acknowledged, bus left alone; counted as an error
    321 remote, length 4
        acknowledged, bus held low from 0.02 to 0.97 of the slot; the host has 321 remote, length 4
    010 [00 33], sent with a stuff bit missing
        not acknowledged, bus left alone; counted as an error
    7ff [ff]
        acknowledged, bus held low from 0.04 to 1.00 of the slot; the host has 7ff [ff]
    ok: true. 23306 cycles: the hardware and the model agree
    |}]
;;
