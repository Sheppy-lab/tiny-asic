(* The program memory as data, and jumps through registers. On the reference model. *)

open! Core
open Spec
open Harness

(** Thread 0 gets every slot: it executes an instruction every other cycle. *)
let every_slot = Array.create ~len:Params.num_slots 0

let start ?(slots = every_slot) program =
  let model = Model.create () in
  load model program;
  Model.set_slot_table model slots;
  Model.configure_clock model ~clock:0 ~period:10 Cfg.Clock_ctrl.default;
  Model.start_thread model ~thread:0 ~pc:0;
  model
;;

(** Runs until thread 0 halts, taking what it sends to the host. *)
let run_to_halt ?(limit = 5000) model =
  let words = Queue.create () in
  let cycles = ref 0 in
  while (not (Model.thread model 0).halted) && !cycles < limit do
    Model.step model ~pins:0;
    Option.iter (Model.host_pop model ~thread:0) ~f:(Queue.enqueue words);
    incr cycles
  done;
  Option.iter (Model.host_pop model ~thread:0) ~f:(Queue.enqueue words);
  Queue.to_list words, !cycles
;;

let%expect_test "a table in the memory, read in order" =
  let program =
    Asm.assemble_exn
      {|
        li    y, @table           ; the number of the table's first cell
        li    x, 5
next:   ld    osr, y+
        push  osr
        djnz  x, next
        halt
table:  .data 0x48, 0x65, 0x6c, 0x6c, 0x6f
|}
  in
  print_endline (Asm.listing program);
  let words, _ = run_to_halt (start program) in
  print_s [%message "" (words : int list)];
  [%expect {|
    000  12001800  li y, 12
    001  10000a00  li x, 5
    002  b0d80000  ld osr, y+
    003  78c00000  push osr
    004  48000200  djnz x, 2
    005  90000000  halt
    006  00650048  .data 0x0048, 0x0065
    007  006c006c  .data 0x006c, 0x006c
    008  0000006f  .data 0x006f, 0x0000
    (words (72 101 108 108 111))
    |}]
;;

let%expect_test "cells written and read back, in the flip-flops, the blocks, and across the two" =
  let run ~first ~count =
    let model = start (program "memory.s") in
    List.iter [ first; count; 100 ] ~f:(fun word -> assert (Model.host_push model ~thread:0 word));
    let words, _ = run_to_halt model in
    assert (Model.thread model 0).halted;
    print_s [%message "" (first : int) (words : int list)]
  in
  (* The program itself is cells 0 to 25. Cell 32 is the first in the memory blocks. *)
  run ~first:26 ~count:6;
  run ~first:30 ~count:6;
  run ~first:506 ~count:6;
  (* Cell numbers repeat every 512. *)
  run ~first:(512 + 40) ~count:3;
  [%expect {|
    ((first 26) (words (100 103 106 109 112 115)))
    ((first 30) (words (100 103 106 109 112 115)))
    ((first 506) (words (100 103 106 109 112 115)))
    ((first 552) (words (100 103 106)))
    |}]
;;

let%expect_test "call and return" =
  let program =
    Asm.assemble_exn
      {|
        li    x, 3
        jal   y, double           ; y = where to come back to
        push  x
        jal   y, double
        push  x
        halt
double: add   x, x, x
        jr    y
|}
  in
  let words, _ = run_to_halt (start program) in
  print_s [%message "" (words : int list)];
  [%expect {| (words (6 12)) |}]
;;

let%expect_test "a jump table" =
  let program =
    Asm.assemble_exn
      {|
next:   pull  x                   ; which case: 0, 1 or 2
        add   x, @cases
        ld    x, x                ; the address for this case
        jr    x
zero:   li    y, 1000
        jmp   done
one:    li    y, 1001
        jmp   done
two:    li    y, 1002
done:   push  y
        jmp   next
cases:  .data zero, one, two
|}
  in
  let model = start program in
  List.iter [ 2; 0; 1 ] ~f:(fun word -> assert (Model.host_push model ~thread:0 word));
  let words, _ = run_to_halt ~limit:200 model in
  print_s [%message "" (words : int list)];
  [%expect {| (words (1002 1000 1001)) |}]
;;

let%expect_test "what a load costs" =
  (* The same loop with and without a load in it, run until it has gone round 100 times. *)
  let cycles ~slots ~body =
    let program =
      Asm.assemble_exn
        [%string {|
        li    y, 100
        li    x, 100
loop:   %{body}
        djnz  x, loop
        halt
|}]
    in
    snd (run_to_halt (start ~slots program))
  in
  let one_slot_in_four = Array.init Params.num_slots ~f:(fun slot -> if slot % 4 = 0 then 0 else 7) in
  print_s
    [%message
      "cycles for 100 times round"
        ~every_slot_with_add:(cycles ~slots:every_slot ~body:"add   isr, 1" : int)
        ~every_slot_with_load:(cycles ~slots:every_slot ~body:"ld    isr, y" : int)
        ~one_slot_in_four_with_add:(cycles ~slots:one_slot_in_four ~body:"add   isr, 1" : int)
        ~one_slot_in_four_with_load:(cycles ~slots:one_slot_in_four ~body:"ld    isr, y" : int)];
  [%expect {|
    ("cycles for 100 times round" (every_slot_with_add 406)
     (every_slot_with_load 406) (one_slot_in_four_with_add 810)
     (one_slot_in_four_with_load 810))
    |}]
;;

let%expect_test "a program can change itself" =
  (* The duration of an instruction is in the low byte of its word, which is the low
     byte of its first cell. *)
  let program =
    Asm.assemble_exn
      {|
        li    y, @pulse
        ld    x, y
        add   x, 2                ; two ticks longer each time
        st    x, y
        li    isr, 4
pulse:  set   uio0, t   for 1
        djnz  isr, pulse
        halt
|}
  in
  let model = start program in
  let trace = run model ~cycles:300 ~pins:(fun () -> 0) in
  let changes =
    let levels = levels trace ~pin:0 in
    List.filter (List.range 1 (Array.length levels)) ~f:(fun i ->
      not (Bool.equal levels.(i) levels.(i - 1)))
  in
  print_s [%message "" (changes : int list)];
  [%expect {| (changes (11 39 69 99)) |}]
;;
