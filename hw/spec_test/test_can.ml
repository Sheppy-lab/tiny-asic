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
