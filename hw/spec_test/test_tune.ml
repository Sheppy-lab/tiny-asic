(* The tune, [tune.s]: the test listens to the loudspeaker's pin and writes down each
   note's pitch, from the time between its edges, and how long it lasted. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let speaker = 7 (* uio7 *)

let names =
  [ 523.251, "C5"; 587.330, "D5"; 659.255, "E5"; 698.456, "F5"; 783.991, "G5" ]
;;

(** The name of the note nearest [hz], and how far off it is in cents: hundredths of
    the step between two keys of a piano. *)
let name hz =
  let cents f = 1200. *. Float.log2 (hz /. f) in
  let f, name =
    List.min_elt names ~compare:(fun (a, _) (b, _) ->
      Float.compare (Float.abs (cents a)) (Float.abs (cents b)))
    |> Option.value_exn
  in
  sprintf "%s, %.1f cents off" name (Float.abs (cents f))
;;

(** Runs the tune with a tick of [beat] cycles and returns its notes: pitch in Hz from
    the edges of the pin, and how many ticks the pin was driven for. *)
let listen ~beat ~cycles (chip : Chip.t) =
  let program = program "tune.s" in
  chip.load program;
  chip.configure_clock ~clock:0 ~period:1 Cfg.Clock_ctrl.default;
  chip.configure_clock ~clock:1 ~period:beat Cfg.Clock_ctrl.default;
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "play");
  let notes = ref [] in
  let edges = ref [] in
  let was = ref false in
  let driven = ref false in
  let since = ref 0 in
  let close cycle =
    (match List.rev !edges with
     | first :: _ :: _ as all ->
       let last = List.last_exn all in
       let half = Float.of_int (last - first) /. Float.of_int (List.length all - 1) in
       notes := (50e6 /. (2. *. half), Float.of_int (cycle - !since) /. Float.of_int beat) :: !notes
     | _ -> ());
    edges := []
  in
  for cycle = 0 to cycles - 1 do
    chip.step ~pins:0;
    let now_driven = pin_bit (Model.pin_oe chip.model) speaker in
    let level = pin_bit (Model.pin_out chip.model) speaker in
    if !driven && not now_driven then close cycle;
    if now_driven && not !driven then since := cycle;
    if now_driven && Bool.( <> ) level !was then edges := cycle :: !edges;
    was := level;
    driven := now_driven
  done;
  List.rev !notes
;;

let%expect_test "the tune, as heard on the pin" =
  let chip = Chip.of_model (Model.create ()) in
  (* A hundredth of the real tick, so that the test is short: the notes are as high as
     they will be, and a hundredth as long. *)
  let beat = 625 in
  let notes = listen chip ~beat ~cycles:(6450 * beat) in
  List.iter notes ~f:(fun (hz, ticks) ->
    printf "%6.1f Hz  %-18s for %3.0f ticks\n" hz (name hz) ticks);
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
     659.2 Hz  E5, 0.0 cents off  for 380 ticks
     659.2 Hz  E5, 0.0 cents off  for 380 ticks
     698.5 Hz  F5, 0.0 cents off  for 380 ticks
     784.0 Hz  G5, 0.0 cents off  for 380 ticks
     784.0 Hz  G5, 0.0 cents off  for 380 ticks
     698.5 Hz  F5, 0.0 cents off  for 380 ticks
     659.2 Hz  E5, 0.0 cents off  for 380 ticks
     587.3 Hz  D5, 0.0 cents off  for 380 ticks
     523.3 Hz  C5, 0.0 cents off  for 380 ticks
     523.3 Hz  C5, 0.0 cents off  for 380 ticks
     587.3 Hz  D5, 0.0 cents off  for 380 ticks
     659.2 Hz  E5, 0.0 cents off  for 380 ticks
     659.2 Hz  E5, 0.0 cents off  for 580 ticks
     587.3 Hz  D5, 0.0 cents off  for 180 ticks
     587.3 Hz  D5, 0.0 cents off  for 780 ticks
    (threads_that_were_late ())
    |}]
;;
