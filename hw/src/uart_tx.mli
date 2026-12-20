(** An 8N1 UART transmitter. *)

open! Core
open! Hardcaml

module I : sig
  type 'a t =
    { clocking : 'a Clocking.t
    ; data : 'a (** The byte to send. *)
    ; valid : 'a (** Starts a frame when [ready] is high. *)
    }
  [@@deriving hardcaml]
end

module O : sig
  type 'a t =
    { tx : 'a (** The serial line. Idles high. *)
    ; ready : 'a (** High when no frame is in progress. *)
    }
  [@@deriving hardcaml]
end

(** [clocks_per_bit] is the clock frequency divided by the baud rate. *)
val create : clocks_per_bit:int -> Scope.t -> Signal.t I.t -> Signal.t O.t

val hierarchical : clocks_per_bit:int -> Scope.t -> Signal.t I.t -> Signal.t O.t
