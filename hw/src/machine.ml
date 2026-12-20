(* The engine with a program memory described in plain RTL. On the chip the memory is an
   SRAM macro instead; this version is what the tests simulate. *)
open! Core
open! Hardcaml
open! Signal
open Spec
open State

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; pins : 'a [@bits pin_bits]
    ; host : 'a Engine.Host_bus.t
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { pin_out : 'a [@bits pin_bits]
    ; pin_oe : 'a [@bits bidirectional_bits]
    ; host_rdata : 'a [@bits Host.data_bits]
    ; state : 'a Engine.All_state.t
    }
  [@@deriving hardcaml]
end

let create scope ({ clocking; pins; host } : _ I.t) : _ O.t =
  let program_rdata = wire instruction_bits in
  let engine = Engine.hierarchical scope { clocking; pins; host; program_rdata } in
  let clock = Clocking.clock clocking in
  let read =
    Ram.create
      ~name:"program_memory"
      ~collision_mode:Read_before_write
      ~size:Params.program_words
      ~write_ports:
        [| { write_clock = clock
           ; write_address = engine.program.addr
           ; write_enable = engine.program.write
           ; write_data = engine.program.wdata
           }
        |]
      ~read_ports:
        [| { read_clock = clock
           ; read_address = engine.program.addr
           ; read_enable = ~:(engine.program.write)
           }
        |]
      ()
  in
  program_rdata <-- read.(0);
  { pin_out = engine.pin_out
  ; pin_oe = engine.pin_oe
  ; host_rdata = engine.host_rdata
  ; state = engine.state
  }
;;
