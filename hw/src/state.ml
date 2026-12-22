(* The machine's registers, as records of signals. They mirror the records of the
   reference model (hw/spec/model.ml) field for field. *)
open! Core
open! Hardcaml
open Spec

let word_bits = Params.word_bits
let pin_bits = Params.num_pins
let bidirectional_bits = Params.num_bidirectional_pins
let pc_bits = Params.pc_bits
let clock_index_bits = Int.ceil_log2 Params.num_clocks
let thread_index_bits = Int.ceil_log2 Params.num_threads
let reg_index_bits = Int.ceil_log2 Params.num_regs
let pin_index_bits = Int.ceil_log2 Params.num_pins
let slot_index_bits = Int.ceil_log2 Params.num_slots
let fifo_count_bits = Int.ceil_log2 (Params.fifo_depth + 1)
let instruction_bits = 32

(** The chip's clock and reset. Every register is reset through its flip-flop's own reset
    pin: [reset] takes hold at once, with or without a clock. [Tt_top] makes sure it ends
    in step with the clock. *)
module Clocking = struct
  type 'a t =
    { clock : 'a
    ; reset : 'a
    }
  [@@deriving hardcaml]

  let to_spec { clock; reset } = Signal.Reg_spec.create ~clock ~reset ()
end

(** Changes a thread has staged, to be applied together on its deadline. *)
module Staged = struct
  type 'a t =
    { value : 'a [@bits pin_bits]
    ; mask : 'a [@bits pin_bits] (** output pins to change *)
    ; oe : 'a [@bits bidirectional_bits]
    ; oe_mask : 'a [@bits bidirectional_bits]
    (** bidirectional pins whose direction changes *)
    ; clock_valid : 'a (** bind the thread to [clock] *)
    ; clock : 'a [@bits clock_index_bits]
    ; restart : 'a (** and restart that clock's count *)
    }
  [@@deriving hardcaml]
end

module Thread = struct
  type 'a t =
    { enabled : 'a
    ; halted : 'a
    ; fault : 'a
    ; pc : 'a [@bits pc_bits]
    ; regs : 'a list [@length Params.num_regs] [@bits word_bits]
    ; clock : 'a [@bits clock_index_bits] (** the clock object the thread counts time in *)
    ; elapsed : 'a [@bits word_bits] (** ticks since the last deadline *)
    ; target : 'a [@bits word_bits] (** the next deadline is when [elapsed] reaches this *)
    ; armed : 'a (** a deadline is pending *)
    ; sealed : 'a (** the thread has finished its instant and waits for the deadline *)
    ; next_valid : 'a (** [next_dur] is the duration to start on that deadline *)
    ; next_dur : 'a [@bits word_bits]
    ; fresh : 'a (** the next commit happens at once and restarts time *)
    ; relaxed : 'a
    (** if the thread misses the pending deadline, time restarts instead of the thread
        being late *)
    ; overrun : 'a
    ; ev : 'a (** the tick that made the last deadline came from a pin edge *)
    ; snapshot : 'a [@bits pin_bits] (** the input pins as they were on the last deadline *)
    ; staged : 'a Staged.t
    }
  [@@deriving hardcaml]

  (** A thread that has just been reset: as signals, and as the registers' reset values. *)
  let reset () = { (Of_signal.zero ()) with fresh = Signal.vdd }

  let reset_value = { (map port_widths ~f:Bits.zero) with fresh = Bits.vdd }
end

module Clock = struct
  type 'a t =
    { limit : 'a [@bits word_bits]
    ; ctrl : 'a [@bits word_bits]
    ; phase : 'a [@bits word_bits]
    ; count : 'a [@bits word_bits]
    ; capture : 'a [@bits word_bits]
    ; out : 'a [@bits Isa.field_bits Cfg.Clock_out.Layout.all]
    (** the register of [Cfg.Clock_out] *)
    ; level : 'a (** the level the clock drives its pin to *)
    }
  [@@deriving hardcaml]
end

module Crc = struct
  type 'a t =
    { value : 'a [@bits word_bits]
    ; poly : 'a [@bits word_bits]
    ; ctrl : 'a [@bits Isa.field_bits Cfg.Crc_ctrl.Layout.all]
    }
  [@@deriving hardcaml]
end
