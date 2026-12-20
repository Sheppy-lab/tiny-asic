(* The chip's top level: Tiny Tapeout's fixed pin interface. *)
open! Core
open! Hardcaml
open! Signal

let module_name = "tt_um_sheppylab_protocol_emulator"
let clock_hz = 50_000_000
let baud = 115_200

(* uo_out[4] is wired to the demo board microcontroller's UART receiver. *)
let uart_tx_pin = 4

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

let create
  ?(clocks_per_bit = Float.iround_nearest_exn (Float.of_int clock_hz /. Float.of_int baud))
  scope
  ({ clk; rst_n; ena = _; ui_in = _; uio_in = _ } : _ I.t)
  : _ O.t
  =
  (* [rst_n] comes from a pad and is not synchronous to [clk]. Two flip-flops turn it into
     a clean, active-high synchronous clear. *)
  let%hw clear = pipeline (Reg_spec.create ~clock:clk ()) ~n:2 ~:rst_n in
  let greeter =
    Greeter.hierarchical ~clocks_per_bit scope { clocking = { clock = clk; clear } }
  in
  let uo_out =
    List.init 8 ~f:(fun pin -> if pin = uart_tx_pin then greeter.tx else gnd) |> concat_lsb
  in
  { uo_out; uio_out = zero 8; uio_oe = zero 8 }
;;
