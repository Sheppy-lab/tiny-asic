(** Sends {!message} over UART, forever. This is the pipeline test design. *)

open! Core
open! Hardcaml

module I : sig
  type 'a t = { clocking : 'a Clocking.t } [@@deriving hardcaml]
end

module O : sig
  type 'a t = { tx : 'a } [@@deriving hardcaml]
end

val message : string
val create : clocks_per_bit:int -> Scope.t -> Signal.t I.t -> Signal.t O.t
val hierarchical : clocks_per_bit:int -> Scope.t -> Signal.t I.t -> Signal.t O.t
