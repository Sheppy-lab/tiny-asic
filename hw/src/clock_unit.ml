(* One clock object: a counter that ticks every [limit + 1] counts of the chip's clock or
   of edges on a pin, and that pin edges can restart or re-align. Threads count their
   durations in these ticks. Mirrors [Clock.step] in the reference model. *)
open! Core
open! Hardcaml
open! Signal
open Spec
open State

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; pin_in : 'a [@bits pin_bits]
    ; rise : 'a [@bits pin_bits] (** pins that went high in this cycle *)
    ; fall : 'a [@bits pin_bits]
    ; restart : 'a (** a thread restarts the count *)
    ; write : 'a (** one of this clock's registers is written *)
    ; write_reg : 'a [@bits 2]
    ; write_out : 'a (** this clock's [Cfg.Clock_out] register is written *)
    ; write_data : 'a [@bits word_bits]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { tick : 'a
    ; tick_from_edge : 'a (** the tick was caused by a pin edge, not by the count *)
    ; state : 'a Clock.t
    }
  [@@deriving hardcaml]
end

let create
  scope
  ({ clocking; pin_in; rise; fall; restart; write; write_reg; write_out; write_data } : _ I.t)
  : _ O.t
  =
  let spec = Clocking.to_spec clocking in
  let writes register = write &: (write_reg ==:. Cfg.Clock_reg.offset register) in
  let%hw limit = reg spec ~enable:(writes Limit) write_data in
  let%hw ctrl = reg spec ~enable:(writes Ctrl) write_data in
  let%hw phase = reg spec ~enable:(writes Phase) write_data in
  let%hw count = wire word_bits in
  let field (hi, lo) = ctrl.:[hi, lo] in
  let module L = Cfg.Clock_ctrl.Layout in
  let module Code = Cfg.Clock_ctrl.Code in
  let pin = field L.pin in
  let polarity = field L.polarity in
  let%hw edge =
    (polarity.:(0) &: mux pin (bits_lsb rise)) |: (polarity.:(1) &: mux pin (bits_lsb fall))
  in
  let gate_open =
    ~:(field L.gate_enable)
    |: (mux (field L.gate_pin) (bits_lsb pin_in) ==: field L.gate_level)
  in
  let%hw run = field L.enable &: gate_open in
  let counts_system = field L.source ==:. Code.source System in
  let%hw advance = run &: (counts_system |: edge) in
  let%hw wrap = advance &: (count >=: limit) in
  let edge_does kind = run &: counts_system &: edge &: (field L.on_edge ==:. Code.on_edge kind) in
  let%hw edge_tick = edge_does Tick in
  let%hw resync = edge_does Resync in
  count
  <-- reg
        spec
        (mux2 (restart |: edge_tick) (zero word_bits)
         @@ mux2 resync phase
         @@ mux2 wrap (zero word_bits)
         @@ mux2 advance (count +:. 1) count);
  let%hw capture = reg spec ~enable:(edge_tick |: resync) count in
  (* An edge that re-aligns the clock does not tick, even in the cycle in which the count
     would have wrapped. *)
  let tick = (wrap &: ~:resync) |: edge_tick in
  (* The clock's own pin: its level changes on every tick while the output is enabled,
     and is low whenever it is not. *)
  let module Out = Cfg.Clock_out.Layout in
  let out_field field = Isa.field_bits field, snd field in
  let%hw out =
    let bits, low = out_field Out.all in
    reg spec ~enable:write_out write_data.:[low + bits - 1, low]
  in
  let enable_bit = fst Out.enable - snd Out.all in
  let drives = out.:(enable_bit) in
  let drives_next = mux2 write_out write_data.:(fst Out.enable) drives in
  let%hw level = reg_fb spec ~width:1 ~f:(fun level -> drives_next &: (level ^: (tick &: drives))) in
  { tick; tick_from_edge = edge_tick; state = { limit; ctrl; phase; count; capture; out; level } }
;;

let hierarchical ?instance scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ?instance ~scope ~name:"clock_unit" create
;;
