(* The hardware against the reference model, cycle by cycle, on the example programs. *)
open! Core
open Spec
open Spec_test

let%expect_test "UART: one thread transmits, another receives what it sent" =
  let t = Lockstep.create () in
  let tx = Harness.program "uart_tx.s" in
  let rx = Harness.program "uart_rx.s" ~origin:0x40 in
  Lockstep.load t tx;
  Lockstep.load t rx;
  let bit_cycles = 40 in
  Lockstep.configure_clock t ~clock:0 ~period:bit_cycles Cfg.Clock_ctrl.default;
  Lockstep.configure_clock
    t
    ~clock:1
    ~period:1
    { Cfg.Clock_ctrl.default with source = Edges; polarity = Falling; pin = 11 };
  Lockstep.configure_clock t ~clock:2 ~period:(bit_cycles / 2) Cfg.Clock_ctrl.default;
  (* Each thread gets every other cycle. *)
  Lockstep.set_slot_table t (Array.init Params.num_slots ~f:(fun slot -> slot % 2));
  (* The transmit pin (uo4, output 12) is wired to the receive pin (ui3, input 11). *)
  t.wiring <- Some (fun ~pin_out ~pin_oe:_ -> ((pin_out lsr 12) land 1) lsl 11);
  Lockstep.start_thread t ~thread:0 ~pc:tx.origin;
  Lockstep.start_thread t ~thread:1 ~pc:rx.origin;
  let sent = [ 0x55; 0xa3; 0x00; 0xff; 0x01; 0x80; 0x7e ] in
  let received = Queue.create () in
  (* The host sends the bytes as fast as the FIFO takes them, and keeps asking for
     received ones. *)
  List.iter sent ~f:(fun byte ->
    Lockstep.push t ~thread:0 byte;
    Option.iter (Lockstep.pop t ~thread:1) ~f:(Queue.enqueue received));
  while Queue.length received < List.length sent && Model.cycle t.model < 20_000 do
    Lockstep.run t ~cycles:7;
    Option.iter (Lockstep.pop t ~thread:1) ~f:(Queue.enqueue received)
  done;
  print_endline (Harness.hex (Queue.to_list received));
  [%expect {| 55 a3 00 ff 01 80 7e |}];
  (* The line itself carried proper frames with exact bit times. *)
  Lockstep.run t ~cycles:(2 * bit_cycles);
  let frames =
    Harness.decode_uart (Harness.levels (Queue.to_array t.trace) ~pin:12) ~bit_cycles
  in
  print_endline (Harness.hex frames);
  [%expect {| 55 a3 00 ff 01 80 7e |}];
  print_s [%sexp (Lockstep.status t ~thread:0 : Host.Thread_status.t)];
  print_s [%sexp (Lockstep.status t ~thread:1 : Host.Thread_status.t)];
  [%expect {|
    ((enabled true) (halted false) (fault false) (overrun false) (sealed false)
     (armed false) (pc 1))
    ((enabled true) (halted false) (fault false) (overrun false) (sealed true)
     (armed true) (pc 69))
    |}]
;;

(** Takes the next word a thread sends to the host, asking on every cycle until it comes. *)
let rec await t ~thread =
  if Model.cycle t.Lockstep.model > 200_000 then failwith "the thread sent nothing";
  match Lockstep.pop t ~thread with
  | Some word -> word
  | None -> await t ~thread
;;

let every_slot_to_thread_0 = Array.create ~len:Params.num_slots 0

let%expect_test "SPI master: exchanges bytes with a slave" =
  let open Test_spi in
  let t = Lockstep.create () in
  Lockstep.load t (Harness.program "spi_master.s");
  Lockstep.set_slot_table t every_slot_to_thread_0;
  Lockstep.configure_clock t ~clock:0 ~period:25 Cfg.Clock_ctrl.default;
  let slave = Slave.create replies in
  let cycle = ref 0 in
  t.wiring
  <- Some
       (fun ~pin_out ~pin_oe:_ ->
         let level = Slave.step slave ~cycle:!cycle ~pins:pin_out in
         incr cycle;
         Bool.to_int level lsl miso);
  Lockstep.start_thread t ~thread:0 ~pc:0;
  let master_received =
    List.map bytes ~f:(fun byte ->
      Lockstep.push t ~thread:0 byte;
      await t ~thread:0 land 0xFF)
  in
  Lockstep.run t ~cycles:200;
  print_s
    [%message
      ""
        ~slave_received:(Harness.hex (List.rev slave.received) : string)
        ~master_received:(Harness.hex master_received : string)
        ~late:((Lockstep.status t ~thread:0).overrun : bool)];
  [%expect {|
    ((slave_received "a5 01 80 ff 3c") (master_received "5a fe 7f 00 c3")
     (late false))
    |}]
;;

let%expect_test "I2C master: writes to and reads from a slave that stretches the clock" =
  let open Test_i2c in
  let t = Lockstep.create () in
  Lockstep.load t (Harness.program "i2c_master.s");
  Lockstep.set_slot_table t every_slot_to_thread_0;
  Lockstep.write t ~addr:Cfg.open_drain ((1 lsl sda) lor (1 lsl scl));
  Lockstep.configure_clock t ~clock:0 ~period:tick Cfg.Clock_ctrl.default;
  Lockstep.configure_clock
    t
    ~clock:1
    ~period:tick
    { Cfg.Clock_ctrl.default with gate = Some (scl, true) };
  let slave = Slave.create ~address:0x50 ~stretch:137 ~to_send:[ 0xc3; 0x5a ] in
  (* An open-drain line is low if anyone pulls it low. *)
  t.wiring
  <- Some
       (fun ~pin_out ~pin_oe ->
         let master_low pin = Harness.pin_bit pin_oe pin && not (Harness.pin_bit pin_out pin) in
         let sda_line = not (master_low sda || slave.sda_low) in
         let scl_line = not (master_low scl || slave.scl_low_for > 0) in
         Slave.step slave ~sda:sda_line ~scl:scl_line;
         (Bool.to_int sda_line lsl sda) lor (Bool.to_int scl_line lsl scl));
  Lockstep.start_thread t ~thread:0 ~pc:0;
  let answers =
    List.map write_then_read ~f:(fun word ->
      Lockstep.push t ~thread:0 word;
      let nine_bits = await t ~thread:0 in
      sprintf "%02x%s" (nine_bits lsr 1) (if Harness.pin_bit nine_bits 0 then "-" else "+"))
  in
  Lockstep.run t ~cycles:200;
  print_s
    [%message
      ""
        (answers : string list)
        ~slave_was_written:(Harness.hex (List.rev slave.written) : string)
        ~events:(List.rev slave.events : string list)
        ~late:((Lockstep.status t ~thread:0).overrun : bool)];
  [%expect {|
    ((answers (a0+ 12+ 34+ a1+ c3+ 5a-)) (slave_was_written "12 34")
     (events (start stop start "master does not acknowledge" stop)) (late false))
    |}]
;;

let%expect_test "WS2812: sends colours to a string of LEDs" =
  let open Test_ws2812 in
  let t = Lockstep.create () in
  Lockstep.load t (Harness.program "ws2812.s");
  Lockstep.set_slot_table t every_slot_to_thread_0;
  Lockstep.configure_clock t ~clock:0 ~period:tick Cfg.Clock_ctrl.default;
  Lockstep.start_thread t ~thread:0 ~pc:0;
  (* The host keeps the FIFO full. *)
  List.iter colours ~f:(Lockstep.push t ~thread:0);
  Lockstep.run t ~cycles:(List.length colours * 30 * tick);
  let sent, bit_times, last_bit_times =
    decode (Harness.levels (Queue.to_array t.trace) ~pin:led)
  in
  print_s
    [%message
      ""
        ~sent:(Harness.hex sent : string)
        (bit_times : int list)
        (last_bit_times : int list)
        ~late:((Lockstep.status t ~thread:0).overrun : bool)];
  [%expect {|
    ((sent "00 ff 80 01 a5 5a") (bit_times (63)) (last_bit_times (63))
     (late false))
    |}]
;;
