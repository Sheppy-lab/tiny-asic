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

  let name = function
    | Limit -> "limit"
    | Ctrl -> "ctrl"
    | Phase -> "phase"
    | Capture -> "capture"
  ;;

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

(** The output levels, changed at once and not on a deadline. Writing 1s to [out_set]
    makes those pins high, to [out_clear] low; the other pins keep their level. Bit
    numbers are output pin numbers. Reading either gives the levels as they are.

    These are for whatever sets the machine up: the idle level of a pin before a thread
    is started (every output is low after reset), or its level after a thread is stopped.
    A write wins over a thread's timed change to the same pin in the same cycle. *)
let out_set = 0x22

let out_clear = 0x23

(** Which bidirectional pins the chip drives, changed at once in the same way: 1s written
    to [drive_set] drive those pins, to [drive_clear] release them. Reading either gives
    the pins that are driven. *)
let drive_set = 0x24

let drive_clear = 0x25

(** Each CRC object has four registers.

    A CRC object is a 16-bit shift register with feedback. A bit fed to it shifts [value]
    right by one place; if the bit that falls off the end differs from the bit fed in,
    [poly] is exclusive-ored into the result:

    {v value <- (value >> 1) ^ (if (value & 1) <> bit then poly else 0) v}

    That computes any CRC of 16 bits or fewer, one bit at a time, in the order the bits
    arrive. [poly] is the CRC's polynomial with its bits in reverse order, in the low end
    of the register: 0xA001 for the CRC-16 of USB and Modbus, 0x8408 for CRC-CCITT, 0x8C
    for the CRC-8 of 1-Wire, 0x48 for the CRC-7 of SD cards, 1 for parity. Fed nothing
    but zeros it is a pseudo-random sequence generator.

    Bits come from two places. The object can follow a thread: every [in] and [out] that
    thread executes feeds it the bit of the instruction's first pin. And anything written
    to [feed] feeds it bit 0 of what was written. *)
module Crc_reg = struct
  type t =
    | Value (** the shift register; write it to start a new CRC *)
    | Poly
    | Ctrl
    | Feed (** write only *)
  [@@deriving sexp_of, compare, equal, enumerate]

  let name = function
    | Value -> "value"
    | Poly -> "poly"
    | Ctrl -> "ctrl"
    | Feed -> "feed"
  ;;

  let offset = function
    | Value -> 0
    | Poly -> 1
    | Ctrl -> 2
    | Feed -> 3
  ;;

  let base = 0x28
  let addr ~crc t = base + (crc * 4) + offset t
end

(** Which of a thread's bits a CRC object follows. *)
module Crc_ctrl = struct
  type t =
    { follow_in : bool (** the bits the thread reads with [in] *)
    ; follow_out : bool (** the bits the thread sends with [out] *)
    ; thread : int
    }
  [@@deriving sexp_of, compare, equal]

  let default = { follow_in = false; follow_out = false; thread = 0 }

  module Layout = struct
    let follow_in = 0, 0
    let follow_out = 1, 1
    let thread = 4, 2
    let all = 4, 0
  end

  let to_int { follow_in; follow_out; thread } =
    let put = Isa.put in
    put Layout.follow_in (Bool.to_int follow_in)
    lor put Layout.follow_out (Bool.to_int follow_out)
    lor put Layout.thread thread
  ;;

  let of_int v =
    let get field = Isa.get field v in
    { follow_in = get Layout.follow_in = 1
    ; follow_out = get Layout.follow_out = 1
    ; thread = get Layout.thread
    }
  ;;
end

(** One register per clock object: the clock can drive a pin by itself. While [enable] is
    set the pin is an output, whatever the threads have made of it, and changes level on
    every tick of the clock: a square wave of two ticks per period, starting low. That
    reaches rates no thread can, up to half the chip's clock.

    If several clocks drive one pin, the lowest-numbered clock has it. *)
module Clock_out = struct
  type t =
    { enable : bool
    ; pin : int (** an output pin number: 0-7 bidirectional, 8-15 output pins *)
    }
  [@@deriving sexp_of, compare, equal]

  let default = { enable = false; pin = 0 }
  let base = 0x30
  let addr ~clock = base + clock

  module Layout = struct
    let pin = 3, 0
    let enable = 4, 4
    let all = 4, 0

    (** Read only: the level the clock is driving, or would drive. *)
    let level = 15, 15
  end

  let to_int { enable; pin } =
    Isa.put Layout.pin pin lor Isa.put Layout.enable (Bool.to_int enable)
  ;;

  let of_int v = { enable = Isa.get Layout.enable v = 1; pin = Isa.get Layout.pin v }
end

(** The registers that are not part of a clock object, by name. *)
let named =
  [ "open_drain", open_drain
  ; "pins_now", pins_now
  ; "out_set", out_set
  ; "out_clear", out_clear
  ; "drive_set", drive_set
  ; "drive_clear", drive_clear
  ]
  @ List.concat_map (List.range 0 Params.num_crcs) ~f:(fun crc ->
    List.map Crc_reg.all ~f:(fun reg ->
      sprintf "crc%d.%s" crc (Crc_reg.name reg), Crc_reg.addr ~crc reg))
;;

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
