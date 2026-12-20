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
