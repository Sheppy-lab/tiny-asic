(* The logic analyser, [logic_analyser.s]: the test moves eight pins, pulls a trigger
   pin at a moment of its choosing, and then compares the ring with what the pins
   were. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let trigger_pin = 11 (* ui3 *)

(** What the eight pins are in each cycle: a new number, as good as random, every
    [step] cycles. *)
let pins_at ~step cycle =
  let h = ((cycle / step) + 1) * 0x9E3779B1 in
  ((h lxor (h lsr 15)) * 0x85EBCA6B) lsr 13 land 0xff
;;

let take_turns = Array.init Params.num_slots ~f:(fun i -> i % 2)

let start ?(slots = take_turns) ~rate (chip : Chip.t) =
  let program = program "logic_analyser.s" in
  chip.load program;
  chip.configure_clock ~clock:0 ~period:rate Cfg.Clock_ctrl.default;
  chip.configure_clock
    ~clock:1
    ~period:1
    { Cfg.Clock_ctrl.default with source = Edges; polarity = Rising; pin = trigger_pin };
  chip.set_slot_table slots;
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "watch");
  program
;;

type capture =
  { ready : bool
  ; samples : int list (** oldest first *)
  ; at_mark : bool (** the sampler was stopped between its two stores *)
  }

(** Runs a capture: the trigger comes in cycle [trigger_at], and [after] samples are
    wanted after it. *)
let capture ?slots ?(step = 23) ~rate ~trigger_at ~after (chip : Chip.t) =
  let program = start ?slots chip ~rate in
  chip.host_write ~addr:(Host.fifo ~thread:0) after;
  let cycle = ref 0 in
  (* The watcher halts when it has told the host. *)
  while
    (not (Model.thread chip.model 0).halted)
    && !cycle < trigger_at + ((after + 20) * rate) + 2000
  do
    let trigger = Bool.to_int (!cycle >= trigger_at) lsl trigger_pin in
    chip.step ~pins:(pins_at ~step !cycle lor trigger);
    incr cycle
  done;
  let ready = chip.pop ~thread:0 in
  (* What the host does next: where the sampler stopped, the place, the ring. *)
  let cell n = Test_can.cell chip n in
  let ring = 2 * Asm.Program.label_exn program "ring" in
  let place = cell (2 * Asm.Program.label_exn program "place") - ring in
  let stopped_at = Model.host_read chip.model ~addr:(Host.thread_ctrl ~thread:1) land 0x3ff in
  let at_mark = stopped_at = Asm.Program.label_exn program "mark" in
  let oldest = if at_mark then place + 1 else place in
  let cells = List.map (List.range 0 128) ~f:(fun i -> cell (ring + ((oldest + i) % 128))) in
  { ready = Option.is_some ready
  ; samples = List.concat_map cells ~f:(fun c -> [ c land 0xff; c lsr 8 ])
  ; at_mark
  }
;;

(** Looks for the cycle the newest sample was taken in, checks every sample against the
    pins [rate] cycles apart before it, and returns how many samples were taken after
    the trigger. *)
let samples_after ~step ~rate ~trigger_at samples =
  let n = List.length samples in
  let fits last =
    List.for_alli samples ~f:(fun i sample ->
      let at = last - ((n - 1 - i) * rate) in
      at >= 0 && sample = pins_at ~step at)
  in
  match List.filter (List.range trigger_at (trigger_at + (400 * rate))) ~f:fits with
  | [ last ] -> Some (((last - trigger_at - 1) / rate) + 1)
  | _ -> None
;;

let%expect_test "a trigger in the middle: what the pins did before and after" =
  List.iter [ 16, 100; 16, 30; 40, 200; 250, 127; 12, 64; 8, 251 ] ~f:(fun (rate, after) ->
    let chip = Chip.of_model (Model.create ()) in
    let step = 23 in
    let trigger_at = (300 * rate) + 5 in
    let c = capture chip ~step ~rate ~trigger_at ~after in
    printf
      "a sample every %3d cycles, %3d wanted after the trigger: %s%s\n"
      rate
      after
      (if c.ready then "" else "NOT READY ")
      (match samples_after ~step ~rate ~trigger_at c.samples with
       | None -> "THE SAMPLES ARE NOT WHAT THE PINS WERE"
       | Some n ->
         sprintf
           "all 256 samples are the pins as they were: %d before the trigger, %d after"
           (256 - n)
           n);
    print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)]);
  [%expect {|
    a sample every  16 cycles, 100 wanted after the trigger: all 256 samples are the pins as they were: 155 before the trigger, 101 after
    (threads_that_were_late ())
    a sample every  16 cycles,  30 wanted after the trigger: all 256 samples are the pins as they were: 225 before the trigger, 31 after
    (threads_that_were_late ())
    a sample every  40 cycles, 200 wanted after the trigger: all 256 samples are the pins as they were: 55 before the trigger, 201 after
    (threads_that_were_late ())
    a sample every 250 cycles, 127 wanted after the trigger: all 256 samples are the pins as they were: 127 before the trigger, 129 after
    (threads_that_were_late ())
    a sample every  12 cycles,  64 wanted after the trigger: all 256 samples are the pins as they were: 190 before the trigger, 66 after
    (threads_that_were_late ())
    a sample every   8 cycles, 251 wanted after the trigger: all 256 samples are the pins as they were: 3 before the trigger, 253 after
    (threads_that_were_late ())
    |}]
;;

let%expect_test "the trigger at every moment of the sampler's loop, three ways to share the slots" =
  let sweep name slots rates =
    let good = ref 0 in
    let at_mark = ref 0 in
    let counts = Hashtbl.create (module Int) in
    let total = ref 0 in
    List.iter rates ~f:(fun rate ->
      List.iter [ 40; 41 ] ~f:(fun after ->
        for offset = 0 to (2 * rate) - 1 do
          let chip = Chip.of_model (Model.create ()) in
          let trigger_at = (300 * rate) + offset in
          let c = capture chip ~slots ~step:17 ~rate ~trigger_at ~after in
          incr total;
          if c.at_mark then incr at_mark;
          match samples_after ~step:17 ~rate ~trigger_at c.samples with
          | Some n when c.ready && List.is_empty (overruns chip.model) ->
            incr good;
            Hashtbl.incr counts (n - after)
          | _ -> ()
        done));
    printf "%s: %d captures, %d with all 256 samples right\n" name !total !good;
    printf "    stopped between the sampler's two stores: %d\n" !at_mark;
    Hashtbl.to_alist counts
    |> List.sort ~compare:[%compare: int * int]
    |> List.iter ~f:(fun (extra, n) ->
      printf "    %d more after the trigger than were asked for: %d captures\n" extra n)
  in
  sweep "taking turns" take_turns [ 12; 13; 16; 21 ];
  sweep
    "a slot in eight each"
    (Array.init Params.num_slots ~f:(fun i -> i % 8))
    [ 41; 48; 50 ];
  sweep
    "three slots to the watcher for each of the sampler's"
    (Array.init Params.num_slots ~f:(fun i -> if i % 4 = 3 then 1 else 0))
    [ 24; 29; 33 ];
  [%expect {|
    taking turns: 248 captures, 248 with all 256 samples right
        stopped between the sampler's two stores: 0
        0 more after the trigger than were asked for: 42 captures
        1 more after the trigger than were asked for: 124 captures
        2 more after the trigger than were asked for: 82 captures
    a slot in eight each: 556 captures, 556 with all 256 samples right
        stopped between the sampler's two stores: 0
        0 more after the trigger than were asked for: 278 captures
        1 more after the trigger than were asked for: 278 captures
    three slots to the watcher for each of the sampler's: 344 captures, 344 with all 256 samples right
        stopped between the sampler's two stores: 0
        0 more after the trigger than were asked for: 172 captures
        1 more after the trigger than were asked for: 172 captures
    |}]
;;
