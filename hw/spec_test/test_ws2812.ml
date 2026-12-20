(* The WS2812 LED driver on the reference model. *)

open! Core
open Spec
open Harness

let led = 8 (* uo0 *)
let tick = 21 (* 0.42 us from a 50 MHz clock *)

(** Lengths of the times the line spent at one level and then the other. *)
let runs levels =
  Array.to_list levels
  |> List.group ~break:(fun a b -> not (Bool.equal a b))
  |> List.map ~f:(fun run -> List.hd_exn run, List.length run)
;;

(** Decodes the line as an LED would: a long high time is a 1, a short one a 0. Returns
    the bytes, the bit times seen within bytes, and the bit times seen for the last bit of
    a byte, which lasts until the next byte starts. *)
let decode levels =
  let rec bits = function
    | (true, high) :: (false, low) :: rest -> (high, low) :: bits rest
    | (false, _) :: rest -> bits rest
    | (true, _) :: _ | [] -> []
  in
  let bits = bits (runs levels) in
  let bytes =
    List.chunks_of bits ~length:8
    |> List.map ~f:(fun byte ->
      List.fold byte ~init:0 ~f:(fun acc (high, _) ->
        if high <> tick && high <> 2 * tick
        then raise_s [%message "the line was high for neither one tick nor two" (high : int)];
        (acc lsl 1) lor Bool.to_int (high = 2 * tick)))
  in
  let times bits =
    List.map bits ~f:(fun (high, low) -> high + low) |> List.dedup_and_sort ~compare:Int.compare
  in
  let chunks = List.chunks_of bits ~length:8 in
  ( bytes
  , times (List.concat_map chunks ~f:(fun byte -> List.take byte 7))
  , times (List.filter_map (List.drop_last_exn chunks) ~f:List.last) )
;;

let send bytes ~push_on_cycle =
  let model = Model.create () in
  load model (program "ws2812.s");
  Model.set_slot_table model (Array.create ~len:Params.num_slots 0);
  Model.configure_clock model ~clock:0 ~period:tick Cfg.Clock_ctrl.default;
  Model.start_thread model ~thread:0 ~pc:0;
  let to_send = ref bytes in
  let cycle = ref 0 in
  let trace =
    run
      model
      ~cycles:(List.length bytes * (push_on_cycle + (30 * tick)))
      ~pins:(fun () ->
        (match !to_send with
         | byte :: rest when !cycle % push_on_cycle = 0 ->
           if Model.host_push model ~thread:0 byte then to_send := rest
         | _ -> ());
        incr cycle;
        0)
  in
  let sent, bit_times, last_bit_times = decode (levels trace ~pin:led) in
  print_s
    [%message
      ""
        ~sent:(hex sent : string)
        (bit_times : int list)
        (last_bit_times : int list)
        ~late:(overruns model : int list)]
;;

let colours = [ 0x00; 0xff; 0x80; 0x01; 0xa5; 0x5a ]

let%expect_test "bytes sent back to back: every bit is exactly three ticks" =
  (* The host keeps the FIFO full. *)
  send colours ~push_on_cycle:20;
  [%expect {| ((sent "00 ff 80 01 a5 5a") (bit_times (63)) (last_bit_times (63)) (late ())) |}]
;;

let%expect_test "a slow host only makes the gaps between bytes longer" =
  send colours ~push_on_cycle:700;
  [%expect {|
    ((sent "00 ff 80 01 a5 5a") (bit_times (63)) (last_bit_times (259))
     (late ()))
    |}]
;;
