(* An 8N1 UART transmitter.

   A frame is ten bits: a low start bit, eight data bits (least significant first) and a
   high stop bit. Each bit is held for [clocks_per_bit] clock cycles. *)
open! Core
open! Hardcaml
open! Signal

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; data : 'a [@bits 8]
    ; valid : 'a
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { tx : 'a
    ; ready : 'a
    }
  [@@deriving hardcaml]
end

let frame_bits = 10

let create ~clocks_per_bit scope ({ clocking; data; valid } : _ I.t) : _ O.t =
  let spec = Clocking.to_spec clocking in
  let baud_width = num_bits_to_represent (clocks_per_bit - 1) in
  let count_width = num_bits_to_represent frame_bits in
  (* The frame is shifted out from bit 0. The line idles high, so the register clears to
     all ones and is refilled with ones as it shifts. *)
  let%hw_var shifter =
    Always.Variable.reg spec ~width:frame_bits ~clear_to:(ones frame_bits)
  in
  let%hw_var bits_left = Always.Variable.reg spec ~width:count_width in
  let%hw_var baud_counter = Always.Variable.reg spec ~width:baud_width in
  let%hw ready = bits_left.value ==:. 0 in
  let%hw bit_done = baud_counter.value ==:. 0 in
  let reload_baud_counter =
    Always.(baud_counter <-- of_unsigned_int ~width:baud_width (clocks_per_bit - 1))
  in
  Always.(
    compile
      [ if_
          ready
          [ when_
              valid
              [ shifter <-- vdd @: data @: gnd
              ; bits_left <-- of_unsigned_int ~width:count_width frame_bits
              ; reload_baud_counter
              ]
          ]
          [ if_
              bit_done
              [ shifter <-- vdd @: shifter.value.:[frame_bits - 1, 1]
              ; bits_left <-- bits_left.value -:. 1
              ; reload_baud_counter
              ]
              [ baud_counter <-- baud_counter.value -:. 1 ]
          ]
      ]);
  { tx = shifter.value.:(0); ready }
;;

let hierarchical ~clocks_per_bit scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"uart_tx" (create ~clocks_per_bit)
;;
