(* The CAN listener against a model of a bus with a transmitter on it.

   The transmitter builds frames from the standard: identifier, control field, data,
   CRC-15, stuff bits. The bus is low if either the transmitter or the chip pulls it low.
   The transmitter looks at the bus in the acknowledge slot, as a real one does, and the
   bench notes every cycle in which the chip pulls the bus low. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let rx_pin = 11 (* ui3 *)
let tx_pin = 12 (* uo4 *)

module Frame = struct
  type t =
    { id : int
    ; remote : bool
    ; data : int list
    ; length : int (** the length field, which for a remote frame is not the data's *)
    ; extended : bool (** 29 bits of identifier, the low 18 zero *)
    ; wrong_crc : bool
    ; missing_stuff_bit : bool (** the first stuff bit is sent the same as the five *)
    }

  let data ?(wrong_crc = false) ?(missing_stuff_bit = false) id data =
    { id
    ; remote = false
    ; data
    ; length = List.length data
    ; extended = false
    ; wrong_crc
    ; missing_stuff_bit
    }
  ;;

  let remote id ~length = { (data id []) with remote = true; length }
  let extended id bytes = { (data id bytes) with extended = true }

  (** Most significant bit first. *)
  let bits value ~width =
    List.map (List.range 0 width) ~f:(fun i -> (value lsr (width - 1 - i)) land 1 = 1)
  ;;

  let crc15 bits =
    List.fold bits ~init:0 ~f:(fun crc bit ->
      let top = (crc lsr 14) land 1 = 1 in
      let crc = (crc lsl 1) land 0x7fff in
      if Bool.( <> ) top bit then crc lxor 0x4599 else crc)
  ;;

  (** After five bits the same, one of the other kind. *)
  let stuff ?(missing = false) bits =
    let missing = ref missing in
    let rec go bits ~last ~run acc =
      match bits with
      | [] -> List.rev acc
      | bit :: rest ->
        let run = if Option.equal Bool.equal last (Some bit) then run + 1 else 1 in
        if run = 5
        then (
          let stuffed = if !missing then bit else not bit in
          missing := false;
          go rest ~last:(Some stuffed) ~run:1 (stuffed :: bit :: acc))
        else go rest ~last:(Some bit) ~run (bit :: acc)
    in
    go bits ~last:None ~run:0 []
  ;;

  (** The bits on the bus from the start of frame to the end of the CRC. *)
  let on_the_bus t =
    let control = [ false ] @ bits t.length ~width:4 in
    let head =
      if t.extended
      then
        [ false ] @ bits t.id ~width:11 @ [ true; true ] @ bits 0 ~width:18 @ [ t.remote; false ]
      else [ false ] @ bits t.id ~width:11 @ [ t.remote; false ]
    in
    let body = head @ control @ List.concat_map t.data ~f:(bits ~width:8) in
    let crc = crc15 body lxor Bool.to_int t.wrong_crc in
    stuff (body @ bits crc ~width:15) ~missing:t.missing_stuff_bit
  ;;

  let to_string t =
    sprintf
      "%s%03x %s"
      (if t.extended then "extended " else "")
      t.id
      (if t.remote then sprintf "remote, length %d" t.length else sprintf "[%s]" (hex t.data))
  ;;
end

(** A slot table that gives thread 0 one slot in [every]. *)
let share every = Array.init Params.num_slots ~f:(fun i -> if i % every = 0 then 0 else 1 + (i % 7))

let start ?(every = 2) ~bit (chip : Chip.t) =
  let program = program "can_node.s" in
  chip.load program;
  let clock n ~limit ~phase (ctrl : Cfg.Clock_ctrl.t) =
    chip.cfg_write ~addr:(Cfg.Clock_reg.addr ~clock:n Limit) limit;
    chip.cfg_write ~addr:(Cfg.Clock_reg.addr ~clock:n Phase) phase;
    chip.cfg_write ~addr:(Cfg.Clock_reg.addr ~clock:n Ctrl) (Cfg.Clock_ctrl.to_int ctrl)
  in
  let on_falling : Cfg.Clock_ctrl.t =
    { Cfg.Clock_ctrl.default with polarity = Falling; pin = rx_pin }
  in
  clock 0 ~limit:0 ~phase:0 { on_falling with source = Edges };
  clock 1 ~limit:(bit - 1) ~phase:(bit / 4) { on_falling with on_edge = Resync };
  clock 2 ~limit:((bit / 4) - 1) ~phase:0 Cfg.Clock_ctrl.default;
  (* The bus must be let go before the program starts: every output is low after reset. *)
  chip.cfg_write ~addr:Cfg.out_set (1 lsl tx_pin);
  chip.set_slot_table (share every);
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "listen");
  program
;;

(** A memory cell, as the host reads it. *)
let cell (chip : Chip.t) n =
  let word = Model.host_read chip.model ~addr:(Host.program ~addr:(n / 2)) in
  (word lsr (16 * (n % 2))) land 0xffff
;;

(** The record at cell [at], as the host makes a frame of it. *)
let record chip ~at =
  let field n = cell chip (at + n) in
  let length = Int.min 8 (field 4 land 15) in
  let remote = field 4 land 16 <> 0 in
  let bytes = if remote then 0 else length in
  let data = List.map (List.range 0 bytes) ~f:(fun i -> field (8 + (2 * (8 - bytes + i))) land 0xff) in
  sprintf
    "%03x %s"
    (field 0 land 0x7ff)
    (if remote then sprintf "remote, length %d" (field 4 land 15) else sprintf "[%s]" (hex data))
;;

(** Sends the frames one after another, [gap] bits apart (3 is the least the standard
    allows), each bit [bit_cycles] long, which need not be a whole number. Prints what
    happened to each. *)
let session ?(gap = 3) ?bit_cycles ?(quiet = false) ~bit (chip : Chip.t) program frames =
  let bit_cycles = Option.value bit_cycles ~default:(Float.of_int bit) in
  let put () = cell chip (2 * Asm.Program.label_exn program "put") in
  let errors () = cell chip (2 * Asm.Program.label_exn program "errors") in
  let cycle = ref 0 in
  let step level =
    let chip_lets_go = pin_bit (Model.pin_out chip.model) tx_pin in
    chip.step ~pins:(Bool.to_int (level && chip_lets_go) lsl rx_pin);
    incr cycle;
    chip_lets_go
  in
  (* [send bits] holds each for a bit time. Returns the cycles in which the chip pulled
     the bus low, and what the bus was three quarters through the last bit. *)
  let time = ref 0. in
  let send bits =
    let low = Queue.create () in
    let seen = ref true in
    List.iter bits ~f:(fun level ->
      let start = !time in
      time := !time +. bit_cycles;
      while Float.( < ) (Float.of_int !cycle) !time do
        let chip_lets_go = step level in
        if not chip_lets_go then Queue.enqueue low !cycle;
        if Float.( <= ) (Float.of_int !cycle) (start +. (0.75 *. bit_cycles))
        then seen := level && chip_lets_go
      done);
    Queue.to_list low, !seen
  in
  let all_good = ref true in
  ignore (send (List.init 12 ~f:(fun _ -> true)) : int list * bool);
  List.iter frames ~f:(fun (frame : Frame.t) ->
    let at = put ()
    and errors_before = errors () in
    let low_in_frame, _ = send (Frame.on_the_bus frame @ [ true ]) in
    let slot_start = !time in
    let low_in_slot, bus_in_slot = send [ true ] in
    let low_after, _ = send (List.init (8 + gap) ~f:(fun _ -> true)) in
    let acknowledged = not bus_in_slot in
    let pulled =
      match low_in_frame, low_in_slot @ low_after with
      | [], [] -> "bus left alone"
      | [], low ->
        let at cycle = (Float.of_int cycle -. slot_start) /. bit_cycles in
        sprintf
          "bus held low from %.2f to %.2f of the slot"
          (at (List.hd_exn low - 1))
          (at (List.last_exn low))
      | _ :: _, _ -> "THE CHIP PULLED THE BUS LOW IN THE MIDDLE OF THE FRAME"
    in
    let host =
      if put () <> at
      then sprintf "the host has %s" (record chip ~at)
      else if errors () <> errors_before
      then "counted as an error"
      else "not kept"
    in
    let expected =
      (not (frame.wrong_crc || frame.missing_stuff_bit || frame.extended))
      && acknowledged
      && String.equal (record chip ~at) (Frame.to_string frame)
      && put () <> at
    in
    let refused =
      (frame.wrong_crc || frame.missing_stuff_bit || frame.extended)
      && (not acknowledged)
      && put () = at
    in
    if not (expected || refused) then all_good := false;
    if not quiet
    then
      printf
        "%s%s\n    %s, %s; %s\n"
        (Frame.to_string frame)
        (if frame.wrong_crc
         then ", sent with a wrong CRC"
         else if frame.missing_stuff_bit
         then ", sent with a stuff bit missing"
         else "")
        (if acknowledged then "acknowledged" else "not acknowledged")
        pulled
        host);
  !all_good && List.is_empty (overruns chip.model)
;;

let model_chip () = Chip.of_model (Model.create ())

let%expect_test "frames of every length, the least gap between them" =
  let chip = model_chip () in
  let program = start chip ~bit:100 in
  let ok =
    session
      chip
      program
      ~bit:100
      [ Frame.data 0x123 [ 0xde; 0xad; 0xbe; 0xef ]
      ; Frame.data 0x000 []
      ; Frame.data 0x7ff [ 0xff ]
      ; Frame.data 0x555 [ 0x01; 0x02; 0x03; 0x04; 0x05; 0x06; 0x07; 0x08 ]
      ; Frame.remote 0x321 ~length:4
      ; Frame.data 0x400 [ 0; 0; 0; 0; 0; 0; 0; 0 ]
      ; Frame.data 0x0f0 [ 0xff; 0xff; 0xff; 0xff; 0xff; 0xff; 0xff ]
      ]
  in
  print_s [%message "" (ok : bool) ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    123 [de ad be ef]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 123 [de ad be ef]
    000 []
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 000 []
    7ff [ff]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 7ff [ff]
    555 [01 02 03 04 05 06 07 08]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 555 [01 02 03 04 05 06 07 08]
    321 remote, length 4
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 321 remote, length 4
    400 [00 00 00 00 00 00 00 00]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 400 [00 00 00 00 00 00 00 00]
    0f0 [ff ff ff ff ff ff ff]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 0f0 [ff ff ff ff ff ff ff]
    ((ok true) (threads_that_were_late ()))
    |}]
;;

let%expect_test "frames that are wrong are not acknowledged, and the next good one is" =
  let chip = model_chip () in
  let program = start chip ~bit:100 in
  let ok =
    session
      chip
      program
      ~bit:100
      [ Frame.data 0x2aa [ 0x11; 0x22 ] ~wrong_crc:true
      ; Frame.data 0x2aa [ 0x11; 0x22 ]
      ; Frame.data 0x010 [ 0x00; 0x33 ] ~missing_stuff_bit:true
      ; Frame.data 0x010 [ 0x00; 0x33 ]
      ; Frame.extended 0x155 [ 0x44 ]
      ; Frame.data 0x155 [ 0x44 ]
      ]
  in
  print_s [%message "" (ok : bool) ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    2aa [11 22], sent with a wrong CRC
        not acknowledged, bus left alone; counted as an error
    2aa [11 22]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 2aa [11 22]
    010 [00 33], sent with a stuff bit missing
        not acknowledged, bus left alone; counted as an error
    010 [00 33]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 010 [00 33]
    extended 155 [44]
        not acknowledged, bus left alone; not kept
    155 [44]
        acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 155 [44]
    ((ok true) (threads_that_were_late ()))
    |}]
;;

let random_frames ~seed n =
  let random = Random.State.make [| seed |] in
  List.map (List.range 0 n) ~f:(fun _ ->
    let byte () =
      match Random.State.int random 3 with
      | 0 -> 0x00
      | 1 -> 0xff
      | _ -> Random.State.int random 256
    in
    let length = Random.State.int random 9 in
    Frame.data (Random.State.int random 2048) (List.map (List.range 0 length) ~f:(fun _ -> byte ())))
;;

let%expect_test "a sender whose clock is off: forty frames each, half their bytes 00 or ff" =
  List.iter [ 98.5; 99.5; 100.5; 101.5 ] ~f:(fun bit_cycles ->
    let chip = model_chip () in
    let program = start chip ~bit:100 in
    let ok = session chip program ~bit:100 ~bit_cycles ~quiet:true (random_frames ~seed:1 40) in
    printf "a bit of %.1f cycles, the chip set for 100: %s\n" bit_cycles (if ok then "ok" else "NO"));
  [%expect {|
    a bit of 98.5 cycles, the chip set for 100: ok
    a bit of 99.5 cycles, the chip set for 100: ok
    a bit of 100.5 cycles, the chip set for 100: ok
    a bit of 101.5 cycles, the chip set for 100: ok
    |}]
;;

let%expect_test "how fast: the bit time against the thread's share of the slots" =
  printf "cycles in a bit     ";
  let bits = [ 400; 200; 100; 80; 60; 50; 48; 44; 40 ] in
  List.iter bits ~f:(printf "%5d");
  printf "\n";
  List.iter [ 8; 4; 2; 1 ] ~f:(fun every ->
    printf "one slot in %d       " every;
    List.iter bits ~f:(fun bit ->
      let chip = model_chip () in
      let program = start chip ~bit ~every in
      let ok = session chip program ~bit ~quiet:true (random_frames ~seed:2 20) in
      printf "%5s" (if ok then "ok" else "-"));
    printf "\n");
  [%expect {|
    cycles in a bit       400  200  100   80   60   50   48   44   40
    one slot in 8          ok   ok    -    -    -    -    -    -    -
    one slot in 4          ok   ok   ok   ok    -    -    -    -    -
    one slot in 2          ok   ok   ok   ok   ok   ok   ok   ok   ok
    one slot in 1          ok   ok   ok   ok   ok   ok   ok   ok   ok
    |}]
;;

(* {1 Sending} *)

(** A receiver built from the standard. It finds the start of a frame by itself, puts
    its clock right on every falling edge, takes out the stuff bits, checks the CRC and
    pulls the bus low for the acknowledge slot. *)
module Receiver = struct
  type t =
    { bit : float
    ; acknowledges : bool
    ; mutable cycle : int
    ; mutable was : bool (** the bus in the cycle before *)
    ; mutable quiet : int (** cycles the bus has been high *)
    ; mutable base : float (** where the frame under way started, if one is *)
    ; mutable receiving : bool
    ; mutable taken : int (** bits of it sampled so far, stuff bits and all *)
    ; mutable raw : bool list (** those bits, newest first *)
    ; mutable frame : bool list (** without the stuff bits, newest first *)
    ; mutable low_from : float (** it pulls the bus low between these *)
    ; mutable low_to : float
    ; heard : string Queue.t
    }

  let create ?(acknowledges = true) ~bit () =
    { bit
    ; acknowledges
    ; cycle = 0
    ; was = true
    ; quiet = 0
    ; base = 0.
    ; receiving = false
    ; taken = 0
    ; raw = []
    ; frame = []
    ; low_from = 0.
    ; low_to = 0.
    ; heard = Queue.create ()
    }
  ;;

  let value bits = List.fold bits ~init:0 ~f:(fun acc bit -> (2 * acc) + Bool.to_int bit)

  (** Called when a bit that is no stuff bit has been added to [t.frame]. *)
  let look t =
    let bits = List.rev t.frame in
    let n = List.length bits in
    if n >= 19
    then (
      let id = value (List.sub bits ~pos:1 ~len:11) in
      let remote = List.nth_exn bits 12 in
      let extended = List.nth_exn bits 13 in
      let length = value (List.sub bits ~pos:15 ~len:4) in
      let bytes = if remote then 0 else Int.min 8 length in
      let body = 19 + (8 * bytes) in
      if extended
      then (
        Queue.enqueue t.heard "an extended frame";
        t.receiving <- false)
      else if n = body + 15
      then (
        let data =
          List.map (List.range 0 bytes) ~f:(fun i ->
            value (List.sub bits ~pos:(19 + (8 * i)) ~len:8))
        in
        let crc_right =
          Frame.crc15 (List.sub bits ~pos:0 ~len:body) = value (List.sub bits ~pos:body ~len:15)
        in
        Queue.enqueue
          t.heard
          (sprintf
             "%03x %s%s"
             id
             (if remote then sprintf "remote, length %d" length else sprintf "[%s]" (hex data))
             (if crc_right then "" else ", CRC WRONG"));
        (* A stuff bit can follow the last bit of the CRC. *)
        let stuffed =
          match t.raw with
          | a :: b :: c :: d :: e :: _ ->
            Bool.equal a b && Bool.equal b c && Bool.equal c d && Bool.equal d e
          | _ -> false
        in
        let slot = t.base +. (Float.of_int (t.taken + 1 + Bool.to_int stuffed) *. t.bit) in
        if crc_right && t.acknowledges
        then (
          t.low_from <- slot;
          t.low_to <- slot +. t.bit);
        t.receiving <- false))
  ;;

  (** One cycle. [bus] is the bus now. Returns false to pull the bus low. *)
  let step t ~bus =
    let now = Float.of_int t.cycle in
    let fell = t.was && not bus in
    if t.receiving
    then (
      (if fell
       then (
         (* A falling edge is where a bit starts. *)
         let bits = Float.round_nearest ((now -. t.base) /. t.bit) in
         t.base <- now -. (bits *. t.bit));
       let sample = t.base +. ((Float.of_int t.taken +. 0.75) *. t.bit) in
       if Float.( >= ) now sample
       then (
         let stuff_bit =
           match t.raw with
           | a :: b :: c :: d :: e :: _ ->
             Bool.equal a b && Bool.equal b c && Bool.equal c d && Bool.equal d e
           | _ -> false
         in
         t.taken <- t.taken + 1;
         if stuff_bit && Bool.equal bus (List.hd_exn t.raw)
         then (
           Queue.enqueue t.heard "a frame with a stuff bit missing";
           t.receiving <- false)
         else (
           t.raw <- bus :: t.raw;
           if not stuff_bit
           then (
             t.frame <- bus :: t.frame;
             look t)))))
    else if fell && t.quiet >= Float.to_int (6.5 *. t.bit)
    then (
      t.receiving <- true;
      t.base <- now;
      t.taken <- 0;
      t.raw <- [];
      t.frame <- []);
    t.quiet <- (if bus then t.quiet + 1 else 0);
    t.was <- bus;
    t.cycle <- t.cycle + 1;
    not (Float.( >= ) now t.low_from && Float.( < ) now t.low_to)
  ;;
end

(** Another node that starts a frame in the very bit the chip does: it sends its start
    bit when it sees the chip's, and then sends its frame bit for bit with the chip's
    until one of the two sends high and sees low. *)
module Contender = struct
  type t =
    { bit : float
    ; bits : bool array (** the frame, the CRC delimiter, the slot, and the rest *)
    ; slot : int (** which of them is the acknowledge slot *)
    ; mutable cycle : int
    ; mutable was : bool
    ; mutable quiet : int
    ; mutable base : float option
    ; mutable gave_way_at : int option (** the bit at which it lost *)
    ; mutable acknowledged : bool
    ; mutable looked : int (** bits whose middle it has looked at *)
    }

  let create ~bit frame =
    let body = Frame.on_the_bus frame in
    { bit
    ; bits = Array.of_list (body @ List.init 11 ~f:(fun _ -> true))
    ; slot = List.length body + 1
    ; cycle = 0
    ; was = true
    ; quiet = 0
    ; base = None
    ; gave_way_at = None
    ; acknowledged = false
    ; looked = 0
    }
  ;;

  let step t ~bus =
    let now = Float.of_int t.cycle in
    let fell = t.was && not bus in
    if Option.is_none t.base && fell && t.quiet >= Float.to_int (6.5 *. t.bit) then t.base <- Some now;
    t.quiet <- (if bus then t.quiet + 1 else 0);
    t.was <- bus;
    t.cycle <- t.cycle + 1;
    match t.base with
    | None -> true
    | Some base ->
      let index = Float.to_int ((now -. base) /. t.bit) in
      if index >= Array.length t.bits
      then true
      else (
        let sending = Option.is_none t.gave_way_at in
        let level = (not sending) || t.bits.(index) in
        (* Three quarters through each bit it looks at the bus. *)
        if t.looked <= index && Float.( >= ) now (base +. ((Float.of_int index +. 0.75) *. t.bit))
        then (
          t.looked <- index + 1;
          if sending && index = t.slot
          then t.acknowledged <- not bus
          else if sending && level && not bus
          then t.gave_way_at <- Some index);
        level)
  ;;
end

(** Writes a frame into the chip's cells as the program wants it and starts the thread
    that sends. *)
let ask_to_send (chip : Chip.t) (program : Asm.Program.t) (frame : Frame.t) =
  let fields =
    [ (frame.id * 16) + 8; (frame.length * 0x200) + 0x100 + if frame.remote then 0x8000 else 0 ]
    @ List.map frame.data ~f:(fun byte -> (byte * 256) + 0x80)
    @ [ 0 ]
  in
  let fields = if List.length fields % 2 = 1 then fields @ [ 0 ] else fields in
  let at = Asm.Program.label_exn program "frame" in
  List.iteri (List.chunks_of fields ~length:2) ~f:(fun i pair ->
    match pair with
    | [ low; high ] -> chip.host_write ~addr:(Host.program ~addr:(at + i)) (low lor (high lsl 16))
    | _ -> assert false);
  chip.start_thread ~thread:1 ~pc:(Asm.Program.label_exn program "send")
;;

(** Runs the bus until the chip's sending thread has halted and the bus has been quiet
    for a while, or for [limit] bit times. Returns the cycles in which the chip pulled
    the bus low. *)
let run_bus ?(limit = 400) ?contender ?receiver ~bit (chip : Chip.t) =
  let quiet = ref 0 in
  let cycles = ref 0 in
  let bus = ref true in
  while
    !cycles < limit * bit && not ((Model.thread chip.model 1).halted && !quiet > 12 * bit)
  do
    let chip_lets_go = pin_bit (Model.pin_out chip.model) tx_pin in
    let contender_lets_go = Option.value_map contender ~default:true ~f:(Contender.step ~bus:!bus) in
    let receiver_lets_go = Option.value_map receiver ~default:true ~f:(Receiver.step ~bus:!bus) in
    bus := chip_lets_go && contender_lets_go && receiver_lets_go;
    chip.step ~pins:(Bool.to_int !bus lsl rx_pin);
    quiet := if !bus then !quiet + 1 else 0;
    incr cycles
  done
;;

let sender_state (chip : Chip.t) program =
  let tries = cell chip (2 * Asm.Program.label_exn program "tries") in
  sprintf
    "the chip's sender has %s; attempts so far that came to nothing: %d"
    (if (Model.thread chip.model 1).halted then "finished" else "not finished")
    tries
;;

let start_both ~bit chip =
  let program = start chip ~bit in
  (* The listener and the sender take turns: each can run as fast as a thread can. *)
  chip.set_slot_table (Array.init Params.num_slots ~f:(fun i -> i % 2));
  program
;;

let%expect_test "the chip sends frames; a receiver built from the standard hears them" =
  let chip = model_chip () in
  let bit = 100 in
  let program = start_both chip ~bit in
  let receiver = Receiver.create ~bit:100.7 () in
  List.iter
    [ Frame.data 0x123 [ 0xde; 0xad; 0xbe; 0xef ]
    ; Frame.data 0x000 []
    ; Frame.data 0x7ff [ 0xff; 0xff; 0xff; 0xff; 0xff; 0xff; 0xff; 0xff ]
    ; Frame.remote 0x321 ~length:4
    ; Frame.data 0x400 [ 0; 0; 0; 0; 0; 0; 0; 0 ]
    ]
    ~f:(fun frame ->
      ask_to_send chip program frame;
      run_bus chip ~bit ~receiver;
      printf "asked for %s\n    the receiver heard %s\n" (Frame.to_string frame)
        (String.concat ~sep:"; " (Queue.to_list receiver.heard));
      Queue.clear receiver.heard);
  print_endline (sender_state chip program);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    asked for 123 [de ad be ef]
        the receiver heard 123 [de ad be ef]
    asked for 000 []
        the receiver heard 000 []
    asked for 7ff [ff ff ff ff ff ff ff ff]
        the receiver heard 7ff [ff ff ff ff ff ff ff ff]
    asked for 321 remote, length 4
        the receiver heard 321 remote, length 4
    asked for 400 [00 00 00 00 00 00 00 00]
        the receiver heard 400 [00 00 00 00 00 00 00 00]
    the chip's sender has finished; attempts so far that came to nothing: 0
    (threads_that_were_late ())
    |}]
;;

let%expect_test "nobody else on the bus: the chip sends again and again, until somebody hears" =
  let chip = model_chip () in
  let bit = 100 in
  let program = start_both chip ~bit in
  ask_to_send chip program (Frame.data 0x155 [ 0x42 ]);
  run_bus chip ~bit ~limit:300;
  print_endline (sender_state chip program);
  let receiver = Receiver.create ~bit:100. () in
  run_bus chip ~bit ~receiver;
  printf "with a receiver: it heard %s\n" (String.concat ~sep:"; " (Queue.to_list receiver.heard));
  print_endline (sender_state chip program);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    the chip's sender has not finished; attempts so far that came to nothing: 5
    with a receiver: it heard 155 [42]
    the chip's sender has finished; attempts so far that came to nothing: 6
    (threads_that_were_late ())
    |}]
;;

(** The chip and another node start frames in the same bit. Prints who gave way, and
    what became of both frames. *)
let contest ?(bit = 100) ?(bit_cycles = Float.of_int bit) (chip : Chip.t) program ~ours ~theirs =
  let contender = Contender.create ~bit:bit_cycles theirs in
  let receiver = Receiver.create ~bit:bit_cycles () in
  let at = cell chip (2 * Asm.Program.label_exn program "put") in
  ask_to_send chip program ours;
  run_bus chip ~bit ~contender ~receiver;
  printf "the chip sends %s, another node %s\n" (Frame.to_string ours) (Frame.to_string theirs);
  (match contender.gave_way_at with
   | Some index -> printf "    the other node gave way at bit %d\n" index
   | None ->
     printf
       "    the other node sent its frame to the end, and it was %s\n"
       (if contender.acknowledged then "acknowledged" else "NOT ACKNOWLEDGED"));
  printf "    a third node heard: %s\n" (String.concat ~sep:"; " (Queue.to_list receiver.heard));
  if cell chip (2 * Asm.Program.label_exn program "put") <> at
  then printf "    the chip's host has %s\n" (record chip ~at);
  printf "    %s\n" (sender_state chip program)
;;

let%expect_test "two nodes start in the same bit: the lower identifier goes first" =
  let chip = model_chip () in
  let program = start_both chip ~bit:100 in
  contest chip program ~ours:(Frame.data 0x345 [ 0x11 ]) ~theirs:(Frame.data 0x344 [ 0x22; 0x33 ]);
  contest chip program ~ours:(Frame.data 0x0ff [ 0x44 ]) ~theirs:(Frame.data 0x100 [ 0x55 ]);
  contest chip program ~ours:(Frame.data 0x2aa [ 0x66 ]) ~theirs:(Frame.remote 0x2aa ~length:1);
  contest
    chip
    program
    ~bit_cycles:101.
    ~ours:(Frame.data 0x7ff [ 0x77 ])
    ~theirs:(Frame.data 0x7fe [ 0x88 ]);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    the chip sends 345 [11], another node 344 [22 33]
        the other node sent its frame to the end, and it was acknowledged
        a third node heard: 344 [22 33]; 345 [11]
        the chip's host has 344 [22 33]
        the chip's sender has finished; attempts so far that came to nothing: 1
    the chip sends 0ff [44], another node 100 [55]
        the other node gave way at bit 3
        a third node heard: 0ff [44]
        the chip's sender has finished; attempts so far that came to nothing: 1
    the chip sends 2aa [66], another node 2aa remote, length 1
        the other node gave way at bit 12
        a third node heard: 2aa [66]
        the chip's sender has finished; attempts so far that came to nothing: 1
    the chip sends 7ff [77], another node 7fe [88]
        the other node sent its frame to the end, and it was acknowledged
        a third node heard: 7fe [88]; 7ff [77]
        the chip's host has 7fe [88]
        the chip's sender has finished; attempts so far that came to nothing: 2
    (threads_that_were_late ())
    |}]
;;

let%expect_test "how fast the chip can send, the two threads taking turns" =
  List.iter [ 200; 100; 80; 60; 50; 40 ] ~f:(fun bit ->
    let chip = model_chip () in
    let program = start_both chip ~bit in
    let receiver = Receiver.create ~bit:(Float.of_int bit *. 1.004) () in
    let frames = random_frames ~seed:3 12 in
    List.iter frames ~f:(fun frame ->
      ask_to_send chip program frame;
      run_bus chip ~bit ~receiver);
    let heard = Queue.to_list receiver.heard in
    let ok =
      List.equal String.equal heard (List.map frames ~f:Frame.to_string)
      && List.is_empty (overruns chip.model)
      && cell chip (2 * Asm.Program.label_exn program "tries") = 0
    in
    printf "%3d cycles in a bit: %s\n" bit (if ok then "ok" else "no"));
  [%expect {|
    200 cycles in a bit: ok
    100 cycles in a bit: ok
     80 cycles in a bit: ok
     60 cycles in a bit: no
     50 cycles in a bit: no
     40 cycles in a bit: no
    |}]
;;
