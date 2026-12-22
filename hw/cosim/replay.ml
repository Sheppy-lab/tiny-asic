(* The hardware in a session with a USB host that somebody else wrote.

   usb_cosim.exe runs the reference model of the chip against that host, and with
   -record writes down what the chip got in every cycle: the two wires, and what the
   microcontroller did on the host link. Here the hardware gets the same inputs, cycle
   for cycle, next to a second copy of the model, and every register is compared after
   every cycle, as in test/test_usb_hw.ml. Twenty million cycles take a little over
   twenty minutes. *)
open! Core
open Spec
module Lockstep = Protocol_emulator_test.Lockstep

let () =
  let file = (Sys.get_argv ()).(1) in
  let t = Lockstep.create () in
  let cycles = ref 0 in
  let driven = ref 0 in
  let accesses = ref 0 in
  let step ~pins ~host =
    ignore (Lockstep.step t ~pins ~host : int);
    incr cycles;
    if Model.pin_oe t.model land 3 <> 0 then incr driven
  in
  In_channel.with_file file ~f:(fun channel ->
    In_channel.iter_lines channel ~f:(fun line ->
      match String.split line ~on:' ' with
      | [ "p"; pins; count ] ->
        let pins = Int.of_string pins in
        for _ = 1 to Int.of_string count do
          step ~pins ~host:None
        done
      | [ "w"; pins; addr; data ] ->
        incr accesses;
        step
          ~pins:(Int.of_string pins)
          ~host:(Some (Write { addr = Int.of_string addr; data = Int.of_string data }))
      | [ "r"; pins; addr ] ->
        incr accesses;
        step ~pins:(Int.of_string pins) ~host:(Some (Read { addr = Int.of_string addr }))
      | _ -> failwithf "%s: not a line of chip inputs: %s" file line ()));
  (* The model does not count the cycle after the last step as driven or not; neither
     does usb_cosim.exe, so the two numbers are the same if the session is the same. *)
  printf
    "%d cycles, %d accesses by the microcontroller; the chip drove the wires in %d cycles.\n\
     The hardware and the model agree in every register after every cycle.\n"
    !cycles
    !accesses
    !driven
;;
