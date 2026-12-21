(* Helpers shared by the tests of the reference model. *)

open! Core
open Spec

let program ?origin ?defs name =
  In_channel.read_all (Filename.concat "../programs" name) |> Asm.assemble_exn ?origin ?defs
;;

let load model (program : Asm.Program.t) =
  Model.load_program model ~at:program.origin program.words
;;

let pin_bit pins pin = (pins lsr pin) land 1 = 1

(** Runs the model for [cycles]. [pins] gives the input pins for the coming cycle. Returns
    the output pins after every cycle. *)
let run model ~cycles ~pins =
  let trace = Array.create ~len:cycles 0 in
  for i = 0 to cycles - 1 do
    Model.step model ~pins:(pins ());
    trace.(i) <- Model.pin_out model
  done;
  trace
;;

(** The level of one output pin on every cycle of a trace. *)
let levels trace ~pin = Array.map trace ~f:(fun pins -> pin_bit pins pin)

(** The line level, cycle by cycle, of UART frames (8N1) sent back to back after
    [idle] cycles of idle line. *)
let uart_wave ?(idle = 100) ?(gap = 0) bytes ~bit_cycles =
  let levels = Queue.create () in
  let hold level cycles =
    for _ = 1 to cycles do
      Queue.enqueue levels level
    done
  in
  hold true idle;
  List.iter bytes ~f:(fun byte ->
    hold false bit_cycles;
    for i = 0 to 7 do
      hold (pin_bit byte i) bit_cycles
    done;
    hold true (bit_cycles + gap));
  Queue.to_array levels
;;

(** Decodes UART frames from the level of a line on every cycle. Insists that the line
    holds each bit for exactly [bit_cycles] cycles, counted from the falling edge of the
    start bit. *)
let decode_uart levels ~bit_cycles =
  let n = Array.length levels in
  let rec find i ~level = if i >= n || Bool.equal levels.(i) level then i else find (i + 1) ~level in
  let rec frames i acc =
    let start = find i ~level:false in
    if start + (10 * bit_cycles) > n
    then List.rev acc
    else (
      let bit k =
        let first = start + (k * bit_cycles) in
        let level = levels.(first) in
        for j = first to first + bit_cycles - 1 do
          if not (Bool.equal levels.(j) level)
          then
            raise_s
              [%message
                "the line changed in the middle of a bit"
                  ~frame_start:(start : int)
                  ~bit:(k : int)
                  ~cycle:(j : int)]
        done;
        level
      in
      if bit 0 then raise_s [%message "start bit is not low" (start : int)];
      let byte =
        List.init 8 ~f:Fn.id
        |> List.sum (module Int) ~f:(fun k -> if bit (k + 1) then 1 lsl k else 0)
      in
      if not (bit 9) then raise_s [%message "stop bit is not high" (start : int)];
      frames (start + (10 * bit_cycles)) (byte :: acc))
  in
  (* Skip the time before the transmitter first drives the line high. *)
  frames (find 0 ~level:true) []
;;

let hex bytes = List.map bytes ~f:(sprintf "%02x") |> String.concat ~sep:" "

let overruns model =
  List.init Params.num_threads ~f:(fun i -> (Model.thread model i).overrun)
  |> List.filter_mapi ~f:(fun i overrun -> if overrun then Some i else None)
;;
