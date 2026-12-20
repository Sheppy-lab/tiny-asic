(* A small first-in first-out queue of words, built from flip-flops. A push when it is
   full and a pop when it is empty do nothing. *)
open! Core
open! Hardcaml
open! Signal
open Spec
open State

let depth = Params.fifo_depth
let () = assert (Int.is_pow2 depth)
let index_bits = Int.ceil_log2 depth

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; flush : 'a
    ; push : 'a
    ; push_data : 'a [@bits word_bits]
    ; pop : 'a
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { head : 'a [@bits word_bits] (** the word a pop would take *)
    ; empty : 'a
    ; full : 'a
    ; count : 'a [@bits fifo_count_bits]
    }
  [@@deriving hardcaml]
end

let create scope ({ clocking; flush; push; push_data; pop } : _ I.t) : _ O.t =
  let spec = Clocking.to_spec clocking in
  let%hw count = wire fifo_count_bits in
  let%hw read_index = wire index_bits in
  let empty = count ==:. 0 in
  let full = count ==:. depth in
  let%hw push = push &: ~:full in
  let%hw pop = pop &: ~:empty in
  let write_index = read_index +: count.:[index_bits - 1, 0] in
  let words =
    List.init depth ~f:(fun index ->
      reg spec ~enable:(push &: (write_index ==:. index)) push_data)
  in
  count
  <-- reg
        spec
        (mux2
           flush
           (zero fifo_count_bits)
           ((count +: uresize push ~width:fifo_count_bits) -: uresize pop ~width:fifo_count_bits));
  read_index <-- reg spec (mux2 flush (zero index_bits) (mux2 pop (read_index +:. 1) read_index));
  { head = mux read_index words; empty; full; count }
;;

let hierarchical ?instance scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ?instance ~scope ~name:"word_fifo" create
;;
