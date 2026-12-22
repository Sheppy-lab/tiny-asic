(* Sizes of the machine. The reference model, the assembler and the hardware all take
   them from here. *)

open! Core

(** Hardware threads sharing the one datapath. *)
let num_threads = 8

(** Clock objects. *)
let num_clocks = 8

(** CRC objects. *)
let num_crcs = 2

(** Registers per thread: x, y, isr, osr. *)
let num_regs = 4

(** Width of a register, a duration and a clock period. *)
let word_bits = 16

let word_mask = (1 lsl word_bits) - 1

(** Width of a program address. *)
let pc_bits = 10

let pc_mask = (1 lsl pc_bits) - 1

(** Words of program memory. A program address reaches further than that: the memory
    repeats every [program_words], so address 256 is word 0 again. *)
let program_words = 256

(** A thread can also read and write the program memory as data, in cells of [word_bits].
    Each word holds two: cell [2 * a] is the low half of word [a], cell [2 * a + 1] the
    high half. Like program addresses, cell numbers repeat, every [memory_cells]. *)
let memory_cells = 2 * program_words

(** The first words of the program memory are built from flip-flops, the rest from memory
    blocks. A program that stays below this address needs nothing but ordinary logic to
    run. *)
let program_flop_words = 16

(** Pins a program can name. As outputs: 0-7 are the bidirectional pins (uio), 8-15 the
    output pins (uo). As inputs: 0-7 are the bidirectional pins, 8-15 the input pins (ui). *)
let num_pins = 16

let num_bidirectional_pins = 8

(** Entries in the schedule: one entry is one clock cycle, and names the thread that
    fetches an instruction in that cycle. *)
let num_slots = 16

(** Words in each FIFO between the host and a thread. *)
let fifo_depth = 4
