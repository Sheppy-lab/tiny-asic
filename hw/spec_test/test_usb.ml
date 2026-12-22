(* Low-speed USB. First the test's own picture of the wire, checked against known
   answers, since everything after depends on it. *)

open! Core
open Spec
open Usb

let line_string states = String.of_char_list (List.map states ~f:Line.to_char)
let bit_string bits = String.of_char_list (List.map bits ~f:(fun bit -> if bit then '1' else '0'))

let%expect_test "the test's CRCs give the answers in the USB documents" =
  (* From the USB-IF paper "Cyclic Redundancy Checks in USB": the bits of the token
     fields in the order sent, and the five CRC bits that follow them. *)
  let token ~address ~endpoint =
    let fields = bits_of_int address ~count:7 @ bits_of_int endpoint ~count:4 in
    printf "%s %s\n" (bit_string fields) (bit_string (crc5 fields))
  in
  token ~address:0x15 ~endpoint:0xE;
  token ~address:0x3A ~endpoint:0xA;
  token ~address:0x70 ~endpoint:0x4;
  (* And they agree with the chip's CRC object, which test_crc.ml checks against the
     published check values of CRC-16/USB and CRC-5/USB. *)
  let object_crc ~poly ~width bits =
    let init = (1 lsl width) - 1 in
    let crc = List.fold bits ~init:{ Model.Crc.reset with poly; value = init } ~f:Model.Crc.feed in
    bits_of_int (crc.value lxor init) ~count:width
  in
  let random = Random.State.make [| 7 |] in
  let agree =
    List.for_all (List.range 0 200) ~f:(fun length ->
      let bits = List.init length ~f:(fun _ -> Random.State.bool random) in
      List.equal Bool.equal (crc16 bits) (object_crc ~poly:0xA001 ~width:16 bits)
      && List.equal Bool.equal (crc5 bits) (object_crc ~poly:0x14 ~width:5 bits))
  in
  print_s [%message "" (agree : bool)];
  [%expect {|
    10101000111 10111
    01011100101 11100
    00001110010 01110
    (agree true)
    |}]
;;

let%expect_test "packets on the wire" =
  let show packet =
    let states = line_states packet in
    (* What a device may send must read back as what it was. *)
    let reads_back =
      match packet with
      | Token _ -> true
      | Data _ | Handshake _ ->
        [%equal: Packet.t Or_error.t]
          (packet_of_line_states (List.take states (List.length states - 3)))
          (Ok packet)
    in
    printf "%s%s\n" (line_string states) (if reads_back then "" else "  DOES NOT READ BACK")
  in
  show (Handshake Ack);
  show (Handshake Nak);
  show (Token { pid = Setup; address = 0; endpoint = 0 });
  show (Token { pid = In; address = 0x2B; endpoint = 1 });
  (* Six ones in a row get a zero after them: 0xFF 0xFF needs two. *)
  show (Data { pid = Data1; bytes = [ 0xFF; 0xFF ] });
  show (Data { pid = Data0; bytes = [ 0x80; 0x06; 0x00; 0x01; 0x00; 0x00; 0x40; 0x00 ] });
  show (Data { pid = Data1; bytes = [] });
  [%expect {|
    KJKJKJKKJJKJJKKK00J
    KJKJKJKKJJKKKJJK00J
    KJKJKJKKKJJJKKJKJKJKJKJKJKJKKJKJ00J
    KJKJKJKKKJKKJJJKKKJJKKJJKJKKKJKJ00J
    KJKJKJKKKKJJKJJKKKKKKKJJJJJJJKKKKKKKJJJJJJJKKKKKKKJJJ00J
    KJKJKJKKKKJKJKKKJKJKJKJJKKKJKJKJKJKJKJKJJKJKJKJKJKJKJKJKJKJKJKJKJKJKJKKJKJKJKJKJJKKKKJJJKJJKKJKK00J
    KJKJKJKKKKJJKJJKJKJKJKJKJKJKJKJK00J
    |}]
;;

(* {1 The device}

   programs/usb_device.s on the chip, a microcontroller on the host link, and a PC on
   the wires: see usb_bench.ml. *)

open Usb_bench

let get_descriptor pc ~kind ~value ~length =
  Pc.read pc ~kind ~code:6 ~value ~index:0 ~length
;;

let%expect_test "a PC finds a keyboard, sets it up and reads its keys" =
  let bench = create () in
  let pc = Pc.create bench in
  let mcu = bench.mcu in
  idle bench ~ms:1;
  reset bench ~ms:10.;
  idle bench ~ms:1;
  (* What a PC asks a device it has just found. *)
  let device = get_descriptor pc ~kind:0x80 ~value:0x100 ~length:64 in
  print_bytes "device descriptor" device;
  Pc.write pc ~kind:0 ~code:5 ~value:5 ~index:0;
  idle bench ~ms:2;
  pc.address <- 5;
  let device_again = get_descriptor pc ~kind:0x80 ~value:0x100 ~length:18 in
  print_s [%message "" ~same_at_address_5:([%equal: int list] device device_again : bool)];
  print_bytes "configuration, first 9" (get_descriptor pc ~kind:0x80 ~value:0x200 ~length:9);
  let configuration = get_descriptor pc ~kind:0x80 ~value:0x200 ~length:34 in
  print_bytes "configuration" configuration;
  Pc.write pc ~kind:0 ~code:9 ~value:1 ~index:0;
  Pc.write pc ~kind:0x21 ~code:0x0A ~value:0 ~index:0;
  let report = get_descriptor pc ~kind:0x81 ~value:0x2200 ~length:63 in
  print_bytes "report descriptor" report;
  (* What some PCs ask as well: for the boot protocol, and for the device's status. *)
  Pc.write pc ~kind:0x21 ~code:0x0B ~value:0 ~index:0;
  print_bytes "protocol" (Pc.read pc ~kind:0xA1 ~code:3 ~value:0 ~index:0 ~length:1);
  Pc.write pc ~kind:0x21 ~code:0x0B ~value:1 ~index:0;
  print_bytes "protocol, set back" (Pc.read pc ~kind:0xA1 ~code:3 ~value:0 ~index:0 ~length:1);
  print_bytes "idle rate" (Pc.read pc ~kind:0xA1 ~code:2 ~value:0 ~index:0 ~length:1);
  print_bytes "status" (Pc.read pc ~kind:0x80 ~code:0 ~value:0 ~index:0 ~length:2);
  print_s
    [%message
      ""
        ~as_the_microcontroller_has_them:
          ([%equal: int list] device Descriptors.device
           && [%equal: int list] configuration Descriptors.configuration
           && [%equal: int list] report Descriptors.report
           : bool)
        ~configuration:(mcu.configuration : int)];
  (* The keyboard is asked for keys every 10 ms. Nothing is pressed at first. *)
  let poll () =
    idle bench ~ms:10;
    match Pc.keys pc with
    | None -> printf "keys: nothing new\n"
    | Some bytes -> printf "keys: %s\n" (hex bytes)
  in
  poll ();
  (* "a" goes down and up, then shift and "b" go down. *)
  Mcu.report mcu [ 0; 0; 0x04; 0; 0; 0; 0; 0 ];
  Mcu.report mcu [ 0; 0; 0; 0; 0; 0; 0; 0 ];
  Mcu.report mcu [ 0x02; 0; 0x05; 0; 0; 0; 0; 0 ];
  poll ();
  poll ();
  poll ();
  poll ();
  (* The PC turns the caps lock light on. *)
  Pc.write pc ~kind:0x21 ~code:9 ~value:0x200 ~index:0 ~data:[ 0x02 ];
  print_s [%message "" ~lights:(mcu.leds : int list)];
  print_s
    [%message "" ~not_ready:(pc.naks : int) ~sent_again:(pc.retries + pc.repeats : int)];
  print_s (summary bench);
  [%expect {|
    device descriptor:
      12 01 10 01 00 00 00 08 09 12 01 00 00 01 00 00
      00 01
    (same_at_address_5 true)
    configuration, first 9:
      09 02 22 00 01 01 00 80 32
    configuration:
      09 02 22 00 01 01 00 80 32 09 04 00 00 01 03 01
      01 00 09 21 11 01 00 01 22 3f 00 07 05 81 03 08
      00 0a
    report descriptor:
      05 01 09 06 a1 01 05 07 19 e0 29 e7 15 00 25 01
      75 01 95 08 81 02 95 01 75 08 81 01 95 05 75 01
      05 08 19 01 29 05 91 02 95 01 75 03 91 01 95 06
      75 08 15 00 25 65 05 07 19 00 29 65 81 00 c0
    protocol:
      00
    protocol, set back:
      01
    idle rate:
      00
    status:
      00 00
    ((as_the_microcontroller_has_them true) (configuration 1))
    keys: nothing new
    keys: 00 00 04 00 00 00 00 00
    keys: 00 00 00 00 00 00 00 00
    keys: 02 00 05 00 00 00 00 00
    keys: nothing new
    (lights (2))
    ((not_ready 48) (sent_again 0))
    ((answers 109) (shortest_gap_in_bit_times 3.59)
     (longest_gap_in_bit_times 3.59) (a_thread_was_late false)
     (bits_looked_at_late 0) (a_thread_stopped false)
     (microcontroller_said ("bus reset")))
    |}]
;;

(** A shorter session for the tests of timing, and for the hardware: the PC finds the
    device, gives it an address, reads a descriptor that takes eight packets, sends
    eight bytes and reads keys. Fails unless everything arrives as it was sent. *)
let session config =
  let keys =
    [ [ 0; 0; 0x04; 0; 0; 0; 0; 0 ]; [ 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF; 0xFF ] ]
  in
  let bench = create ~config () in
  let pc = Pc.create bench in
  reset bench ~ms:3.;
  idle bench ~ms:1;
  let device = get_descriptor pc ~kind:0x80 ~value:0x100 ~length:18 in
  Pc.write pc ~kind:0 ~code:5 ~value:0x55 ~index:0;
  idle bench ~ms:1;
  pc.address <- 0x55;
  let report = get_descriptor pc ~kind:0x81 ~value:0x2200 ~length:255 in
  Pc.write pc ~kind:0 ~code:9 ~value:1 ~index:0;
  (* Data to the device that needs bits stuffed in, and the same coming back. *)
  let lights = [ 0xFF; 0xFF; 0x7E; 0xFF; 0x00; 0xFF; 0xFF; 0xFF ] in
  Pc.write pc ~kind:0x21 ~code:9 ~value:0x200 ~index:0 ~data:lights;
  List.iter keys ~f:(Mcu.report bench.mcu);
  let rec next_keys tries =
    match Pc.keys pc with
    | Some bytes -> bytes
    | None when tries < 2000 -> next_keys (tries + 1)
    | None -> failwith "no keys"
  in
  let got = List.map keys ~f:(fun _ -> next_keys 0) in
  if not
       ([%equal: int list] device Descriptors.device
        && [%equal: int list] report Descriptors.report
        && [%equal: int list] bench.mcu.leds lights
        && [%equal: int list list] got keys)
  then
    raise_s
      [%message
        "something arrived wrong" (device : int list) (report : int list) (got : int list list)];
  bench, pc
;;

let try_session name config =
  match session config with
  | bench, pc ->
    let status thread = Model.thread_status (Model.thread bench.model thread) in
    let late_bits =
      Hashtbl.find bench.notes "deadline: passed before the thread was ready"
      |> Option.value ~default:0
    in
    printf
      "%-52s answers after %.2f bit times; %2d bits read late; %s\n"
      name
      bench.longest_gap
      late_bits
      (if List.exists [ 0; 1; 2 ] ~f:(fun thread -> (status thread).overrun)
       then "A THREAD WAS LATE"
       else if not (Float.equal bench.shortest_gap bench.longest_gap)
       then "THE ANSWERS DO NOT COME AT THE SAME TIME"
       else if pc.retries + pc.repeats > 0
       then sprintf "%d packets sent again" (pc.retries + pc.repeats)
       else "nothing sent twice")
  | exception exn -> printf "%-52s FAILED: %s\n" name (String.prefix (Exn.to_string exn) 200)
;;

let%expect_test "the timing a device has to accept, and to keep" =
  let d = Config.default in
  let fast = 32. /. 1.0175
  and slow = 32. *. 1.0175 in
  try_session "as designed: 48 MHz, 32 cycles to a bit" d;
  (* The PC's clock may be off by 0.25 %, the device's by 1.5 %: together 1.75 %. *)
  try_session "the PC 1.75 % slower than the chip" { d with host_bit = slow };
  try_session "the PC 1.75 % faster than the chip" { d with host_bit = fast };
  (* From one edge to the next may be 152 ns more or less than it should: 7.3 cycles,
     which is each edge up to 3.65 cycles early or late. *)
  try_session "edges up to 3.65 cycles early or late" { d with host_jitter = 3.65 };
  try_session "that, and the PC 1.75 % slower" { d with host_bit = slow; host_jitter = 3.65 };
  try_session "that, and the PC 1.75 % faster" { d with host_bit = fast; host_jitter = 3.65 };
  (* Twice what a device has to accept. A bit read late is still read right, because
     "rebase" keeps a late look inside its own bit. *)
  try_session "edges up to 7.3 cycles early or late" { d with host_jitter = 7.3 };
  try_session "that, and the PC 1.75 % slower" { d with host_bit = slow; host_jitter = 7.3 };
  try_session "that, and the PC 1.75 % faster" { d with host_bit = fast; host_jitter = 7.3 };
  (* The PC answers between 2 and 7.5 bit times after a packet. *)
  try_session "the PC as quick as it may be" { d with turnaround = 2. };
  try_session "the PC as slow as it may be" { d with turnaround = 7.5 };
  (* A microcontroller that never leaves the chip alone, and one that is slow. *)
  try_session "the microcontroller busy: an access every 24 cycles" { d with spi_cycles = 24 };
  try_session "the microcontroller slow: 5000 cycles an access" { d with spi_cycles = 5000 };
  (* The chip at 50 MHz, as Tiny Tapeout's board gives it: 33 cycles to a bit is 1 %
     fast, which a device may be. *)
  let d = { d with bit_cycles = 33; host_bit = 100. /. 3. } in
  try_session "a 50 MHz clock, 33 cycles to a bit" d;
  try_session "50 MHz, edges up to 3.8 cycles early or late" { d with host_jitter = 3.8 };
  try_session
    "50 MHz, the PC 0.25 % slower still, edges 3.8"
    { d with host_bit = d.host_bit *. 1.0025; host_jitter = 3.8 };
  [%expect {|
    as designed: 48 MHz, 32 cycles to a bit              answers after 3.59 bit times;  0 bits read late; nothing sent twice
    the PC 1.75 % slower than the chip                   answers after 3.53 bit times;  0 bits read late; nothing sent twice
    the PC 1.75 % faster than the chip                   answers after 3.66 bit times;  0 bits read late; nothing sent twice
    edges up to 3.65 cycles early or late                answers after 3.59 bit times;  0 bits read late; nothing sent twice
    that, and the PC 1.75 % slower                       answers after 3.53 bit times;  0 bits read late; nothing sent twice
    that, and the PC 1.75 % faster                       answers after 3.66 bit times;  0 bits read late; nothing sent twice
    edges up to 7.3 cycles early or late                 answers after 3.59 bit times; 11 bits read late; nothing sent twice
    that, and the PC 1.75 % slower                       answers after 3.53 bit times; 10 bits read late; nothing sent twice
    that, and the PC 1.75 % faster                       answers after 3.66 bit times; 20 bits read late; 1 packets sent again
    the PC as quick as it may be                         answers after 3.59 bit times;  0 bits read late; nothing sent twice
    the PC as slow as it may be                          answers after 3.59 bit times;  0 bits read late; nothing sent twice
    the microcontroller busy: an access every 24 cycles  answers after 3.59 bit times;  0 bits read late; nothing sent twice
    the microcontroller slow: 5000 cycles an access      answers after 3.59 bit times;  0 bits read late; nothing sent twice
    a 50 MHz clock, 33 cycles to a bit                   answers after 3.57 bit times;  0 bits read late; nothing sent twice
    50 MHz, edges up to 3.8 cycles early or late         answers after 3.57 bit times;  0 bits read late; nothing sent twice
    50 MHz, the PC 0.25 % slower still, edges 3.8        answers after 3.56 bit times;  0 bits read late; nothing sent twice
    |}]
;;

let%expect_test "what goes wrong on a real bus" =
  let bench = create () in
  let pc = Pc.create bench in
  let mcu = bench.mcu in
  let say name (reply : Reply.t) =
    let pid_name pid = String.uppercase (Sexp.to_string [%sexp (pid : Pid.t)]) in
    printf
      "%-50s %s\n"
      name
      (match reply with
       | Silence -> "no answer"
       | Garbled what -> "GARBLED: " ^ what
       | Packet (Handshake pid) -> pid_name pid
       | Packet (Data { pid; bytes }) -> sprintf "%s %s" (pid_name pid) (hex bytes)
       | Packet (Token _) -> "A TOKEN")
  in
  let in_ ?acknowledge endpoint = Pc.persist pc (fun () -> Pc.in_ pc ~endpoint ?acknowledge) in
  let raw bits =
    drive bench (line_states_of_bits (sync @ bits));
    answer bench
  in
  reset bench ~ms:3.;
  idle bench ~ms:1;
  let get_device = Pc.request ~kind:0x80 ~code:6 ~value:0x100 ~index:0 ~length:18 in
  (* One bit of the data wrong on the wire: the CRC does not fit. *)
  let one_bit_wrong states =
    List.mapi states ~f:(fun i (state : Line.t) : Line.t ->
      match state with
      | J when i = 30 -> K
      | K when i = 30 -> J
      | state -> state)
  in
  say "SETUP, one bit of its data damaged" (Pc.setup pc get_device ~damage:one_bit_wrong);
  say "the same again, undamaged" (Pc.setup pc get_device);
  say "IN, and the PC's ACK is lost" (in_ 0 ~acknowledge:false);
  say "IN again: the same packet" (in_ 0);
  say "IN: the next" (in_ 0);
  (* The PC gives up on that request and starts another. *)
  say
    "a new SETUP in the middle"
    (Pc.setup pc (Pc.request ~kind:0x80 ~code:8 ~value:0 ~index:0 ~length:1));
  say "IN: the answer to the new one" (in_ 0);
  say
    "the empty packet that ends it"
    (Pc.persist pc (fun () -> Pc.out pc ~endpoint:0 Data1 []));
  (* Packets that are not for this device, or not packets. *)
  pc.address <- 9;
  say "IN to another address" (Pc.in_ pc ~endpoint:0);
  say "SETUP to another address" (Pc.setup pc get_device);
  pc.address <- 0;
  say "IN to an endpoint the device does not have" (Pc.in_ pc ~endpoint:2);
  say "OUT to the endpoint that only sends" (Pc.out pc ~endpoint:1 Data0 [ 1; 2; 3 ]);
  say
    "data with no token before it"
    (send bench (Data { pid = Data0; bytes = [ 1; 2; 3 ] });
     answer bench);
  say
    "an ACK out of nowhere"
    (send bench (Handshake Ack);
     answer bench);
  say "OUT with 40 bytes, more than fit" (Pc.out pc ~endpoint:0 Data1 (List.init 40 ~f:Fn.id));
  say
    "OUT, its data with seven 1s in a row"
    (Pc.token pc Out ~endpoint:0;
     raw (Packet.pid_bits Data0 @ List.init 16 ~f:(fun i -> i < 2 || i > 8)));
  say
    "OUT, its data cut off in the middle of a byte"
    (Pc.token pc Out ~endpoint:0;
     raw (Packet.pid_bits Data1 @ bits_of_int 0x155 ~count:11));
  say
    "a packet that never ends, then its end"
    (drive
       bench
       (List.init 300 ~f:(fun i : Line.t -> if i % 2 = 0 then K else J) @ [ Se0; Se0; J ]);
     answer bench);
  (* After all that the device is as it was. *)
  printf
    "%-50s %s\n"
    "the device descriptor, read whole"
    (hex (get_descriptor pc ~kind:0x80 ~value:0x100 ~length:18));
  (* A request the microcontroller does not know. *)
  say
    "SETUP for a string, of which this device has none"
    (Pc.setup pc (Pc.request ~kind:0x80 ~code:6 ~value:0x300 ~index:0 ~length:4));
  say "IN" (in_ 0);
  say "IN again" (Pc.in_ pc ~endpoint:0);
  (* An address, then a reset: the device answers at address 0 again. *)
  Pc.write pc ~kind:0 ~code:5 ~value:0x7F ~index:0;
  idle bench ~ms:1;
  pc.address <- 0x7F;
  say "IN at the new address, nothing to send" (Pc.in_ pc ~endpoint:1);
  reset bench ~ms:3.;
  idle bench ~ms:1;
  say "after a reset: IN at that address" (Pc.in_ pc ~endpoint:1);
  pc.address <- 0;
  say "and at address 0" (Pc.in_ pc ~endpoint:1);
  (* The PC goes to sleep: no traffic at all. *)
  run_until bench (now bench + bits bench 6000.);
  Mcu.report mcu [ 0; 0; 0x2C; 0; 0; 0; 0; 0 ];
  idle bench ~ms:1;
  say "after 4 ms of silence: IN" (in_ 1);
  print_s (summary bench);
  [%expect {|
    SETUP, one bit of its data damaged                 no answer
    the same again, undamaged                          ACK
    IN, and the PC's ACK is lost                       DATA1 12 01 10 01 00 00 00 08
    IN again: the same packet                          DATA1 12 01 10 01 00 00 00 08
    IN: the next                                       DATA0 09 12 01 00 00 01 00 00
    a new SETUP in the middle                          ACK
    IN: the answer to the new one                      DATA1 00
    the empty packet that ends it                      ACK
    IN to another address                              no answer
    SETUP to another address                           no answer
    IN to an endpoint the device does not have         no answer
    OUT to the endpoint that only sends                no answer
    data with no token before it                       no answer
    an ACK out of nowhere                              no answer
    OUT with 40 bytes, more than fit                   no answer
    OUT, its data with seven 1s in a row               no answer
    OUT, its data cut off in the middle of a byte      no answer
    a packet that never ends, then its end             no answer
    the device descriptor, read whole                  12 01 10 01 00 00 00 08 09 12 01 00 00 01 00 00 00 01
    SETUP for a string, of which this device has none  ACK
    IN                                                 STALL
    IN again                                           STALL
    IN at the new address, nothing to send             NAK
    after a reset: IN at that address                  no answer
    and at address 0                                   NAK
    after 4 ms of silence: IN                          DATA0 00 00 2c 00 00 00 00 00
    ((answers 31) (shortest_gap_in_bit_times 3.59)
     (longest_gap_in_bit_times 3.59) (a_thread_was_late false)
     (bits_looked_at_late 0) (a_thread_stopped false)
     (microcontroller_said
      ("bus reset" "a request it does not know: STALL" "bus reset")))
    |}]
;;
