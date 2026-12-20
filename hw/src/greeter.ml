(* Sends a fixed message over UART, forever. This is the pipeline test design. *)
open! Core
open! Hardcaml
open! Signal

module I = struct
  type 'a t = { clocking : 'a Clocking.t } [@@deriving hardcaml]
end

module O = struct
  type 'a t = { tx : 'a } [@@deriving hardcaml]
end

let message = "Hello, Tiny Tapeout!\r\n"

let create ~clocks_per_bit scope ({ clocking } : _ I.t) : _ O.t =
  let length = String.length message in
  let index_width = address_bits_for length in
  let uart = Uart_tx.O.Of_signal.wires () in
  (* Offer the next character whenever the transmitter is free. *)
  let%hw index =
    Clocking.reg_fb clocking ~enable:uart.ready ~width:index_width ~f:(fun index ->
      mux2 (index ==:. length - 1) (zero index_width) (index +:. 1))
  in
  let%hw character = mux index (List.map (String.to_list message) ~f:of_char) in
  Uart_tx.O.Of_signal.assign
    uart
    (Uart_tx.hierarchical ~clocks_per_bit scope { clocking; data = character; valid = vdd });
  { tx = uart.tx }
;;

let hierarchical ~clocks_per_bit scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"greeter" (create ~clocks_per_bit)
;;
