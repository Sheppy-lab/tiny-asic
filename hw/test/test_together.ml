(* Five of the example programs at once, each on its own thread and its own clocks, on
   the hardware against the reference model: an LED string, a UART transmitter looped
   back into a UART receiver, an SPI master and an I2C master, each talking to a model of
   its device. *)
open! Core
open Spec
open Spec_test

(* Clocks. The programs were all written for c0 and up; here each gets its own. *)
let led_third = 0
let rx_edge = 1
let rx_half = 2
let tx_bit = 3
let spi_half = 4
let i2c_low = 5
let i2c_high = 6
let clock n = sprintf "c%d" n

(* Threads. *)
let leds = 0
let uart_tx = 1
let uart_rx = 2
let spi = 3
let i2c = 4

(* Tick lengths in cycles of a 50 MHz clock. *)
let uart_bit = 434 (* 115200 baud *)
let spi_tick = 25 (* 1 MHz *)
let i2c_tick = 125 (* 100 kHz *)

(* Pins. *)
let tx_out = 12 (* uo4 *)
let rx_in = 11 (* ui3 *)

(* Who executes when. What a thread needs is set by its busiest stretch: the most
   instructions it has to get through in one tick of its clock.

   - The LED driver runs eight instructions in one 21-cycle tick between the last bit of
     one byte and the first bit of the next, so it gets every other cycle.
   - SPI runs three in 25 cycles: every fourth cycle.
   - I2C runs thirteen in 125 cycles between two words from the host: every eighth cycle.
   - The UART has hundreds of cycles for a handful of instructions: one cycle in sixteen
     each way. *)
let slots =
  [| leds; spi; leds; i2c; leds; spi; leds; uart_rx; leds; spi; leds; i2c; leds; spi; leds
   ; uart_tx
  |]
;;

let%expect_test "LEDs, UART both ways, SPI and I2C, all at the same time" =
  let t = Lockstep.create () in
  (* The programs go into the memory one after another. *)
  let next_free = ref 0 in
  let load name ~defs =
    let program = Harness.program name ~origin:!next_free ~defs in
    Lockstep.load t program;
    next_free := !next_free + Array.length program.words;
    program.origin
  in
  let led_program = load "ws2812.s" ~defs:[ "THIRD", clock led_third ] in
  let tx_program = load "uart_tx.s" ~defs:[ "BIT", clock tx_bit ] in
  let rx_program = load "uart_rx.s" ~defs:[ "EDGE", clock rx_edge; "HALF", clock rx_half ] in
  let spi_program = load "spi_master.s" ~defs:[ "HALF", clock spi_half ] in
  let i2c_program = load "i2c_master.s" ~defs:[ "LOW", clock i2c_low; "HIGH", clock i2c_high ] in
  let program_words = !next_free in
  Lockstep.set_slot_table t slots;
  let system = Cfg.Clock_ctrl.default in
  Lockstep.configure_clock t ~clock:led_third ~period:Test_ws2812.tick system;
  Lockstep.configure_clock t ~clock:tx_bit ~period:uart_bit system;
  Lockstep.configure_clock
    t
    ~clock:rx_edge
    ~period:1
    { system with source = Edges; polarity = Falling; pin = rx_in };
  Lockstep.configure_clock t ~clock:rx_half ~period:(uart_bit / 2) system;
  Lockstep.configure_clock t ~clock:spi_half ~period:spi_tick system;
  Lockstep.configure_clock t ~clock:i2c_low ~period:i2c_tick system;
  Lockstep.configure_clock
    t
    ~clock:i2c_high
    ~period:i2c_tick
    { system with gate = Some (Test_i2c.scl, true) };
  Lockstep.write t ~addr:Cfg.open_drain ((1 lsl Test_i2c.sda) lor (1 lsl Test_i2c.scl));
  (* The devices on the pins. *)
  let spi_slave = Test_spi.Slave.create Test_spi.replies in
  let i2c_slave = Test_i2c.Slave.create ~address:0x50 ~stretch:137 ~to_send:[ 0xc3; 0x5a ] in
  let cycle = ref 0 in
  t.wiring
  <- Some
       (fun ~pin_out ~pin_oe ->
         let bit level ~pin = Bool.to_int level lsl pin in
         (* The UART's transmit pin is wired to its receive pin. *)
         let rx = Harness.pin_bit pin_out tx_out in
         let miso = Test_spi.Slave.step spi_slave ~cycle:!cycle ~pins:pin_out in
         incr cycle;
         (* An open-drain line is low if anyone pulls it low. *)
         let master_low pin = Harness.pin_bit pin_oe pin && not (Harness.pin_bit pin_out pin) in
         let sda = not (master_low Test_i2c.sda || i2c_slave.sda_low) in
         let scl = not (master_low Test_i2c.scl || i2c_slave.scl_low_for > 0) in
         Test_i2c.Slave.step i2c_slave ~sda ~scl;
         bit rx ~pin:rx_in
         lor bit miso ~pin:Test_spi.miso
         lor bit sda ~pin:Test_i2c.sda
         lor bit scl ~pin:Test_i2c.scl);
  List.iter
    [ leds, led_program; uart_tx, tx_program; uart_rx, rx_program; spi, spi_program; i2c, i2c_program ]
    ~f:(fun (thread, pc) -> Lockstep.start_thread t ~thread ~pc);
  (* The host: it looks at the FIFO flags, takes every word that is waiting, and sends
     the next word to every thread that has room, over and over. *)
  let uart_bytes = [ 0x55; 0xa3; 0x00; 0xff; 0x01; 0x80; 0x7e ] in
  let to_send =
    [ leds, Test_ws2812.colours
    ; uart_tx, uart_bytes
    ; spi, Test_spi.bytes
    ; i2c, Test_i2c.write_then_read
    ]
    |> List.map ~f:(fun (thread, words) -> thread, ref words)
  in
  let received = List.map [ uart_rx; spi; i2c ] ~f:(fun thread -> thread, Queue.create ()) in
  let expected = List.length uart_bytes + List.length Test_spi.bytes + 6 in
  let got () = List.sum (module Int) received ~f:(fun (_, words) -> Queue.length words) in
  while got () < expected && Model.cycle t.model < 100_000 do
    let flags = Lockstep.read t ~addr:Host.fifo_status in
    List.iter received ~f:(fun (thread, words) ->
      if flags land Host.Fifo_status.readable ~thread <> 0
      then Option.iter (Lockstep.pop t ~thread) ~f:(Queue.enqueue words));
    List.iter to_send ~f:(fun (thread, words) ->
      match !words with
      | word :: rest when flags land Host.Fifo_status.writable ~thread <> 0 ->
        Lockstep.write t ~addr:(Host.fifo ~thread) word;
        words := rest
      | _ -> ())
  done;
  Lockstep.run t ~cycles:(2 * uart_bit);
  let from thread = Queue.to_list (List.Assoc.find_exn received thread ~equal:Int.equal) in
  let trace = Queue.to_array t.trace in
  (* The LEDs: the bytes as an LED would read them, and how long the bits took. *)
  let led_bytes, bit_times, last_bit_times =
    Test_ws2812.decode (Harness.levels trace ~pin:Test_ws2812.led)
  in
  print_s
    [%message
      "LEDs"
        ~sent:(Harness.hex led_bytes : string)
        (bit_times : int list)
        (last_bit_times : int list)];
  [%expect {| (LEDs (sent "00 ff 80 01 a5 5a") (bit_times (63)) (last_bit_times (63))) |}];
  (* The UART: what came back through the receiver, and the frames on the line. *)
  print_s
    [%message
      "UART"
        ~received:(Harness.hex (from uart_rx) : string)
        ~on_the_line:
          (Harness.hex
             (Harness.decode_uart (Harness.levels trace ~pin:tx_out) ~bit_cycles:uart_bit)
           : string)];
  [%expect {| (UART (received "55 a3 00 ff 01 80 7e") (on_the_line "55 a3 00 ff 01 80 7e")) |}];
  print_s
    [%message
      "SPI"
        ~slave_received:(Harness.hex (List.rev spi_slave.received) : string)
        ~master_received:(Harness.hex (List.map (from spi) ~f:(fun w -> w land 0xFF)) : string)];
  [%expect {| (SPI (slave_received "a5 01 80 ff 3c") (master_received "5a fe 7f 00 c3")) |}];
  print_s
    [%message
      "I2C"
        ~answers:
          (List.map (from i2c) ~f:(fun nine_bits ->
             sprintf "%02x%s" (nine_bits lsr 1) (if Harness.pin_bit nine_bits 0 then "-" else "+"))
           : string list)
        ~slave_was_written:(Harness.hex (List.rev i2c_slave.written) : string)
        ~events:(List.rev i2c_slave.events : string list)];
  [%expect {|
    (I2C (answers (a0+ 12+ 34+ a1+ c3+ 5a-)) (slave_was_written "12 34")
     (events (start stop start "master does not acknowledge" stop)))
    |}];
  (* No thread was ever late. *)
  let late =
    List.filter [ leds; uart_tx; uart_rx; spi; i2c ] ~f:(fun thread ->
      (Lockstep.status t ~thread).overrun)
  in
  print_s [%message "" (late : int list) (program_words : int) ~cycles:(Model.cycle t.model : int)];
  [%expect {| ((late ()) (program_words 80) (cycles 31620)) |}]
;;
