(** The chip's top level: Tiny Tapeout's fixed pin interface. *)

open! Core
open! Hardcaml

(** The Verilog module name. Tiny Tapeout requires the [tt_um_] prefix. *)
val module_name : string

val clock_hz : int
val baud : int
val uart_tx_pin : int

module I : sig
  type 'a t =
    { clk : 'a
    ; rst_n : 'a (** Active-low reset, asynchronous to [clk]. *)
    ; ena : 'a (** High while the design is selected. Unused. *)
    ; ui_in : 'a (** Dedicated inputs. *)
    ; uio_in : 'a (** Bidirectional pins, input path. *)
    }
  [@@deriving hardcaml]
end

module O : sig
  type 'a t =
    { uo_out : 'a (** Dedicated outputs. *)
    ; uio_out : 'a (** Bidirectional pins, output path. *)
    ; uio_oe : 'a (** Bidirectional pins, output enable (1 = drive). *)
    }
  [@@deriving hardcaml]
end

(** [clocks_per_bit] defaults to [clock_hz / baud]; tests pass a small value to keep
    simulations short. *)
val create : ?clocks_per_bit:int -> Scope.t -> Signal.t I.t -> Signal.t O.t
