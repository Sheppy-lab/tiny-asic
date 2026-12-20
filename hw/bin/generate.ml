(* Prints the chip's Verilog. `make verilog` writes it to src/project.v, which is what the
   Tiny Tapeout flow turns into a layout. *)
open! Core
open! Hardcaml
open! Protocol_emulator

(* Until the memory macro is in: a program memory small enough to build from
   flip-flops. *)
let program_words = 64

let () =
  let module Top = Circuit.With_interface (Tt_top.I) (Tt_top.O) in
  let scope = Scope.create () in
  let circuit =
    Top.create_exn ~name:Tt_top.module_name (Tt_top.create ~program_words scope)
  in
  let rtl = Rtl.create ~database:(Scope.circuit_database scope) Verilog [ circuit ] in
  print_string
    "// Generated from the Hardcaml sources in hw/ by `make verilog`. Do not edit.\n\n";
  print_string (Rope.to_string (Rtl.full_hierarchy rtl))
;;
