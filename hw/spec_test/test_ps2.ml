(* The PS/2 keyboard, [ps2_keyboard.s], against a model of the PC's keyboard port. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let clk = 0 (* uio0 *)
let data = 1 (* uio1 *)
let us = 50

let start (chip : Chip.t) =
  let program = program "ps2_keyboard.s" in
  chip.load program;
  chip.cfg_write ~addr:Cfg.open_drain 0b11;
  chip.configure_clock ~clock:0 ~period:(20 * us) Cfg.Clock_ctrl.default;
  chip.cfg_write ~addr:(Cfg.Crc_reg.addr ~crc:0 Poly) 1;
  chip.cfg_write
    ~addr:(Cfg.Crc_reg.addr ~crc:0 Ctrl)
    (Cfg.Crc_ctrl.to_int { follow_in = true; follow_out = true; thread = 0 });
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "idle");
  program
;;

let odd_parity byte = Int.popcount byte % 2 = 0

(** The PC's side of the port. *)
module Pc = struct
  type t =
    { chip : Chip.t
    ; mutable cycle : int
    ; mutable clk : bool (** the wires as they are *)
    ; mutable data : bool
    ; mutable data_changed : int (** when the data wire last changed *)
    ; mutable bits : bool list (** of a byte from the keyboard, newest first *)
    ; received : string Queue.t
    ; mutable setup : int (** least time from a change of data to the clock's fall *)
    ; mutable falls : int list (** when the clock fell, newest first *)
    ; mutable edge : int (** when the clock last changed *)
    ; mutable pc_held : bool (** the PC has pulled the clock low since then *)
    ; mutable low : int (** the shortest the keyboard held the clock low, *)
    ; mutable high : int (** and left it high between two of its own pulses *)
    }

  let create chip =
    { chip
    ; cycle = 0
    ; clk = true
    ; data = true
    ; data_changed = 0
    ; bits = []
    ; received = Queue.create ()
    ; setup = Int.max_value
    ; falls = []
    ; edge = 0
    ; pc_held = true
    ; low = Int.max_value
    ; high = Int.max_value
    }
  ;;

  let keyboard_low (t : t) pin =
    pin_bit (Model.pin_oe t.chip.model) pin && not (pin_bit (Model.pin_out t.chip.model) pin)
  ;;

  (** One cycle, with the PC pulling the wires low or not. [listen]: take what the
      keyboard clocks out as a byte for the PC. Returns true if the clock fell. *)
  let step ?(listen = true) t ~clk_low ~data_low =
    let clk = not (clk_low || keyboard_low t clk) in
    let data = not (data_low || keyboard_low t data) in
    let fell = t.clk && not clk in
    if clk_low then t.pc_held <- true;
    if Bool.( <> ) clk t.clk
    then (
      if not t.pc_held
      then
        if clk
        then t.low <- Int.min t.low (t.cycle - t.edge)
        else t.high <- Int.min t.high (t.cycle - t.edge);
      t.edge <- t.cycle;
      t.pc_held <- clk_low);
    if Bool.( <> ) data t.data then t.data_changed <- t.cycle;
    if fell && (not clk_low) && listen
    then (
      t.falls <- t.cycle :: t.falls;
      t.setup <- Int.min t.setup (t.cycle - t.data_changed);
      t.bits <- data :: t.bits;
      if List.length t.bits = 11
      then (
        (match List.rev t.bits with
         | start :: rest ->
           let byte =
             List.foldi (List.take rest 8) ~init:0 ~f:(fun i acc b -> acc lor (Bool.to_int b lsl i))
           in
           let parity = List.nth_exn rest 8 in
           let stop = List.nth_exn rest 9 in
           Queue.enqueue
             t.received
             (if (not start) && stop && Bool.equal parity (odd_parity byte)
              then sprintf "%02x" byte
              else sprintf "%02x(BAD FRAME)" byte)
         | [] -> ());
        t.bits <- []));
    t.clk <- clk;
    t.data <- data;
    t.chip.step ~pins:(Bool.to_int clk lor (Bool.to_int data lsl 1));
    t.cycle <- t.cycle + 1;
    fell
  ;;

  let wait t micros =
    for _ = 1 to micros * us do
      ignore (step t ~clk_low:false ~data_low:false : bool)
    done
  ;;

  (** Holds the clock low, which stops the keyboard. What it had clocked out of a byte
      so far is thrown away, as a PC does. *)
  let hold_clock t micros =
    for _ = 1 to micros * us do
      ignore (step t ~clk_low:true ~data_low:false : bool)
    done;
    t.bits <- []
  ;;

  (** Sends a byte to the keyboard, as the standard has the PC do it. Returns whether
      the keyboard took it: held the data low in the eleventh clock. *)
  let send ?(bad_parity = false) t byte =
    hold_clock t 100;
    let parity = Bool.( <> ) (odd_parity byte) bad_parity in
    let bits = List.init 8 ~f:(fun i -> pin_bit byte i) @ [ parity; true ] in
    (* Data low, let the clock go, and wait for the keyboard's clock. *)
    let data_low = ref true in
    let limit = t.cycle + (5000 * us) in
    let next_fall () =
      let fell = ref false in
      while (not !fell) && t.cycle < limit do
        fell := step t ~listen:false ~clk_low:false ~data_low:!data_low
      done
    in
    List.iter bits ~f:(fun bit ->
      next_fall ();
      (* A little after the clock falls, the next bit. *)
      for _ = 1 to 5 * us do
        ignore (step t ~listen:false ~clk_low:false ~data_low:!data_low : bool)
      done;
      data_low := not bit);
    next_fall ();
    let taken = not t.data in
    (* Until the keyboard lets both wires go. *)
    while (not (t.clk && t.data)) && t.cycle < limit do
      ignore (step t ~listen:false ~clk_low:false ~data_low:false : bool)
    done;
    taken && t.cycle < limit
  ;;

  let print_clock t =
    printf
      "the keyboard's clock: low for at least %d us, high for at least %d us\n"
      (t.low / us)
      (t.high / us)
  ;;

  let got t =
    let all = String.concat ~sep:" " (Queue.to_list t.received) in
    Queue.clear t.received;
    all
  ;;
end

let to_host (chip : Chip.t) =
  let rec words acc =
    match chip.pop ~thread:0 with
    | Some w -> words (sprintf "%02x" w :: acc)
    | None -> String.concat ~sep:" " (List.rev acc)
  in
  words []
;;

let type_ (chip : Chip.t) codes =
  List.iter codes ~f:(fun code -> chip.host_write ~addr:(Host.fifo ~thread:0) code)
;;

let%expect_test "typing: the PC gets the scan codes" =
  let chip = Chip.of_model (Model.create ()) in
  let (_ : Asm.Program.t) = start chip in
  let pc = Pc.create chip in
  Pc.wait pc 200;
  (* The key A down and up, then the key B down. *)
  type_ chip [ 0x1c; 0xf0; 0x1c; 0x32 ];
  Pc.wait pc 5000;
  printf "the PC got: %s\n" (Pc.got pc);
  (* Then forty keys, each typed at a different moment of the chip's quarter. *)
  let codes = List.init 40 ~f:(fun i -> (i * 37) land 0xff) in
  List.iteri codes ~f:(fun i code ->
    type_ chip [ code ];
    for _ = 1 to (1200 * us) + (i * 137) do
      ignore (Pc.step pc ~clk_low:false ~data_low:false : bool)
    done);
  let got = Pc.got pc in
  printf
    "forty more, typed at odd moments: %s\n"
    (if String.equal got (String.concat ~sep:" " (List.map codes ~f:(sprintf "%02x")))
     then "all right"
     else got);
  let periods =
    List.map2_exn (List.drop_last_exn pc.falls) (List.tl_exn pc.falls) ~f:(fun a b -> a - b)
    |> List.filter ~f:(fun p -> p < 200 * us)
  in
  printf
    "the clock: %.1f kHz; the data changes at least %d us before the clock falls\n"
    (50_000. /. Float.of_int (List.fold periods ~init:Int.max_value ~f:Int.min))
    (pc.setup / us);
  Pc.print_clock pc;
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    the PC got: 1c f0 1c 32
    forty more, typed at odd moments: all right
    the clock: 12.5 kHz; the data changes at least 20 us before the clock falls
    the keyboard's clock: low for at least 40 us, high for at least 40 us
    (threads_that_were_late ())
    |}]
;;

let%expect_test "the PC's commands: taken, passed to the host, answered" =
  let chip = Chip.of_model (Model.create ()) in
  let (_ : Asm.Program.t) = start chip in
  let pc = Pc.create chip in
  Pc.wait pc 200;
  let command ?bad_parity byte what =
    let taken = Pc.send pc ?bad_parity byte in
    Pc.wait pc 3000;
    printf
      "the PC sends %02x (%s): %s; the keyboard answers %s; the host gets %s\n"
      byte
      what
      (if taken then "taken" else "NOT TAKEN")
      (Pc.got pc)
      (match to_host chip with
       | "" -> "nothing"
       | words -> words)
  in
  command 0xed "set the lights";
  command 0x04 "Caps Lock on";
  command 0xf4 "start sending keys";
  command 0xff "reset";
  command 0xf3 ~bad_parity:true "with the wrong parity";
  command 0xf3 "the same, right";
  Pc.print_clock pc;
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    the PC sends ed (set the lights): taken; the keyboard answers fa; the host gets ed
    the PC sends 04 (Caps Lock on): taken; the keyboard answers fa; the host gets 04
    the PC sends f4 (start sending keys): taken; the keyboard answers fa; the host gets f4
    the PC sends ff (reset): taken; the keyboard answers fa aa; the host gets ff
    the PC sends f3 (with the wrong parity): taken; the keyboard answers fe; the host gets nothing
    the PC sends f3 (the same, right): taken; the keyboard answers fa; the host gets f3
    the keyboard's clock: low for at least 40 us, high for at least 40 us
    (threads_that_were_late ())
    |}]
;;

let%expect_test "the PC stops the keyboard in the middle of a byte: the byte comes again, whole" =
  let chip = Chip.of_model (Model.create ()) in
  let (_ : Asm.Program.t) = start chip in
  let pc = Pc.create chip in
  Pc.wait pc 200;
  type_ chip [ 0x5a; 0x29 ];
  (* Five bits into the first byte the PC holds the clock low for a while. *)
  while List.length pc.bits < 5 do
    ignore (Pc.step pc ~clk_low:false ~data_low:false : bool)
  done;
  Pc.hold_clock pc 300;
  Pc.wait pc 4000;
  printf "stopped five bits into 5a, then let go: the PC got %s\n" (Pc.got pc);
  (* The same, and this time the PC has a command of its own to send. *)
  type_ chip [ 0x1c ];
  while List.length pc.bits < 3 do
    ignore (Pc.step pc ~clk_low:false ~data_low:false : bool)
  done;
  let taken = Pc.send pc 0xf2 in
  Pc.wait pc 5000;
  printf
    "stopped three bits into 1c to send f2: %s; the PC got %s; the host gets %s\n"
    (if taken then "taken" else "NOT TAKEN")
    (Pc.got pc)
    (to_host chip);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    stopped five bits into 5a, then let go: the PC got 5a 29
    stopped three bits into 1c to send f2: taken; the PC got fa 1c; the host gets f2
    (threads_that_were_late ())
    |}]
;;
