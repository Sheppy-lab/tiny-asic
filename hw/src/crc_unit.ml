(* One CRC object: a shift register with feedback, fed one bit at a time by a thread's
   [in] and [out] instructions or through the configuration space. Mirrors [Crc] in the
   reference model; [Cfg.Crc_reg] says what it is for. *)
open! Core
open! Hardcaml
open! Signal
open Spec
open State

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; write : 'a (** one of this object's registers is written *)
    ; write_reg : 'a [@bits 2]
    ; write_data : 'a [@bits word_bits]
    ; serial : 'a (** a thread executes an [in] or [out] in this cycle *)
    ; serial_from_out : 'a
    ; serial_bit : 'a (** the bit of that instruction's first pin *)
    ; serial_thread : 'a [@bits thread_index_bits]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t = { state : 'a Crc.t } [@@deriving hardcaml]
end

let create
  scope
  ({ clocking
   ; write
   ; write_reg
   ; write_data
   ; serial
   ; serial_from_out
   ; serial_bit
   ; serial_thread
   } :
    _ I.t)
  : _ O.t
  =
  let spec = Clocking.to_spec clocking in
  let writes register = write &: (write_reg ==:. Cfg.Crc_reg.offset register) in
  let module L = Cfg.Crc_ctrl.Layout in
  let%hw poly = reg spec ~enable:(writes Poly) write_data in
  let%hw ctrl =
    reg spec ~enable:(writes Ctrl) write_data.:[fst L.all, snd L.all]
  in
  let field (hi, lo) = ctrl.:[hi - snd L.all, lo - snd L.all] in
  let%hw follows =
    serial
    &: (serial_thread ==: field L.thread)
    &: mux2 serial_from_out (field L.follow_out) (field L.follow_in)
  in
  (* A write to the value, or a bit fed through the configuration space, comes before a
     bit from a thread. Only the host can do either in the cycle of a thread's bit. *)
  let%hw value =
    reg_fb spec ~width:word_bits ~f:(fun value ->
      let bit = mux2 (writes Feed) write_data.:(0) serial_bit in
      let fed = srl value ~by:1 ^: mux2 (value.:(0) ^: bit) poly (zero word_bits) in
      mux2 (writes Value) write_data @@ mux2 (writes Feed |: follows) fed value)
  in
  { state = { value; poly; ctrl } }
;;

let hierarchical ?instance scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ?instance ~scope ~name:"crc_unit" create
;;
