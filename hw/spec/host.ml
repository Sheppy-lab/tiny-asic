(* What the host sees: registers of up to 32 bits at 12-bit addresses.

   The host is whatever sets the machine up and exchanges data with its threads, such as
   a microcontroller. It makes at most one access per clock cycle, and an access never
   has to wait.

   {v
   0x000-0x0FF  the configuration space of cfg.ml, exactly as threads see it
   0x100+t      thread t: write to start or stop it, read its status
   0x110+t      thread t's FIFOs: write sends it a word, read takes a word it sent
   0x118        which FIFOs can be read and written, for all threads at once
   0x119        which threads have lost a word the host sent while their FIFO was full
   0x11A        how many words wait in each thread's FIFO to the host
   0x11B        how many words wait in each thread's FIFO from the host
   0x120+s      entry s of the schedule: the thread that fetches in slot s
   0x400+a      word a of the program memory, which repeats every 256 words
   v}

   In the cycle of a host access:
   - a thread instruction that reads or writes the configuration space waits, if the host
     access is to the configuration space too;
   - no instruction is fetched, if the host access is to the program memory. *)

open! Core

let addr_bits = 12
let data_bits = 32

module Op = struct
  type t =
    | Write of
        { addr : int
        ; data : int
        }
    | Read of { addr : int }
  [@@deriving sexp_of, compare, equal]
end

let cfg_size = 0x100
let thread_ctrl ~thread = 0x100 + thread
let fifo ~thread = 0x110 + thread
let fifo_status = 0x118
let fifo_lost = 0x119
let fifo_levels_to_host = 0x11A
let fifo_levels_from_host = 0x11B
let slot ~index = 0x120 + index
let program ~addr = 0x400 + addr

(** What the host writes to a thread's control register. *)
module Thread_ctrl = struct
  type t =
    { run : bool
    (** true: reset the thread and start it at [pc]. false: stop it where it is. *)
    ; flush : bool (** also empty both of its FIFOs *)
    ; keep : bool
    (** leave the thread as it is, running or stopped, whatever [run] and [pc] say: with
        this, the write does nothing but [flush] *)
    ; pc : int
    }
  [@@deriving sexp_of, compare, equal]

  let start ~pc = { run = true; flush = true; keep = false; pc }
  let stop = { run = false; flush = false; keep = false; pc = 0 }
  let flush_only = { run = false; flush = true; keep = true; pc = 0 }

  (* The pc is in the low bits. *)
  let run_bit = 15
  let flush_bit = 14
  let keep_bit = 13

  let to_int { run; flush; keep; pc } =
    (Bool.to_int run lsl run_bit)
    lor (Bool.to_int flush lsl flush_bit)
    lor (Bool.to_int keep lsl keep_bit)
    lor (pc land Params.pc_mask)
  ;;

  let of_int v =
    { run = (v lsr run_bit) land 1 = 1
    ; flush = (v lsr flush_bit) land 1 = 1
    ; keep = (v lsr keep_bit) land 1 = 1
    ; pc = v land Params.pc_mask
    }
  ;;
end

(** What the host reads from a thread's control register. *)
module Thread_status = struct
  type t =
    { enabled : bool
    ; halted : bool (** stopped itself, with [halt] or an illegal instruction *)
    ; fault : bool (** ... it was an illegal instruction *)
    ; overrun : bool (** was late for a deadline at least once *)
    ; sealed : bool (** is waiting for a deadline *)
    ; armed : bool (** has a deadline pending *)
    ; pc : int
    }
  [@@deriving sexp_of, compare, equal]

  module Bit = struct
    let enabled = 15
    let halted = 14
    let fault = 13
    let overrun = 12
    let sealed = 11
    let armed = 10
  end

  (* The pc is in the low bits. *)
  let to_int { enabled; halted; fault; overrun; sealed; armed; pc } =
    (Bool.to_int enabled lsl Bit.enabled)
    lor (Bool.to_int halted lsl Bit.halted)
    lor (Bool.to_int fault lsl Bit.fault)
    lor (Bool.to_int overrun lsl Bit.overrun)
    lor (Bool.to_int sealed lsl Bit.sealed)
    lor (Bool.to_int armed lsl Bit.armed)
    lor (pc land Params.pc_mask)
  ;;

  let of_int v =
    let bit i = (v lsr i) land 1 = 1 in
    { enabled = bit Bit.enabled
    ; halted = bit Bit.halted
    ; fault = bit Bit.fault
    ; overrun = bit Bit.overrun
    ; sealed = bit Bit.sealed
    ; armed = bit Bit.armed
    ; pc = v land Params.pc_mask
    }
  ;;
end

(** Reading a thread's FIFO register gives the word it sent, with this bit set; or zero
    if it has sent nothing. *)
let fifo_valid = 1 lsl 16

(** The FIFO status register. Bit [t]: thread [t] has sent a word that can be read. Bit
    [8 + t]: thread [t] can be sent a word. *)
module Fifo_status = struct
  let readable ~thread = 1 lsl thread
  let writable ~thread = 1 lsl (Params.num_threads + thread)
end

(** The lost-words register. Bit [t]: the host wrote a word to thread [t]'s FIFO while it
    was full, and the word was dropped. Reading the register clears it. *)
module Fifo_lost = struct
  let lost ~thread = 1 lsl thread
end

(** The two FIFO level registers: four bits for each thread, thread 0 in the lowest,
    giving the number of words waiting in its FIFO, 0 to [Params.fifo_depth]. *)
module Fifo_levels = struct
  let bits = 4
  let of_counts counts = Array.foldi counts ~init:0 ~f:(fun thread acc n -> acc lor (n lsl (bits * thread)))
  let count v ~thread = (v lsr (bits * thread)) land ((1 lsl bits) - 1)
end
