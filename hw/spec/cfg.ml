(* The configuration space: 16-bit registers that the host writes to set the machine up,
   and that a running thread can also read and write with [cfgw] and [cfgr]. *)

open! Core

(** Each clock object has four registers. *)
module Clock_reg = struct
  type t =
    | Limit (** the clock ticks every [limit + 1] counts *)
    | Ctrl
    | Phase (** value the count is set to when a pin edge re-aligns the clock *)
    | Capture (** read only: the count at the most recent pin edge that acted on the clock *)
  [@@deriving sexp_of, compare, equal, enumerate]

  let offset = function
    | Limit -> 0
    | Ctrl -> 1
    | Phase -> 2
    | Capture -> 3
  ;;

  let addr ~clock t = (clock * 4) + offset t
end

(** Bidirectional pins set here are open drain: writing 1 releases the pin instead of
    driving it high. *)
let open_drain = 0x20

(** Read only: the pins as they are now (not as sampled at the deadline). *)
let pins_now = 0x21

(** What a clock object is. *)
module Clock_ctrl = struct
  (** What the clock counts. *)
  module Source = struct
    type t =
      | System (** cycles of the chip's clock *)
      | Edges (** edges on [pin] *)
    [@@deriving sexp_of, compare, equal, enumerate]
  end

  (** What a pin edge does to a clock that counts system cycles. *)
  module On_edge = struct
    type t =
      | Ignore
      | Resync (** set the count to the phase register, without ticking *)
      | Tick (** tick now and restart the count *)
    [@@deriving sexp_of, compare, equal, enumerate]
  end

  module Polarity = struct
    type t =
      | Neither
      | Rising
      | Falling
      | Both
    [@@deriving sexp_of, compare, equal, enumerate]
  end

  type t =
    { enable : bool
    ; source : Source.t
    ; on_edge : On_edge.t
    ; polarity : Polarity.t
    ; pin : int (** the pin whose edges the clock watches *)
    ; gate : (int * bool) option
    (** [Some (pin, level)]: the clock only runs while [pin] is at [level] *)
    }
  [@@deriving sexp_of, compare, equal]

  let default =
    { enable = true
    ; source = System
    ; on_edge = Ignore
    ; polarity = Neither
    ; pin = 0
    ; gate = None
    }
  ;;

  (* bit 0: enable; 1: source; 3-2: on_edge; 5-4: polarity; 9-6: pin; 10: gate enable;
     11: gate level; 15-12: gate pin *)
  let to_int { enable; source; on_edge; polarity; pin; gate } =
    Bool.to_int enable
    lor ((match source with
          | System -> 0
          | Edges -> 1)
         lsl 1)
    lor ((match on_edge with
          | Ignore -> 0
          | Resync -> 1
          | Tick -> 2)
         lsl 2)
    lor ((match polarity with
          | Neither -> 0
          | Rising -> 1
          | Falling -> 2
          | Both -> 3)
         lsl 4)
    lor ((pin land 15) lsl 6)
    lor
    match gate with
    | None -> 0
    | Some (gate_pin, level) ->
      (1 lsl 10) lor (Bool.to_int level lsl 11) lor ((gate_pin land 15) lsl 12)
  ;;

  let of_int v =
    let bits ~lo ~width = (v lsr lo) land ((1 lsl width) - 1) in
    { enable = bits ~lo:0 ~width:1 = 1
    ; source = (if bits ~lo:1 ~width:1 = 1 then Edges else System)
    ; on_edge =
        (match bits ~lo:2 ~width:2 with
         | 1 -> Resync
         | 2 -> Tick
         | _ -> Ignore)
    ; polarity =
        (match bits ~lo:4 ~width:2 with
         | 0 -> Neither
         | 1 -> Rising
         | 2 -> Falling
         | _ -> Both)
    ; pin = bits ~lo:6 ~width:4
    ; gate =
        (if bits ~lo:10 ~width:1 = 1
         then Some (bits ~lo:12 ~width:4, bits ~lo:11 ~width:1 = 1)
         else None)
    }
  ;;
end
