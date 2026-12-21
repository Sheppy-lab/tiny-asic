(* The chip's top level: the machine and its SPI link, behind Tiny Tapeout's fixed pins.

   {v
   ui_in[0]   SPI chip select, active low      (host link)
   ui_in[1]   SPI clock
   ui_in[2]   SPI data in
   uo_out[3]  SPI data out, while chip select is low
   v}

   Everything else belongs to the programs. As inputs, pins 0-7 are uio[7:0] and pins
   8-15 are ui_in[7:0] (the SPI pins included: a program can watch them). As outputs,
   pins 0-7 are uio[7:0] and pins 8-15 are uo_out[7:0]. *)
open! Core
open! Hardcaml
open! Signal
open Spec

let module_name = "tt_um_sheppylab_protocol_emulator"
let clock_hz = 50_000_000
let spi_cs_n_pin = 0
let spi_sck_pin = 1
let spi_mosi_pin = 2
let spi_miso_pin = 3

module I = struct
  type 'a t =
    { clk : 'a
    ; rst_n : 'a
    ; ena : 'a
    ; ui_in : 'a [@bits 8]
    ; uio_in : 'a [@bits 8]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { uo_out : 'a [@bits 8]
    ; uio_out : 'a [@bits 8]
    ; uio_oe : 'a [@bits 8]
    }
  [@@deriving hardcaml]
end

(** What the tests look at inside the chip. *)
module Debug = struct
  type 'a t =
    { reset : 'a
    ; host : 'a Engine.Host_bus.t
    ; host_rdata : 'a [@bits Host.data_bits]
    ; state : 'a Engine.All_state.t
    }
  [@@deriving hardcaml]
end

module O_with_debug = struct
  type 'a t =
    { pins : 'a O.t
    ; debug : 'a Debug.t
    }
  [@@deriving hardcaml]
end

let create_with_debug
  ?program_words
  scope
  ({ clk; rst_n; ena = _; ui_in; uio_in } : _ I.t)
  : _ O_with_debug.t
  =
  (* [rst_n] comes from a pad and is not synchronous to [clk]. The chip's reset starts the
     moment [rst_n] goes low, clock or no clock, and ends two clock edges after [rst_n]
     goes high, so that every register leaves reset on the same edge. *)
  let%hw released = pipeline (Reg_spec.create ~clock:clk ~reset:(~:rst_n) ()) ~n:2 vdd in
  let%hw reset = ~:released in
  let clocking = { State.Clocking.clock = clk; reset } in
  let host_rdata = wire Host.data_bits in
  let spi =
    Spi_host.hierarchical
      scope
      { clocking
      ; cs_n = ui_in.:(spi_cs_n_pin)
      ; sck = ui_in.:(spi_sck_pin)
      ; mosi = ui_in.:(spi_mosi_pin)
      ; rdata = host_rdata
      }
  in
  let machine =
    Machine.hierarchical ?program_words scope { clocking; pins = ui_in @: uio_in; host = spi.host }
  in
  host_rdata <-- machine.host_rdata;
  let uo_out =
    List.mapi (bits_lsb machine.pin_out.:[15, 8]) ~f:(fun pin level ->
      if pin = spi_miso_pin then mux2 spi.active spi.miso level else level)
    |> concat_lsb
  in
  { pins = { uo_out; uio_out = machine.pin_out.:[7, 0]; uio_oe = machine.pin_oe }
  ; debug = { reset; host = spi.host; host_rdata; state = machine.state }
  }
;;

let create ?program_words scope i = (create_with_debug ?program_words scope i).pins
