(* The timing rules of the machine, one small example each. These are the promises a
   program can rely on, so each is pinned down here on the reference model. *)

open! Core
open Spec
open Harness

let system = Cfg.Clock_ctrl.default
let ui pin = 8 + pin

(** Thread 0 gets every slot: it executes an instruction every other cycle. *)
let every_slot = Array.create ~len:Params.num_slots 0

(** Thread 0 gets one slot in sixteen. The other slots go to a thread that is stopped. *)
let one_slot_in_sixteen = Array.init Params.num_slots ~f:(fun slot -> if slot = 0 then 0 else 7)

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

let start ?(slots = every_slot) ?(clock_period = 10) source =
  let model = Model.create () in
  load model (Asm.assemble_exn source);
  Model.set_slot_table model slots;
  Model.configure_clock model ~clock:0 ~period:clock_period system;
  Model.start_thread model ~thread:0 ~pc:0;
  model
;;

let toggle =
  {|
        use   c0, restart         ; the clock starts counting when the first change lands
loop:   set   uio0, t    for 10
        jmp   loop
|}
;;

let%expect_test "pin changes land on the deadline, however rarely the thread runs" =
  let run slots =
    let model = start ~slots toggle in
    let trace = run model ~cycles:1000 ~pins:(fun () -> 0) in
    print_s
      [%message
        ""
          ~cycles_between_changes:(intervals (changes trace ~pin:0) : int list)
          ~late:(overruns model : int list)]
  in
  (* A tick is 10 cycles, so the pin should change every 100 cycles. *)
  run every_slot;
  [%expect {| ((cycles_between_changes (100 100 100 100 100 100 100 100 100)) (late ())) |}];
  run one_slot_in_sixteen;
  [%expect {| ((cycles_between_changes (100 100 100 100 100 100 100 100 100)) (late ())) |}]
;;

let%expect_test "a thread that cannot keep up is marked late, and its changes land when it gets there"
  =
  let run slots =
    (* A tick is one cycle now, so the program asks for a change every 10 cycles. *)
    let model = start ~slots ~clock_period:1 toggle in
    let trace = run model ~cycles:200 ~pins:(fun () -> 0) in
    print_s
      [%message
        ""
          ~cycles_between_changes:(intervals (changes trace ~pin:0) : int list)
          ~late:(overruns model : int list)]
  in
  (* Two instructions take 4 cycles with every slot: in time. *)
  run every_slot;
  [%expect {|
    ((cycles_between_changes
      (10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10 10))
     (late ()))
    |}];
  (* With one slot in sixteen they take 32 cycles: never in time. *)
  run one_slot_in_sixteen;
  [%expect {| ((cycles_between_changes (32 32 32 32 32)) (late (0))) |}]
;;

let%expect_test "a thread that gets there in the very cycle of its deadline is on time" =
  (* A tick is one cycle. With every slot, the two instructions of the loop take 4 cycles,
     so a duration of 4 is the shortest the thread can keep: it then finishes each instant
     in the cycle of its deadline, never earlier. *)
  let run duration =
    let source = String.substr_replace_all toggle ~pattern:"for 10" ~with_:[%string "for %{duration#Int}"] in
    let model = start ~clock_period:1 source in
    let trace = run model ~cycles:200 ~pins:(fun () -> 0) in
    print_s
      [%message
        ""
          (duration : int)
          ~cycles_between_changes:
            (List.dedup_and_sort ~compare:Int.compare (intervals (changes trace ~pin:0)) : int list)
          ~late:(overruns model : int list)]
  in
  run 5;
  [%expect {| ((duration 5) (cycles_between_changes (5)) (late ())) |}];
  run 4;
  [%expect {| ((duration 4) (cycles_between_changes (4)) (late ())) |}];
  (* One cycle fewer cannot be kept: the changes come every 4 cycles, and the thread is
     marked late. *)
  run 3;
  [%expect {| ((duration 3) (cycles_between_changes (4)) (late (0))) |}]
;;

let%expect_test "an input is read as it was on the deadline, not when the instruction runs" =
  let source =
    {|
        rebase
        nop              for 5
        set   uio1, 1             ; lands on the deadline
        in    ui0, 1              ; reads ui0 as it was on that same deadline
        push  isr
        halt
|}
  in
  (* The input falls on cycle [fall]. Returns the cycle on which uio1 rose and whether the
     program saw the input high. *)
  let run ~slots ~fall =
    let model = start ~slots source in
    let cycle = ref 0 in
    let trace =
      run model ~cycles:200 ~pins:(fun () ->
        let high = !cycle < fall in
        incr cycle;
        Bool.to_int high lsl ui 0)
    in
    let rose = List.hd_exn (changes trace ~pin:1) in
    let saw_high = Option.value_exn (Model.host_pop model ~thread:0) <> 0 in
    rose, saw_high
  in
  let report slots =
    let rose, _ = run ~slots ~fall:0 in
    (* The earliest fall that the program does not see. *)
    let first_unseen =
      List.find_exn (List.range 0 200) ~f:(fun fall -> snd (run ~slots ~fall))
    in
    assert (
      List.for_all (List.range 0 200) ~f:(fun fall ->
        Bool.equal (snd (run ~slots ~fall)) (fall >= first_unseen)));
    print_s
      [%message
        ""
          ~output_changes_on_cycle:(rose : int)
          ~cycles_from_last_input_change_seen_to_output_change:(rose - (first_unseen - 1) : int)]
  in
  (* The delay is the two flip-flops every input goes through, whenever the instruction
     gets to run. *)
  report every_slot;
  [%expect {|
    ((output_changes_on_cycle 49)
     (cycles_from_last_input_change_seen_to_output_change 2))
    |}];
  report one_slot_in_sixteen;
  [%expect {|
    ((output_changes_on_cycle 59)
     (cycles_from_last_input_change_seen_to_output_change 2))
    |}]
;;

(* A pulse of 10 ticks for each word from the host. [after_pull] is the instruction that
   follows the wait for the host. *)
let pulses ~after_pull =
  sprintf
    {|
loop:   pull  x                   ; wait for the host, however long that takes
        use   c0, restart
        %s
        set   uio0, t    for 10
        set   uio0, t    for 10
        jmp   loop
|}
    after_pull
;;

let%expect_test "rebase restarts time after a wait of unknown length" =
  let run ~after_pull =
    let model = start (pulses ~after_pull) in
    let cycle = ref 0 in
    let pushes = [ 137; 1000; 1800 ] in
    let trace =
      run model ~cycles:2500 ~pins:(fun () ->
        if List.mem pushes !cycle ~equal:Int.equal then assert (Model.host_push model ~thread:0 0);
        incr cycle;
        0)
    in
    let changes = changes trace ~pin:0 in
    let rises = List.filteri changes ~f:(fun i _ -> i % 2 = 0) in
    let falls = List.filteri changes ~f:(fun i _ -> i % 2 = 1) in
    print_s
      [%message
        ""
          ~cycles_from_push_to_pulse:(List.map2_exn rises pushes ~f:( - ) : int list)
          ~pulse_width:(List.map2_exn falls rises ~f:( - ) : int list)
          ~late:(overruns model : int list)]
  in
  run ~after_pull:"rebase";
  [%expect {| ((cycles_from_push_to_pulse (6 7 7)) (pulse_width (100 100 100)) (late ())) |}];
  (* Without it the pulses are the same here, but the thread is marked late: its first
     change was due long before the word arrived. *)
  run ~after_pull:"nop";
  [%expect {| ((cycles_from_push_to_pulse (6 7 7)) (pulse_width (100 100 100)) (late (0))) |}]
;;

let%expect_test "rebase: whenever the next word arrives, the thread is not late" =
  (* The second word arrives anywhere from the middle of the first pulse to well after
     the end of the low time that follows it. *)
  let results =
    List.map (List.range 150 400) ~f:(fun second_push ->
      let model = start (pulses ~after_pull:"rebase") in
      let cycle = ref 0 in
      let trace =
        run model ~cycles:700 ~pins:(fun () ->
          if !cycle = 20 || !cycle = second_push
          then assert (Model.host_push model ~thread:0 0);
          incr cycle;
          0)
      in
      let late = not (List.is_empty (overruns model)) in
      match changes trace ~pin:0 with
      | [ rise; fall; rise'; fall' ] ->
        late, fall - rise, rise' - fall, fall' - rise', rise' - second_push
      | changes -> raise_s [%message "expected two pulses" (changes : int list)])
  in
  let summary f = List.map results ~f |> List.dedup_and_sort ~compare:Int.compare in
  print_s
    [%message
      ""
        ~ever_late:(List.exists results ~f:(fun (late, _, _, _, _) -> late) : bool)
        ~pulse_widths:(summary (fun (_, a, _, c, _) -> Int.max a c) : int list)
        ~shortest_gap_between_pulses:
          (List.min_elt (summary (fun (_, _, gap, _, _) -> gap)) ~compare:Int.compare
           : int option)
        ~cycles_from_a_late_word_to_its_pulse:
          (summary (fun (_, _, gap, _, wait) -> if gap > 100 then wait else 0)
           |> List.filter ~f:(fun wait -> wait > 0)
           : int list)];
  [%expect {|
    ((ever_late false) (pulse_widths (100)) (shortest_gap_between_pulses (100))
     (cycles_from_a_late_word_to_its_pulse (6 7)))
    |}]
;;

let%expect_test "when two threads change one pin on the same cycle, the lower thread wins" =
  let drive ~level ~also =
    sprintf
      {|
        nop              for 1    ; both threads line up on the same tick
        set   uio0, %d
        set   %s, 1      for 1
        halt
|}
      level
      also
  in
  let run ~thread_0 ~thread_1 =
    let model = Model.create () in
    let other = Asm.assemble_exn ~origin:0x40 (drive ~level:thread_1 ~also:"uio2") in
    load model (Asm.assemble_exn (drive ~level:thread_0 ~also:"uio1"));
    load model other;
    Model.configure_clock model ~clock:0 ~period:100 system;
    Model.start_thread model ~thread:0 ~pc:0;
    Model.start_thread model ~thread:1 ~pc:other.origin;
    let trace = run model ~cycles:400 ~pins:(fun () -> 0) in
    let level pin = Bool.to_int (pin_bit (Model.pin_out model) pin) in
    print_s
      [%message
        ""
          ~uio0:(level 0 : int)
          ~uio1:(level 1 : int)
          ~uio2:(level 2 : int)
          ~all_changed_on_cycle:
            (List.concat_map [ 0; 1; 2 ] ~f:(fun pin -> changes trace ~pin)
             |> List.dedup_and_sort ~compare:Int.compare
             : int list)]
  in
  (* The loser's other changes still happen. *)
  run ~thread_0:1 ~thread_1:0;
  [%expect {| ((uio0 1) (uio1 1) (uio2 1) (all_changed_on_cycle (99))) |}];
  run ~thread_0:0 ~thread_1:1;
  [%expect {| ((uio0 0) (uio1 1) (uio2 1) (all_changed_on_cycle (99))) |}]
;;

let%expect_test "a thread's configuration access waits while the host uses the configuration space"
  =
  let limit clock = Cfg.Clock_reg.addr ~clock Limit in
  let model =
    start (sprintf {|
        li    x, 7
        cfgw  %d, x
        halt
|} (limit 2))
  in
  let report when_ =
    print_s
      [%message
        when_
          ~clock_1_limit:(Model.cfg_read model ~addr:(limit 1) : int)
          ~clock_2_limit:(Model.cfg_read model ~addr:(limit 2) : int)
          ~thread_finished:((Model.thread model 0).halted : bool)]
  in
  (* The host writes clock 1's limit on every one of the first 20 cycles. *)
  for i = 1 to 20 do
    ignore
      (Model.step_host model ~pins:0 ~host:(Some (Write { addr = limit 1; data = i })) : int)
  done;
  report "while the host is busy";
  [%expect {|
    ("while the host is busy" (clock_1_limit 20) (clock_2_limit 0)
     (thread_finished false))
    |}];
  for _ = 1 to 4 do
    Model.step model ~pins:0
  done;
  report "afterwards";
  [%expect {| (afterwards (clock_1_limit 20) (clock_2_limit 7) (thread_finished true)) |}]
;;
