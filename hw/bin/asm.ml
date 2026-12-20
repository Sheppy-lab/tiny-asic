(* The assembler, as a command.

     asm.exe uart_tx.s            prints the program as hexadecimal words, one per line
     asm.exe -listing uart_tx.s   prints addresses, words and instructions *)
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
     and listing = flag "-listing" no_arg ~doc:" print a listing instead of words" in
     fun () ->
       match Asm.assemble ~origin (In_channel.read_all file) with
       | Error error ->
         eprintf "%s: %s\n" file (Error.to_string_hum error);
         exit 1
       | Ok program ->
         if listing
         then print_endline (Asm.listing program)
         else (
           printf "# %s, loaded at address %d\n" (Filename.basename file) program.origin;
           Array.iter program.words ~f:(printf "%08x\n")))
;;

let () = Command_unix.run command
