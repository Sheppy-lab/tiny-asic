(* Clock objects on the reference model: the same program under different clocks, and
   each thing a clock can do. *)

open! Core
open Spec
open Harness

let system = Cfg.Clock_ctrl.default
let data_pin = 0 (* uio0 *)
let ui pin = 8 + pin

(** Cycles on which an output pin changes. *)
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

(** A line that is high except for a low pulse of [low] cycles starting at each of
    [falling_edges]. *)
let pulses ~falling_edges ~low cycle =
  not (List.exists falling_edges ~f:(fun edge -> cycle >= edge && cycle < edge + low))
;;

let shift_out ~configure ~pins ~cycles =
  let model = Model.create () in
  load model (program "shift_out.s");
  configure model;
  Model.start_thread model ~thread:0 ~pc:0;
  (* 0x55 alternates, so every bit shows as a change on the pin. *)
  assert (Model.host_push model ~thread:0 0x55);
  let cycle = ref 0 in
  let trace =
    run model ~cycles ~pins:(fun () ->
      let value = pins !cycle in
      incr cycle;
      value)
  in
  assert (List.is_empty (overruns model));
  changes trace ~pin:data_pin
;;

let%expect_test "one program, clocked by a divider" =
  let changes =
    shift_out
      ~configure:(fun model -> Model.configure_clock model ~clock:0 ~period:100 system)
      ~pins:(fun _ -> 0)
      ~cycles:1200
  in
  print_s [%message "" ~cycles_between_bits:(intervals changes : int list)];
  [%expect {| (cycles_between_bits (100 100 100 100 100 100 100)) |}]
;;

let%expect_test "the same program, clocked by the falling edges of a pin" =
  let falling_edges = [ 300; 340; 440; 497; 797; 838; 911; 975 ] in
  let changes =
    shift_out
      ~configure:(fun model ->
        Model.configure_clock
          model
          ~clock:0
          ~period:1
          { system with source = Edges; polarity = Falling; pin = ui 0 })
      ~pins:(fun cycle -> Bool.to_int (pulses ~falling_edges ~low:10 cycle) lsl ui 0)
      ~cycles:1200
  in
  (* The first bit goes out at once; each later bit follows one edge. *)
  let after_edge = List.map2_exn (List.tl_exn changes) (List.take falling_edges 7) ~f:( - ) in
  print_s [%message "" ~cycles_from_edge_to_bit:(after_edge : int list)];
  [%expect {| (cycles_from_edge_to_bit (2 2 2 2 2 2 2)) |}]
;;

let%expect_test "the same program, with a clock that stops while a pin is low" =
  let changes =
    shift_out
      ~configure:(fun model ->
        Model.configure_clock
          model
          ~clock:0
          ~period:100
          { system with gate = Some (ui 1, true) })
      ~pins:(fun cycle ->
        (* Hold the clock for 37 cycles in the middle of the byte. *)
        Bool.to_int (not (cycle >= 420 && cycle < 457)) lsl ui 1)
      ~cycles:1300
  in
  print_s [%message "" ~cycles_between_bits:(intervals changes : int list)];
  [%expect {| (cycles_between_bits (100 100 100 137 100 100 100)) |}]
;;

let run_and_collect ~source ~configure ~pins ~cycles =
  let model = Model.create () in
  load model (Asm.assemble_exn source);
  configure model;
  Model.start_thread model ~thread:0 ~pc:0;
  let cycle = ref 0 in
  let pushed = Queue.create () in
  let trace =
    run model ~cycles ~pins:(fun () ->
      Option.iter (Model.host_pop model ~thread:0) ~f:(fun value ->
        Queue.enqueue pushed (!cycle, value));
      let value = pins !cycle in
      incr cycle;
      value)
  in
  model, trace, Queue.to_list pushed
;;

let%expect_test "waiting for a pin edge, with a timeout" =
  let _, _, pushed =
    run_and_collect
      ~source:
        {|
        use   c3
        rebase
loop:   nop              for 1    ; until an edge, or 200 cycles without one
        jev   edge
        li    x, 0
        push  x
        jmp   loop
edge:   li    x, 1
        push  x
        jmp   loop
|}
      ~configure:(fun model ->
        Model.configure_clock
          model
          ~clock:3
          ~period:200
          { system with on_edge = Tick; polarity = Rising; pin = ui 2 })
      ~pins:(fun cycle ->
        (* Rising edges on cycles 30, 550 and 600. *)
        Bool.to_int (pulses ~falling_edges:[ 0; 520; 570 ] ~low:30 cycle) lsl ui 2)
      ~cycles:1300
  in
  print_s [%message "" ~edge_seen:(List.map pushed ~f:snd : int list)];
  [%expect {| (edge_seen (1 0 0 1 1 0 0 0)) |}]
;;

let%expect_test "measuring the time between edges" =
  let _, _, pushed =
    run_and_collect
      ~source:
        (sprintf
           {|
        use   c4
        rebase
        nop              for 1
loop:   nop              for 1    ; until the next rising edge
        cfgr  x, %d              ; the clock's count when that edge arrived
        push  x
        jmp   loop
|}
           (Cfg.Clock_reg.addr ~clock:4 Capture))
      ~configure:(fun model ->
        Model.configure_clock
          model
          ~clock:4
          ~period:65536
          { system with on_edge = Tick; polarity = Rising; pin = ui 2 })
      ~pins:(fun cycle ->
        (* Rising edges 434, 434, 217 and 868 cycles apart. *)
        let low = pulses ~falling_edges:[ 100; 534; 968; 1185; 2053 ] ~low:20 cycle in
        Bool.to_int (not low) lsl ui 2)
      ~cycles:2300
  in
  print_s [%message "" ~measured:(List.map pushed ~f:snd : int list)];
  [%expect {| (measured (102 433 433 216 867)) |}]
;;

let%expect_test "a clock that re-aligns itself to edges on a pin" =
  let _, trace, _ =
    run_and_collect
      ~source:{|
loop:   set   uio1, t    for 1
        jmp   loop
|}
      ~configure:(fun model ->
        (* Ticks every 100 cycles. A falling edge moves the next tick to 40 cycles
           after it. *)
        Model.configure_clock
          model
          ~clock:0
          ~period:100
          ~phase:60
          { system with on_edge = Resync; polarity = Falling; pin = ui 0 })
      ~pins:(fun cycle -> Bool.to_int (pulses ~falling_edges:[ 330; 705 ] ~low:10 cycle) lsl ui 0)
      ~cycles:1100
  in
  print_s [%message "" ~tick_cycles:(changes trace ~pin:1 : int list)];
  [%expect {| (tick_cycles (1 99 199 299 372 472 572 672 747 847 947 1047)) |}]
;;

let%expect_test "an edge that re-aligns a clock in the very cycle of a tick drops that tick" =
  (* As above: ticks every 100 cycles, and a falling edge moves the next tick to 40 cycles
     after it. The clock would tick on cycle 399, and the edge reaches it one cycle
     earlier, in that very cycle, or one cycle later. A receiver that samples a line on
     each tick, and re-aligns on the line's edges, must not sample twice around one
     edge. *)
  let run ~falling_edge =
    let _, trace, _ =
      run_and_collect
        ~source:{|
loop:   set   uio1, t    for 1
        jmp   loop
|}
        ~configure:(fun model ->
          Model.configure_clock
            model
            ~clock:0
            ~period:100
            ~phase:60
            { system with on_edge = Resync; polarity = Falling; pin = ui 0 })
        ~pins:(fun cycle ->
          Bool.to_int (pulses ~falling_edges:[ falling_edge ] ~low:10 cycle) lsl ui 0)
        ~cycles:700
    in
    let ticks = List.filter (changes trace ~pin:1) ~f:(fun cycle -> cycle > 250) in
    print_s [%message "" (falling_edge : int) (ticks : int list)]
  in
  run ~falling_edge:396;
  [%expect {| ((falling_edge 396) (ticks (299 438 538 638))) |}];
  (* In the very cycle: the tick on 399 is dropped. *)
  run ~falling_edge:397;
  [%expect {| ((falling_edge 397) (ticks (299 439 539 639))) |}];
  (* One cycle later the tick has already happened, and the next comes 41 cycles after it. *)
  run ~falling_edge:398;
  [%expect {| ((falling_edge 398) (ticks (299 399 440 540 640))) |}]
;;

let%expect_test "a thread that cannot keep up is flagged" =
  let model = Model.create () in
  load model (program "uart_tx.s");
  (* Eight cycles per bit, but the thread only runs one instruction every eight
     cycles and needs two per bit. *)
  Model.configure_clock model ~clock:0 ~period:8 system;
  Model.start_thread model ~thread:0 ~pc:0;
  assert (Model.host_push model ~thread:0 0x55);
  let (_ : int array) = run model ~cycles:1000 ~pins:(fun () -> 0) in
  print_s [%message "" ~overruns:(overruns model : int list)];
  [%expect {| (overruns (0)) |}]
;;
