(* The VGA example, vga.s, seen by a model of a monitor: it finds the two sync signals on
   the pins, checks their timing against the numbers of the 640 by 480, 60 Hz mode, and
   shows the picture that the three colour pins draw between them. *)

open! Core
open Spec

(* In cycles of a 50 MHz clock, two to a pixel. *)
let line = 2 * 800
let line_sync = 2 * 96
let picture_starts = 2 * (96 + 48)
let picture_width = 2 * 640

(* In lines. *)
let frame = 525
let frame_sync = 2
let picture_from = 2 + 33
let picture_lines = 480

(* Pins of the bidirectional port. *)
let hs pins = Harness.pin_bit pins 7
let vs pins = Harness.pin_bit pins 3
let rgb pins = pins land 7
let colour_char rgb = ".RGYBMCW".[rgb]

let falls trace ~f =
  List.filter
    (List.range 1 (Array.length trace))
    ~f:(fun i -> f trace.(i - 1) && not (f trace.(i)))
;;

let rises trace ~f = falls trace ~f:(fun pins -> not (f pins))

let%expect_test "a picture on a VGA monitor" =
  let model = Model.create () in
  Harness.load model (Harness.program "vga.s");
  Model.configure_clock model ~clock:0 ~period:16 Cfg.Clock_ctrl.default;
  (* Every second slot for the picture; the others are free for other threads. *)
  Model.set_slot_table model (Array.init Params.num_slots ~f:(fun slot -> slot % 2));
  Model.start_thread model ~thread:0 ~pc:0;
  (* Three frames. The first has no start to see: the pins are all low after reset. *)
  let trace = Harness.run model ~cycles:(((3 * frame) + 3) * line) ~pins:(fun () -> 0) in
  (* The line sync: a pulse of the right length, every line, always. *)
  let line_starts = falls trace ~f:hs in
  let distances list =
    List.map2_exn (List.drop_last_exn list) (List.tl_exn list) ~f:(fun a b -> b - a)
  in
  let all_are list n = List.for_all list ~f:(( = ) n) in
  let line_ends = List.filter (rises trace ~f:hs) ~f:(fun i -> i > List.hd_exn line_starts) in
  print_s
    [%message
      "line sync"
        ~every_1600_cycles:(all_are (distances line_starts) line : bool)
        ~low_for_192_cycles:
          (List.for_all2_exn
             (List.take line_starts (List.length line_ends))
             line_ends
             ~f:(fun fall rise -> rise - fall = line_sync)
           : bool)];
  (* The frame sync: two lines long, every 525 lines, changing where a line starts. *)
  let frame_starts = falls trace ~f:vs in
  let frame_sync_ends =
    List.filter (rises trace ~f:vs) ~f:(fun i -> i > List.hd_exn frame_starts)
  in
  print_s
    [%message
      "frame sync"
        ~frames_seen:(List.length frame_starts : int)
        ~every_525_lines:(all_are (distances frame_starts) (frame * line) : bool)
        ~low_for_2_lines:
          (List.for_all2_exn
             (List.take frame_starts (List.length frame_sync_ends))
             frame_sync_ends
             ~f:(fun fall rise -> rise - fall = frame_sync * line)
           : bool)
        ~starts_with_a_line:
          (List.for_all frame_starts ~f:(List.mem line_starts ~equal:Int.equal) : bool)
        ~frames_a_second:(sprintf "%.2f" (50e6 /. Float.of_int (frame * line)))];
  (* One frame, a line at a time. *)
  let start = List.hd_exn frame_starts in
  let lines =
    List.init frame ~f:(fun n ->
      Array.sub trace ~pos:(start + (n * line)) ~len:line |> Array.map ~f:rgb)
  in
  let dark pixels = Array.for_all pixels ~f:(( = ) 0) in
  let outside_the_picture_is_dark =
    List.for_alli lines ~f:(fun n pixels ->
      if n < picture_from || n >= picture_from + picture_lines
      then dark pixels
      else
        dark (Array.sub pixels ~pos:0 ~len:picture_starts)
        && dark (Array.subo pixels ~pos:(picture_starts + picture_width)))
  in
  print_s [%message "" (outside_the_picture_is_dark : bool)];
  (* The picture, in blocks of 8 pixels. Lines that are the same are shown once. *)
  let picture =
    List.sub lines ~pos:picture_from ~len:picture_lines
    |> List.map ~f:(fun pixels ->
      String.init 80 ~f:(fun block ->
        let colours = Array.sub pixels ~pos:(picture_starts + (16 * block)) ~len:16 in
        if Array.for_all colours ~f:(( = ) colours.(0))
        then colour_char colours.(0)
        else '?'))
  in
  List.group picture ~break:String.( <> )
  |> List.iter ~f:(fun same -> printf "%3d  %s\n" (List.length same) (List.hd_exn same));
  let status = Model.thread_status (Model.thread model 0) in
  print_s [%message "" ~late:(status.overrun : bool)];
  [%expect {|
    ("line sync" (every_1600_cycles true) (low_for_192_cycles true))
    ("frame sync" (frames_seen 3) (every_525_lines true) (low_for_2_lines true)
     (starts_with_a_line true) (frames_a_second 59.52))
    (outside_the_picture_is_dark true)
     32  ................................................................................
     16  .G...G.GGGGG.G.....G......GGG..............G...G..GGG..GGGG..G.....GGGG....G....
     32  .G...G.G.....G.....G.....G...G.............G...G.G...G.G...G.G.....G...G...G....
     16  .GGGGG.GGGG..G.....G.....G...G.............G.G.G.G...G.GGGG..G.....G...G...G....
     16  .G...G.G.....G.....G.....G...G...GG........G.G.G.G...G.G.G...G.....G...G...G....
     16  .G...G.G.....G.....G.....G...G...G.........GG.GG.G...G.G..G..G.....G...G........
     16  .G...G.GGGGG.GGGGG.GGGGG..GGG...G..........G...G..GGG..G...G.GGGGG.GGGG....G....
     32  ................................................................................
    304  WWWWWWWWWWYYYYYYYYYYCCCCCCCCCCGGGGGGGGGGMMMMMMMMMMRRRRRRRRRRBBBBBBBBBB..........
    (late false)
    |}]
;;
