(* The UART to SPI bridge against a model of a PC's serial port on one side and an SPI
   slave on the other.

   Three threads hand bytes to each other through memory cells; the host only starts
   them. In the last test the SPI slave is the SPI memory program, on two more threads
   of the same chip. *)

open! Core
open Spec
open Harness

let bit_cycles = 434 (* 115200 baud *)
let rx_pin = 11 (* ui3 *)
let tx_pin = 12 (* uo4 *)
let cs = 4
let sck = 5
let mosi = 6
let miso = 7

module Chip = Test_spi_memory.Chip

(** A slave that answers each byte with the byte before it, upside down; its first
    answer in a transaction is 0x00. It notes what each transaction brought. *)
module Slave = struct
  type t =
    { mutable selected : bool
    ; mutable sck : bool
    ; mutable bits : int
    ; mutable shift_in : int
    ; mutable shift_out : int
    ; mutable current : int list
    ; transactions : int list Queue.t
    }

  let create () =
    { selected = false
    ; sck = false
    ; bits = 0
    ; shift_in = 0
    ; shift_out = 0
    ; current = []
    ; transactions = Queue.create ()
    }
  ;;

  (** Takes the levels the master drives; returns the level of MISO, if it drives it. *)
  let step t ~cs ~sck ~mosi =
    (match t.selected, not cs with
     | false, true ->
       t.bits <- 0;
       t.shift_out <- 0;
       t.current <- []
     | true, false -> Queue.enqueue t.transactions (List.rev t.current)
     | _ -> ());
    t.selected <- not cs;
    if t.selected && sck && not t.sck
    then (
      t.shift_in <- ((t.shift_in lsl 1) lor Bool.to_int mosi) land 0xff;
      t.bits <- t.bits + 1);
    if t.selected && (not sck) && t.sck
    then
      if t.bits = 8
      then (
        t.current <- t.shift_in :: t.current;
        t.shift_out <- lnot t.shift_in land 0xff;
        t.bits <- 0)
      else t.shift_out <- (t.shift_out lsl 1) land 0xff;
    t.sck <- sck;
    if t.selected then Some (pin_bit t.shift_out 7) else None
  ;;
end

(** The bridge's program at address 0, its clocks, and its three threads started.
    [sclk] is half a period of the SPI clock, in cycles. *)
let start_bridge ?(sclk = 62) (chip : Chip.t) =
  let bridge = program "uart_spi_bridge.s" in
  chip.load bridge;
  let system = Cfg.Clock_ctrl.default in
  chip.configure_clock ~clock:0 ~period:bit_cycles system;
  chip.configure_clock
    ~clock:1
    ~period:1
    { system with source = Edges; polarity = Falling; pin = rx_pin };
  chip.configure_clock ~clock:2 ~period:(bit_cycles / 2) system;
  chip.configure_clock ~clock:3 ~period:sclk system;
  List.iteri [ "rx"; "spi"; "tx" ] ~f:(fun thread label ->
    chip.start_thread ~thread ~pc:(Asm.Program.label_exn bridge label));
  bridge
;;

(** The SPI memory program after the bridge, unchanged, on threads 3 and 4. Its clocks
    c0 and c1 are the bridge's, so these threads get a clock offset of 4: their c0 is c4
    and their c1 is c5. Returns the number of program words in use, the memory's bytes
    included. *)
let start_memory (chip : Chip.t) ~(after : Asm.Program.t) =
  let memory = program "spi_memory.s" ~origin:(Array.length after.words) in
  chip.load memory;
  let edges pin : Cfg.Clock_ctrl.t =
    { Cfg.Clock_ctrl.default with source = Edges; polarity = Both; pin }
  in
  chip.configure_clock ~clock:4 ~period:1 (edges sck);
  chip.configure_clock ~clock:5 ~period:1 (edges cs);
  List.iter [ 3; 4 ] ~f:(fun thread ->
    chip.host_write
      ~addr:(Host.thread_base ~thread)
      (Host.Thread_base.to_int { pin = 0; clock = 4 }));
  chip.start_thread ~thread:3 ~pc:memory.origin;
  (* The memory's 128 bytes are 128 cells, 64 words, after its program. *)
  memory.origin + Array.length memory.words + 64
;;

(** Bursts of bytes from the PC, with [quiet] bit times of idle line after each. *)
let pc_wave ?(sender_bit_cycles = bit_cycles) ?(quiet = 40) bursts =
  Array.concat
    (List.map bursts ~f:(fun bytes ->
       Array.append
         (uart_wave bytes ~bit_cycles:sender_bit_cycles)
         (Array.create ~len:(quiet * bit_cycles) true)))
;;

(** Runs the chip with the PC's bytes on RX. The bidirectional pins read as what the
    chip drives, or what [slave] drives, or high. Returns what the chip sent on TX. *)
let run_bridge ?slave (chip : Chip.t) wave =
  let model = chip.model in
  let tx =
    Array.map wave ~f:(fun rx ->
      let out = Model.pin_out model
      and oe = Model.pin_oe model in
      let driven pin = if pin_bit oe pin then Some (pin_bit out pin) else None in
      let level pin = Option.value (driven pin) ~default:true in
      let from_slave =
        Option.bind slave ~f:(fun slave ->
          Slave.step slave ~cs:(level cs) ~sck:(level sck) ~mosi:(level mosi))
      in
      let uio =
        List.sum (module Int) (List.range 0 8) ~f:(fun pin ->
          let level =
            match driven pin, from_slave with
            | Some level, _ -> level
            | None, Some level when pin = miso -> level
            | None, _ -> true
          in
          Bool.to_int level lsl pin)
      in
      chip.step ~pins:(uio lor (Bool.to_int rx lsl rx_pin));
      pin_bit (Model.pin_out model) tx_pin)
  in
  decode_uart tx ~bit_cycles
;;

let text s = String.to_list s |> List.map ~f:Char.to_int

let printable bytes =
  String.of_char_list
    (List.map bytes ~f:(fun byte ->
       if byte >= 0x20 && byte < 0x7f then Char.of_int_exn byte else '.'))
;;

let model_chip () = Chip.of_model (Model.create ())

let%expect_test "bytes from the PC go to the slave, and the slave's bytes come back" =
  let chip = model_chip () in
  let (_ : Asm.Program.t) = start_bridge chip in
  let slave = Slave.create () in
  let back =
    run_bridge
      chip
      ~slave
      (pc_wave [ [ 0x9f; 0x00; 0x00; 0x00 ]; [ 0x01 ]; [ 0x55; 0xaa; 0x0f; 0xf0; 0x81 ] ])
  in
  print_s
    [%message
      ""
        ~the_slave_got:
          (List.map (Queue.to_list slave.transactions) ~f:hex : string list)
        ~the_pc_got:(hex back : string)
        ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    ((the_slave_got ("9f 00 00 00" 01 "55 aa 0f f0 81"))
     (the_pc_got "00 60 ff ff 00 00 aa 55 f0 0f") (threads_that_were_late ()))
    |}]
;;

let%expect_test "a sender whose clock is off, and a burst as long as the rings" =
  List.iter [ 421; 447 ] ~f:(fun sender_bit_cycles ->
    let chip = model_chip () in
    let (_ : Asm.Program.t) = start_bridge chip in
    let slave = Slave.create () in
    let burst = List.init 16 ~f:(fun i -> 0x30 + i) in
    let back = run_bridge chip ~slave (pc_wave ~sender_bit_cycles [ burst ]) in
    print_s
      [%message
        ""
          (sender_bit_cycles : int)
          ~the_slave_got:
            (List.map (Queue.to_list slave.transactions) ~f:hex : string list)
          ~the_pc_got:(hex back : string)
          ~threads_that_were_late:(overruns chip.model : int list)]);
  [%expect {|
    ((sender_bit_cycles 421)
     (the_slave_got ("30 31 32 33 34 35 36 37 38 39 3a 3b 3c 3d 3e 3f"))
     (the_pc_got "00 cf ce cd cc cb ca c9 c8 c7 c6 c5 c4 c3 c2 c1")
     (threads_that_were_late ()))
    ((sender_bit_cycles 447)
     (the_slave_got ("30 31 32 33 34 35 36 37 38 39 3a 3b 3c 3d 3e 3f"))
     (the_pc_got "00 cf ce cd cc cb ca c9 c8 c7 c6 c5 c4 c3 c2 c1")
     (threads_that_were_late ()))
    |}]
;;

(** The PC's side of a session with the SPI memory behind the bridge: bursts are SPI
    transactions. Returns what the PC got back. *)
let memory_session (chip : Chip.t) bursts =
  let bridge = start_bridge chip in
  let words = start_memory chip ~after:bridge in
  let back = run_bridge chip (pc_wave bursts) in
  printf "program memory in use: %d of %d words\n" words Params.program_words;
  printf "the PC got: %s\n            %s\n" (hex back) (printable back);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)]
;;

let%expect_test "the PC reads and writes the SPI memory, which is two more threads of the same chip" =
  memory_session
    (model_chip ())
    [ [ 0x06 ] (* WREN *)
    ; [ 0x02; 0x10 ] @ text "bridge" (* WRITE at 0x10 *)
    ; [ 0x03; 0x10; 0; 0; 0; 0; 0; 0 ] (* READ at 0x10 *)
    ; [ 0x05; 0 ] (* RDSR *)
    ];
  [%expect {|
    program memory in use: 228 of 256 words
    the PC got: ff ff ff ff ff ff ff ff ff ff ff 62 72 69 64 67 65 ff 00
                ...........bridge..
    (threads_that_were_late ())
    |}]
;;
