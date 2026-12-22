(* The assembler, as a command.

     asm.exe uart_tx.s            prints the program as hexadecimal words, one per line
     asm.exe -listing uart_tx.s   prints addresses, words and instructions
     asm.exe -def BIT=c3 -def TX=uo1 uart_tx.s
                                  the same program on another clock and another pin *)
open! Core
open Spec

let command =
  Command.basic
    ~summary:"Assemble a program for the protocol emulator"
    (let%map_open.Command file = anon ("FILE" %: string)
     and origin =
       flag
         "-origin"
         (optional_with_default 0 int)
         ~doc:"ADDRESS where the program will be loaded (default 0)"
     and listing = flag "-listing" no_arg ~doc:" print a listing instead of words"
     and defs =
       flag
         "-def"
         (listed string)
         ~doc:"NAME=OPERAND what NAME stands for, whatever the program's own .def says"
     in
     fun () ->
       let defs =
         List.map defs ~f:(fun def ->
           match String.lsplit2 def ~on:'=' with
           | Some (name, value) -> name, value
           | None ->
             eprintf "-def %s: expected NAME=OPERAND\n" def;
             exit 1)
       in
       match Asm.assemble ~origin ~defs (In_channel.read_all file) with
       | Error error ->
         eprintf "%s: %s\n" file (Error.to_string_hum error);
         exit 1
       | Ok program ->
         List.iter (Asm.warnings program) ~f:(eprintf "%s: warning: %s\n" file);
         if listing
         then print_endline (Asm.listing program)
         else (
           printf "# %s, loaded at address %d\n" (Filename.basename file) program.origin;
           Array.iter program.words ~f:(printf "%08x\n")))
;;

let () = Command_unix.run command
