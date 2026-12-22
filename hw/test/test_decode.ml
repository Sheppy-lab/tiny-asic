(* Every opcode with every function code, including the ones that mean nothing: the
   hardware must make of each word exactly what the reference model makes of it. *)
open! Core
open Spec

let%expect_test "every opcode and function code is decoded as the model decodes it" =
  let rng = Random.State.make [| 7 |] in
  let t = Lockstep.create () in
  Lockstep.write t ~addr:(Host.program ~addr:1) (Isa.encode_exn { op = Halt; dur = No_wait });
  let below_opcode = snd Isa.Layout.opcode in
  (* The widest function code sits right under the opcode. *)
  let function_bits = Isa.field_bits Isa.Layout.alu_fn in
  assert (fst Isa.Layout.alu_fn = below_opcode - 1);
  assert (fst Isa.Layout.br_cond = below_opcode - 1);
  assert (Isa.field_bits Isa.Layout.br_cond <= function_bits);
  let other_bits = below_opcode - function_bits in
  let words = ref 0
  and not_instructions = ref 0 in
  for top = 0 to (1 lsl (Isa.field_bits Isa.Layout.opcode + function_bits)) - 1 do
    for _ = 1 to 4 do
      let word = (top lsl other_bits) lor Random.State.int rng (1 lsl other_bits) in
      Lockstep.write t ~addr:(Host.program ~addr:0) word;
      Lockstep.start_thread t ~thread:0 ~pc:0;
      (* The model is compared with the hardware after each of these cycles. *)
      Lockstep.run t ~cycles:24;
      incr words;
      if (Model.thread t.model 0).fault then incr not_instructions
    done
  done;
  print_s [%message "" (words : int ref) (not_instructions : int ref)];
  [%expect {| ((words 2048) (not_instructions 500)) |}]
;;
