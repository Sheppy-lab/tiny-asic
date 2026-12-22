(* The infrared remote and receiver, [ir_remote.s]. The test has a model of the receiver
   module that turns flickering light into a level, a remote of its own that sends
   frames as the standard describes them, and it measures what the chip's LED does. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let led = 12 (* uo4 *)
let rx_pin = 11 (* ui3 *)

(* A tenth of the real times, so that the tests are short. *)
let unit_cycles = 2812
let carrier_half = 66

let start (chip : Chip.t) =
  let program = program "ir_remote.s" in
  chip.load program;
  chip.configure_clock ~clock:0 ~period:carrier_half Cfg.Clock_ctrl.default;
  chip.configure_clock ~clock:1 ~period:unit_cycles Cfg.Clock_ctrl.default;
  chip.configure_clock
    ~clock:2
    ~period:(unit_cycles * 164 / 100)
    { Cfg.Clock_ctrl.default with on_edge = Tick; polarity = Rising; pin = rx_pin };
  program
;;

(** The bursts and gaps of a frame, in units, as the standard has them. *)
let frame_units ~address ~command =
  let byte b = List.map (List.range 0 8) ~f:(fun i -> (b lsr i) land 1 = 1) in
  let bits =
    byte address @ byte (address lxor 0xff) @ byte command @ byte (command lxor 0xff)
  in
  [ 16., 8. ] @ List.map bits ~f:(fun bit -> 1., if bit then 3. else 1.) @ [ 1., 0. ]
;;

(** What the chip's LED did: each burst of flicker and the gap after it, in units, and
    the flicker's frequency if the unit were its real length. *)
module Watcher = struct
  type t =
    { mutable was : bool
    ; mutable last_edge : int
    ; mutable burst_start : int option
    ; mutable bursts : (int * int) list (** start and end of each, newest first *)
    ; mutable edges : int
    ; mutable lit : int
    }

  let create () =
    { was = false; last_edge = -1000; burst_start = None; bursts = []; edges = 0; lit = 0 }
  ;;

  (** One cycle. Returns what a receiver module makes of the light: low while it
      flickers. *)
  let step t ~cycle ~level =
    if Bool.( <> ) level t.was
    then (
      t.edges <- t.edges + 1;
      t.last_edge <- cycle;
      if Option.is_none t.burst_start then t.burst_start <- Some cycle);
    t.was <- level;
    let flickering = cycle - t.last_edge < 3 * carrier_half in
    (match t.burst_start with
     | Some start when not flickering ->
       t.bursts <- (start, t.last_edge + carrier_half) :: t.bursts;
       t.lit <- t.lit + (t.last_edge + carrier_half - start);
       t.burst_start <- None
     | _ -> ());
    not flickering
  ;;

  let units t =
    let bursts = List.rev t.bursts in
    List.mapi bursts ~f:(fun i (start, stop) ->
      let gap =
        match List.nth bursts (i + 1) with
        | Some (next, _) -> Float.of_int (next - stop) /. Float.of_int unit_cycles
        | None -> 0.
      in
      Float.of_int (stop - start) /. Float.of_int unit_cycles, gap)
  ;;

  let carrier_hz t = 50e6 /. 10. /. (2. *. Float.of_int t.lit /. Float.of_int t.edges)
end

let%expect_test "sending: the bursts and gaps on the LED are the frame's" =
  let chip = Chip.of_model (Model.create ()) in
  let program = start chip in
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "send");
  List.iter [ 0x00, 0xad; 0x59, 0x16; 0xff, 0x00 ] ~f:(fun (address, command) ->
    let watcher = Watcher.create () in
    chip.host_write ~addr:(Host.fifo ~thread:0) ((command lsl 8) lor address);
    let cycle = ref 0 in
    while Option.is_none (chip.pop ~thread:0) && !cycle < 200 * unit_cycles do
      chip.step ~pins:0;
      ignore (Watcher.step watcher ~cycle:!cycle ~level:(pin_bit (Model.pin_out chip.model) led) : bool);
      incr cycle
    done;
    for _ = 1 to 1000 do
      chip.step ~pins:0;
      ignore (Watcher.step watcher ~cycle:!cycle ~level:(pin_bit (Model.pin_out chip.model) led) : bool);
      incr cycle
    done;
    let sent = Watcher.units watcher in
    let wanted = frame_units ~address ~command in
    let worst =
      List.fold2_exn sent wanted ~init:0. ~f:(fun acc (b, g) (wb, wg) ->
        Float.max acc (Float.max (Float.abs (b -. wb)) (Float.abs (g -. wg))))
    in
    printf
      "address %02x, command %02x: %d bursts; none is more than %.2f units from where it should be; \
       the light flickers at %.1f kHz\n"
      address
      command
      (List.length sent)
      worst
      (Watcher.carrier_hz watcher /. 1000.));
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    address 00, command ad: 34 bursts; none is more than 0.02 units from where it should be; the light flickers at 38.1 kHz
    address 59, command 16: 34 bursts; none is more than 0.02 units from where it should be; the light flickers at 38.1 kHz
    address ff, command 00: 34 bursts; none is more than 0.02 units from where it should be; the light flickers at 38.1 kHz
    (threads_that_were_late ())
    |}]
;;

(** Plays a frame to the chip's receiver as a receiver module would give it: low for
    each burst. [speed] stretches every time. Returns the words the thread pushed. *)
let play (chip : Chip.t) ?(speed = 1.0) units =
  let cycle = ref 0. in
  let run level units =
    let until = !cycle +. (units *. Float.of_int unit_cycles *. speed) in
    for _ = Float.to_int !cycle to Float.to_int until - 1 do
      chip.step ~pins:(Bool.to_int level lsl rx_pin)
    done;
    cycle := until
  in
  run true 20.;
  List.iter units ~f:(fun (burst, gap) ->
    run false burst;
    run true gap);
  run true 20.;
  let rec words acc =
    match chip.pop ~thread:1 with
    | Some w -> words (w :: acc)
    | None -> List.rev acc
  in
  words []
;;

let show words = String.concat ~sep:" " (List.map words ~f:(sprintf "%04x"))

let%expect_test "receiving: frames from a remote, also one that is 8% slow or fast" =
  let chip = Chip.of_model (Model.create ()) in
  let program = start chip in
  chip.start_thread ~thread:1 ~pc:(Asm.Program.label_exn program "receive");
  List.iter [ 1.0; 0.92; 1.08 ] ~f:(fun speed ->
    List.iter [ 0x00, 0xad; 0x59, 0x16; 0xff, 0x00 ] ~f:(fun (address, command) ->
      let words = play chip ~speed (frame_units ~address ~command) in
      printf "times x %.2f, address %02x, command %02x: the host gets %s\n" speed address command
        (show words)));
  (* What a remote sends while a key is held down: a burst, a short gap and a burst. *)
  printf "a key held down: the host gets %s\n" (show (play chip [ 16., 4.; 1., 0. ]));
  printf "a frame cut off: the host gets %s\n"
    (show (play chip (List.take (frame_units ~address:0x12 ~command:0x34) 20)));
  printf "the next frame: the host gets %s\n"
    (show (play chip (frame_units ~address:0x12 ~command:0x34)));
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    times x 1.00, address 00, command ad: the host gets ff00 52ad
    times x 1.00, address 59, command 16: the host gets a659 e916
    times x 1.00, address ff, command 00: the host gets 00ff ff00
    times x 0.92, address 00, command ad: the host gets ff00 52ad
    times x 0.92, address 59, command 16: the host gets a659 e916
    times x 0.92, address ff, command 00: the host gets 00ff ff00
    times x 1.08, address 00, command ad: the host gets ff00 52ad
    times x 1.08, address 59, command 16: the host gets a659 e916
    times x 1.08, address ff, command 00: the host gets 00ff ff00
    a key held down: the host gets
    a frame cut off: the host gets
    the next frame: the host gets ed12 cb34
    (threads_that_were_late ())
    |}]
;;

(** Starts both threads, sends each frame from the chip's remote and prints what the
    chip's receiver made of it. *)
let both (chip : Chip.t) frames =
  let program = start chip in
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "send");
  chip.start_thread ~thread:1 ~pc:(Asm.Program.label_exn program "receive");
  let watcher = Watcher.create () in
  let rx = ref true in
  let cycle = ref 0 in
  List.iter frames ~f:(fun (address, command) ->
    chip.host_write ~addr:(Host.fifo ~thread:0) ((command lsl 8) lor address);
    for _ = 1 to 160 * unit_cycles do
      chip.step ~pins:(Bool.to_int !rx lsl rx_pin);
      rx := Watcher.step watcher ~cycle:!cycle ~level:(pin_bit (Model.pin_out chip.model) led);
      incr cycle
    done;
    let rec words acc =
      match chip.pop ~thread:1 with
      | Some w -> words (w :: acc)
      | None -> List.rev acc
    in
    printf "sent address %02x, command %02x: received %s\n" address command (show (words [])))
;;

let%expect_test "the chip's remote and the chip's receiver, with a receiver module between them" =
  let chip = Chip.of_model (Model.create ()) in
  both chip [ 0x04, 0x08; 0xa5, 0x5a ];
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    sent address 04, command 08: received fb04 f708
    sent address a5, command 5a: received 5aa5 a55a
    (threads_that_were_late ())
    |}]
;;
