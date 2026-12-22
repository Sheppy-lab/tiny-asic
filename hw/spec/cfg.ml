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
      | Resync
      (** set the count to the phase register, without ticking: an edge in the very cycle
          of a tick drops that tick *)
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

  (** Bit positions, as (high bit, low bit). *)
  module Layout = struct
    let enable = 0, 0
    let source = 1, 1
    let on_edge = 3, 2
    let polarity = 5, 4
    let pin = 9, 6
    let gate_enable = 10, 10
    let gate_level = 11, 11
    let gate_pin = 15, 12
  end

  module Code = struct
    let source : Source.t -> int = function
      | System -> 0
      | Edges -> 1
    ;;

    let on_edge : On_edge.t -> int = function
      | Ignore -> 0
      | Resync -> 1
      | Tick -> 2
    ;;

    (* Bit 0: rising edges. Bit 1: falling edges. *)
    let polarity : Polarity.t -> int = function
      | Neither -> 0
      | Rising -> 1
      | Falling -> 2
      | Both -> 3
    ;;
  end

  let to_int { enable; source; on_edge; polarity; pin; gate } =
    let put = Isa.put in
    put Layout.enable (Bool.to_int enable)
    lor put Layout.source (Code.source source)
    lor put Layout.on_edge (Code.on_edge on_edge)
    lor put Layout.polarity (Code.polarity polarity)
    lor put Layout.pin pin
    lor
    match gate with
    | None -> 0
    | Some (pin, level) ->
      put Layout.gate_enable 1
      lor put Layout.gate_level (Bool.to_int level)
      lor put Layout.gate_pin pin
  ;;

  let of_int v =
    let get field = Isa.get field v in
    { enable = get Layout.enable = 1
    ; source = (if get Layout.source = 1 then Edges else System)
    ; on_edge =
        List.find On_edge.all ~f:(fun t -> Code.on_edge t = get Layout.on_edge)
        |> Option.value ~default:On_edge.Ignore
    ; polarity =
        List.find_exn Polarity.all ~f:(fun t -> Code.polarity t = get Layout.polarity)
    ; pin = get Layout.pin
    ; gate =
        (if get Layout.gate_enable = 1
         then Some (get Layout.gate_pin, get Layout.gate_level = 1)
         else None)
    }
  ;;
end
