(* The CRC objects, on the reference model. *)

open! Core
open Spec
open Harness

let reverse ~bits v =
  List.fold (List.range 0 bits) ~init:0 ~f:(fun acc i ->
    if pin_bit v i then acc lor (1 lsl (bits - 1 - i)) else acc)
;;

(** The bits of a string of bytes, in the order a protocol sends them. *)
let bits_of ~msb_first bytes =
  List.concat_map bytes ~f:(fun byte ->
    List.init 8 ~f:(fun i -> pin_bit byte (if msb_first then 7 - i else i)))
;;

let feed_all ~poly ~init bits =
  List.fold bits ~init:{ Model.Crc.reset with poly; value = init } ~f:Model.Crc.feed
;;

(* The check value of a CRC is its value over the nine characters "123456789". These
   are the values published for each (in the catalogue of the CRC RevEng project), so
   this test checks the object's definition against the outside world. A CRC that takes
   each byte most significant bit first has its polynomial, start value and result held
   in the register in reverse bit order. *)
let%expect_test "standard CRCs: polynomial register, and the published check value" =
  let message = String.to_list "123456789" |> List.map ~f:Char.to_int in
  let check name ~bits ~poly ~init ~xor_out ~msb_first ~expect =
    (* [poly], [init] and [xor_out] as the catalogue gives them. *)
    let in_register v = if msb_first then reverse ~bits v else v in
    let poly_register = reverse ~bits poly in
    let crc =
      feed_all ~poly:poly_register ~init:(in_register init) (bits_of ~msb_first message)
    in
    let value = in_register crc.value lxor xor_out in
    printf
      "%-14s poly register %04x  check %04x %s\n"
      name
      poly_register
      value
      (if value = expect then "as published" else sprintf "PUBLISHED AS %04x" expect)
  in
  check "CRC-16/MODBUS" ~bits:16 ~poly:0x8005 ~init:0xFFFF ~xor_out:0 ~msb_first:false ~expect:0x4B37;
  check "CRC-16/USB" ~bits:16 ~poly:0x8005 ~init:0xFFFF ~xor_out:0xFFFF ~msb_first:false ~expect:0xB4C8;
  check "CRC-16/KERMIT" ~bits:16 ~poly:0x1021 ~init:0 ~xor_out:0 ~msb_first:false ~expect:0x2189;
  check "CRC-16/XMODEM" ~bits:16 ~poly:0x1021 ~init:0 ~xor_out:0 ~msb_first:true ~expect:0x31C3;
  check "CRC-15/CAN" ~bits:15 ~poly:0x4599 ~init:0 ~xor_out:0 ~msb_first:true ~expect:0x059E;
  check "CRC-8/1-Wire" ~bits:8 ~poly:0x31 ~init:0 ~xor_out:0 ~msb_first:false ~expect:0xA1;
  check "CRC-8/SMBus" ~bits:8 ~poly:0x07 ~init:0 ~xor_out:0 ~msb_first:true ~expect:0xF4;
  check "CRC-7/SD card" ~bits:7 ~poly:0x09 ~init:0 ~xor_out:0 ~msb_first:true ~expect:0x75;
  check "CRC-5/USB" ~bits:5 ~poly:0x05 ~init:0x1F ~xor_out:0x1F ~msb_first:false ~expect:0x19;
  [%expect {|
    CRC-16/MODBUS  poly register a001  check 4b37 as published
    CRC-16/USB     poly register a001  check b4c8 as published
    CRC-16/KERMIT  poly register 8408  check 2189 as published
    CRC-16/XMODEM  poly register 8408  check 31c3 as published
    CRC-15/CAN     poly register 4cd1  check 059e as published
    CRC-8/1-Wire   poly register 008c  check 00a1 as published
    CRC-8/SMBus    poly register 00e0  check 00f4 as published
    CRC-7/SD card  poly register 0048  check 0075 as published
    CRC-5/USB      poly register 0014  check 0019 as published
    |}]
;;

let%expect_test "parity, and a pseudo-random sequence" =
  (* Polynomial 1: bit 0 is the parity of the bits fed. *)
  let parity bits = (feed_all ~poly:1 ~init:0 bits).value in
  print_s
    [%message
      "parity"
        ~of_0x55:(parity (bits_of ~msb_first:false [ 0x55 ]) : int)
        ~of_0x57:(parity (bits_of ~msb_first:false [ 0x57 ]) : int)];
  (* Fed nothing but zeros, with polynomial 0xB400, the register goes through every
     value but zero before it repeats. *)
  let start = { Model.Crc.reset with poly = 0xB400; value = 1 } in
  let rec period crc n =
    let crc = Model.Crc.feed crc false in
    if crc.value = start.value then n else period crc (n + 1)
  in
  print_s [%message "" ~period:(period start 1 : int)];
  [%expect {|
    (parity (of_0x55 0) (of_0x57 1))
    (period 65535)
    |}]
;;

let bit_cycles = 434
let tx_pin = 12 (* uo4 *)
let modbus = [ 0x01; 0x03; 0x00; 0x00; 0x00; 0x0A ] (* read 10 registers of device 1 *)

let%expect_test "a UART transmitter that adds the Modbus CRC to a frame" =
  let model = Model.create () in
  load model (program "uart_tx_crc.s");
  Model.configure_clock model ~clock:0 ~period:bit_cycles Cfg.Clock_ctrl.default;
  Model.configure_crc model ~crc:0 ~poly:0xA001 { follow_in = false; follow_out = true; thread = 0 };
  Model.start_thread model ~thread:0 ~pc:0;
  let to_send = Queue.of_list ((List.length modbus :: modbus) @ [ 1; 0xFF ]) in
  let cycle = ref 0 in
  let trace =
    run model ~cycles:(140 * bit_cycles) ~pins:(fun () ->
      incr cycle;
      (* The host goes away for a while. The words already in the FIFO last for five
         bytes; then the transmitter waits in the middle of the frame, and resumes off
         the beat of the bit clock. *)
      let host_is_busy = !cycle > 5 * bit_cycles && !cycle < (65 * bit_cycles) + 100 in
      (match Queue.peek to_send with
       | Some word when not host_is_busy ->
         if Model.host_push model ~thread:0 word then ignore (Queue.dequeue_exn to_send : int)
       | Some _ | None -> ());
      0)
  in
  let sent = decode_uart (levels trace ~pin:tx_pin) ~bit_cycles in
  (* Two frames: the textbook Modbus request, whose CRC is C5 CD on the wire, and a
     frame of the single byte FF. *)
  print_s [%message "" ~sent:(hex sent : string) ~overruns:(overruns model : int list)];
  [%expect {| ((sent "01 03 00 00 00 0a c5 cd ff ff 00") (overruns ())) |}]
;;

let%expect_test "a UART receiver whose CRC object checks the frame as it arrives" =
  let rx_pin = 11 in
  let receive frame =
    let model = Model.create () in
    load model (program "uart_rx.s");
    Model.configure_clock
      model
      ~clock:1
      ~period:1
      { Cfg.Clock_ctrl.default with source = Edges; polarity = Falling; pin = rx_pin };
    Model.configure_clock model ~clock:2 ~period:(bit_cycles / 2) Cfg.Clock_ctrl.default;
    Model.configure_crc
      model
      ~crc:1
      ~poly:0xA001
      ~value:0xFFFF
      { follow_in = true; follow_out = false; thread = 3 };
    Model.start_thread model ~thread:3 ~pc:0;
    let wave = uart_wave frame ~bit_cycles in
    let cycle = ref 0 in
    let received = Queue.create () in
    let (_ : int array) =
      run model ~cycles:(Array.length wave + bit_cycles) ~pins:(fun () ->
        Option.iter (Model.host_pop model ~thread:3) ~f:(Queue.enqueue received);
        let level = if !cycle < Array.length wave then wave.(!cycle) else true in
        incr cycle;
        Bool.to_int level lsl rx_pin)
    in
    (* A frame followed by its own CRC leaves zero. *)
    printf "%s: CRC object left at %04x\n" (hex (Queue.to_list received)) (Model.crc_value model ~crc:1)
  in
  receive (modbus @ [ 0xC5; 0xCD ]);
  receive ([ 0x01; 0x03; 0x00; 0x01; 0x00; 0x0A ] @ [ 0xC5; 0xCD ]);
  [%expect {|
    01 03 00 00 00 0a c5 cd: CRC object left at 0000
    01 03 00 01 00 0a c5 cd: CRC object left at c03d
    |}]
;;

let%expect_test "bits fed by a program, one at a time" =
  (* The CRC-5 of a USB token: 11 bits, least significant first. *)
  let program =
    Asm.assemble_exn
      {|
.def CRC crc0
        li    x, 0x1f
        cfgw  CRC.value, x
        li    x, 0x14
        cfgw  CRC.poly, x
        pull  osr
        li    y, 11
bit:    cfgw  CRC.feed, osr       ; bit 0 of osr
        shr   osr, 1
        djnz  y, bit
        cfgr  x, CRC.value
        xor   x, 0x1f
        push  x
        halt
|}
  in
  let crc5 token =
    let model = Model.create () in
    load model program;
    Model.start_thread model ~thread:0 ~pc:0;
    assert (Model.host_push model ~thread:0 token);
    let (_ : int array) = run model ~cycles:1000 ~pins:(fun () -> 0) in
    Option.value_exn (Model.host_pop model ~thread:0)
  in
  (* Address 0x15, endpoint 0xE: the USB documents give this token's CRC-5 as the bits
     10111 in the order they are sent. Bit 0 of the register is sent first, so that is
     0x1D. Address 0x3A, endpoint 0xA: 11100 as sent, which is 0x07. *)
  printf "%02x %02x\n" (crc5 (0x15 lor (0xE lsl 7))) (crc5 (0x3A lor (0xA lsl 7)));
  [%expect {| 1d 07 |}]
;;

let%expect_test "the host's write wins over a thread's bit in the same cycle" =
  let program = Asm.assemble_exn "loop: in ui0, 1\n jmp loop" in
  let value_after ~host_write =
    let model = Model.create () in
    load model program;
    Model.set_slot_table model (Array.create ~len:Params.num_slots 0);
    Model.configure_crc
      model
      ~crc:0
      ~poly:0xA001
      ~value:0x1236
      { follow_in = true; follow_out = false; thread = 0 };
    Model.start_thread model ~thread:0 ~pc:0;
    (* The thread's [in] runs in cycles 1 and 5, and reads a 0 both times. *)
    let values = Queue.create () in
    for cycle = 0 to 6 do
      let host : Host.Op.t option = if cycle = 5 then host_write else None in
      ignore (Model.step_host model ~pins:0 ~host : int);
      Queue.enqueue values (sprintf "%04x" (Model.crc_value model ~crc:0))
    done;
    String.concat ~sep:" " (Queue.to_list values)
  in
  let at reg = Cfg.Crc_reg.addr ~crc:0 reg in
  printf "no write   %s\n" (value_after ~host_write:None);
  printf "value      %s\n" (value_after ~host_write:(Some (Write { addr = at Value; data = 0xBEEF })));
  printf "feed a 1   %s\n" (value_after ~host_write:(Some (Write { addr = at Feed; data = 1 })));
  printf "poly       %s\n" (value_after ~host_write:(Some (Write { addr = at Poly; data = 0 })));
  [%expect {|
    no write   1236 091b 091b 091b 091b a48c a48c
    value      1236 091b 091b 091b 091b beef beef
    feed a 1   1236 091b 091b 091b 091b 048d 048d
    poly       1236 091b 091b 091b 091b a48c a48c
    |}]
;;
