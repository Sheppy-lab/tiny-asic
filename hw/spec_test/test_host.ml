(* What a thread and the host can find out about the FIFOs between them, and the
   registers that change pins at once. On the reference model. *)

open! Core
open Spec
open Harness

let system = Cfg.Clock_ctrl.default

(** Thread 0 gets every slot: it executes an instruction every other cycle. *)
let every_slot = Array.create ~len:Params.num_slots 0

(** Thread 0 runs [source], on a clock that ticks every 100 cycles. *)
let start source =
  let model = Model.create () in
  load model (Asm.assemble_exn source);
  Model.set_slot_table model every_slot;
  Model.configure_clock model ~clock:0 ~period:100 system;
  Model.start_thread model ~thread:0 ~pc:0;
  model
;;

let idle model ~cycles = run model ~cycles ~pins:(fun () -> 0)
let read model addr = Model.step_host model ~pins:0 ~host:(Some (Read { addr }))

(** One cycle in which the host writes. Returns the output pins after it, like [idle]. *)
let write model addr data =
  ignore (Model.step_host model ~pins:0 ~host:(Some (Write { addr; data })) : int);
  [| Model.pin_out model |]
;;

let write_ model addr data = ignore (write model addr data : int array)

let changes trace ~pin =
  let levels = levels trace ~pin in
  List.filter (List.range 1 (Array.length levels)) ~f:(fun i ->
    not (Bool.equal levels.(i) levels.(i - 1)))
;;

let intervals cycles =
  match cycles with
  | [] -> []
  | first :: rest ->
    List.folding_map rest ~init:first ~f:(fun previous cycle -> cycle, cycle - previous)
;;

(** Cycles between the changes of a pin, leaving out the first, which depends on how the
    thread started. *)
let steady trace ~pin =
  List.drop (intervals (changes trace ~pin)) 1 |> List.dedup_and_sort ~compare:Int.compare
;;

let take_all model ~thread =
  let rec take () =
    match Model.host_pop model ~thread with
    | Some word -> word :: take ()
    | None -> []
  in
  take ()
;;

let%expect_test "jpull: a thread can do something else while the host has sent nothing" =
  let model =
    start
      {|
loop:   jpull got                 ; has the host sent a word?
        set   uio0, t   for 1     ; no: keep the line going
        jmp   loop
got:    pull  x                   ; yes: send it back, plus one
        add   x, 1
        push  x
        jmp   loop
|}
  in
  let before = idle model ~cycles:1000 in
  List.iter [ 10; 20; 30 ] ~f:(fun word -> assert (Model.host_push model ~thread:0 word));
  let after = idle model ~cycles:1000 in
  print_s
    [%message
      ""
        ~sent_back:(take_all model ~thread:0 : int list)
        ~cycles_between_changes_before:(steady before ~pin:0 : int list)
        ~and_after:(steady after ~pin:0 : int list)
        ~late:(overruns model : int list)];
  [%expect {|
    ((sent_back (11 21 31)) (cycles_between_changes_before (100))
     (and_after (100)) (late ()))
    |}]
;;

let%expect_test "jnpush: a thread can drop a word instead of waiting for the host" =
  let model =
    start
      {|
        li    x, 0
loop:   add   x, 1                ; x counts the ticks
        jnpush skip               ; no room: the host misses this one
        push  x
skip:   set   uio0, t   for 1
        jmp   loop
|}
  in
  (* The host reads nothing for 10 ticks. The FIFO holds 4 words; a plain push would stop
     the thread, and its pin, at the fifth. *)
  let trace = idle model ~cycles:1000 in
  let first = take_all model ~thread:0 in
  let (_ : int array) = idle model ~cycles:300 in
  let later = take_all model ~thread:0 in
  print_s
    [%message
      ""
        (first : int list)
        (later : int list)
        ~cycles_between_changes:(steady trace ~pin:0 : int list)
        ~late:(overruns model : int list)];
  [%expect {|
    ((first (1 2 3 4)) (later (12 13 14)) (cycles_between_changes (100))
     (late ()))
    |}]
;;

let%expect_test "the host can see how full each FIFO is, and whether it has lost a word" =
  let model =
    start {|
        li    x, 7
        push  x
        push  x
        push  x
        halt
|}
  in
  let (_ : int array) = idle model ~cycles:50 in
  (* Thread 2 is not running, so nothing takes what the host sends it. *)
  List.iter (List.range 1 7) ~f:(fun word -> write_ model (Host.fifo ~thread:2) word);
  let show () =
    let level register ~thread = Host.Fifo_levels.count (read model register) ~thread in
    let waiting_from_thread_0 = level Host.fifo_levels_to_host ~thread:0 in
    let waiting_for_thread_2 = level Host.fifo_levels_from_host ~thread:2 in
    let lost = sprintf "%02x" (read model Host.fifo_lost) in
    let lost_read_again = sprintf "%02x" (read model Host.fifo_lost) in
    print_s
      [%message
        ""
          (waiting_from_thread_0 : int)
          (waiting_for_thread_2 : int)
          (lost : string)
          (lost_read_again : string)]
  in
  show ();
  [%expect {|
    ((waiting_from_thread_0 3) (waiting_for_thread_2 4) (lost 04)
     (lost_read_again 00))
    |}];
  (* Emptying thread 2's FIFOs does not start it, and does not touch thread 0. *)
  write_ model (Host.thread_ctrl ~thread:2) (Host.Thread_ctrl.to_int Host.Thread_ctrl.flush_only);
  show ();
  print_s
    [%sexp
      (Host.Thread_status.of_int (read model (Host.thread_ctrl ~thread:2)) : Host.Thread_status.t)];
  [%expect {|
    ((waiting_from_thread_0 3) (waiting_for_thread_2 0) (lost 00)
     (lost_read_again 00))
    ((enabled false) (halted false) (fault false) (overrun false) (sealed false)
     (armed false) (pc 0))
    |}]
;;

let%expect_test "the host can empty a running thread's FIFOs without restarting it" =
  let model =
    start
      {|
        li    x, 0
loop:   add   x, 1
        jnpush skip
        push  x
skip:   set   uio0, t   for 1
        jmp   loop
|}
  in
  let before = idle model ~cycles:1000 in
  let during =
    write model (Host.thread_ctrl ~thread:0) (Host.Thread_ctrl.to_int Host.Thread_ctrl.flush_only)
  in
  let after = idle model ~cycles:250 in
  (* The count went on: the words after the flush are the 11th tick's and later. *)
  print_s
    [%message
      ""
        ~words_after_the_flush:(take_all model ~thread:0 : int list)
        ~cycles_between_changes:(steady (Array.concat [ before; during; after ]) ~pin:0 : int list)];
  [%expect {| ((words_after_the_flush (12 13 14)) (cycles_between_changes (100))) |}]
;;

let%expect_test "pin registers: levels and directions changed at once" =
  let model = Model.create () in
  let pins () = sprintf "out %04x driven %02x" (Model.pin_out model) (Model.pin_oe model) in
  (* Every output is low after reset. An idle-high line, such as a chip select on uo4,
     can be put right before any thread runs. *)
  write_ model Cfg.out_set (1 lsl 12);
  print_endline (pins ());
  [%expect {| out 1000 driven 00 |}];
  (* A thread can use the registers too: four pins in one instruction, at once. *)
  load
    model
    (Asm.assemble_exn
       {|
        li    x, 0x000f
        cfgw  drive_set, x
        li    x, 0x0005
        cfgw  out_set, x
        cfgr  y, out_set
        push  y
        halt
|});
  Model.set_slot_table model every_slot;
  Model.start_thread model ~thread:0 ~pc:0;
  let (_ : int array) = idle model ~cycles:30 in
  print_endline (pins ());
  printf "the thread read %04x\n" (Option.value_exn (Model.host_pop model ~thread:0));
  [%expect {|
    out 1005 driven 0f
    the thread read 1005
    |}];
  (* A thread that has stopped leaves its pins as they were. The host can let go of
     them. *)
  write_ model Cfg.drive_clear 0xff;
  write_ model Cfg.out_clear 0xffff;
  print_endline (pins ());
  [%expect {| out 0000 driven 00 |}]
;;

let%expect_test "a write to the pin registers wins over a timed change in the same cycle" =
  let source = {|
loop:   set   uio0, 1   for 1
        set   uio0, 0   for 1
        jmp   loop
|} in
  let rises trace = List.filter (changes trace ~pin:0) ~f:(fun cycle -> pin_bit trace.(cycle) 0) in
  (* The pin rises every 200 cycles. *)
  let undisturbed = rises (idle (start source) ~cycles:700) in
  print_s [%message "" (undisturbed : int list)];
  [%expect {| (undisturbed (1 199 399 599)) |}];
  (* The host clears the pin in the very cycle of the third rise: that rise is lost. *)
  let model = start source in
  let third = List.nth_exn undisturbed 2 in
  let before = idle model ~cycles:third in
  let during = write model Cfg.out_clear 1 in
  let after = idle model ~cycles:(700 - third - 1) in
  print_s [%message "" ~with_the_write:(rises (Array.concat [ before; during; after ]) : int list)];
  [%expect {| (with_the_write (1 199 599)) |}]
;;
