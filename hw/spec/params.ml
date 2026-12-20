(* Sizes of the machine. The reference model, the assembler and the hardware all take
   them from here. *)

open! Core

(** Hardware threads sharing the one datapath. *)
let num_threads = 8

(** Clock objects. *)
let num_clocks = 8

(** Registers per thread: x, y, isr, osr. *)
let num_regs = 4

(** Width of a register, a duration and a clock period. *)
let word_bits = 16

let word_mask = (1 lsl word_bits) - 1

(** Width of a program address. *)
let pc_bits = 10

let program_words = 1 lsl pc_bits
let pc_mask = program_words - 1

(** Pins a program can name. As outputs: 0-7 are the bidirectional pins (uio), 8-15 the
    output pins (uo). As inputs: 0-7 are the bidirectional pins, 8-15 the input pins (ui). *)
let num_pins = 16

let num_bidirectional_pins = 8

(** Entries in the schedule: one entry is one clock cycle, and names the thread that
    fetches an instruction in that cycle. *)
let num_slots = 16

(** Words in each FIFO between the host and a thread. *)
let fifo_depth = 4
