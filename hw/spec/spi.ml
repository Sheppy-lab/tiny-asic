(* How the host reaches its registers (host.ml) over SPI.

   The chip is an SPI slave in mode 0: the clock idles low, both sides sample on its
   rising edge, bytes go most significant bit first. A transaction lasts while the chip
   select is low.

   The host first sends two bytes, a command:

   {v
   bit 15     1: write, 0: read
   bit 14     1: words are 16 bits, 0: words are 32 bits
   bit 13     1: the address goes up by one after each word, 0: it stays
   bit 12     0
   bits 11-0  address
   v}

   then any number of words, most significant byte first.

   - Writing: the host sends each word. The register is written when the word's last bit
     arrives.
   - Reading: the host sends one byte of anything, then clocks the word out, and so on
     for each word. The register is read when that first byte begins, so a FIFO gives up
     a word only if the host has started to read it.

   16-bit words carry the low half of the register; the high half is written as zero.
   A 16-bit read of a FIFO therefore leaves out the bit that says a word was there
   (host.ml), and an empty FIFO looks like a word of zero: read the FIFO status first, or
   use 32-bit words.

   The SPI clock must be no faster than an eighth of the chip's clock. *)

open! Core

module Command = struct
  type t =
    { write : bool
    ; narrow : bool (** 16-bit words *)
    ; increment : bool
    ; addr : int
    }
  [@@deriving sexp_of, compare, equal]

  let bits = 16
  let write_bit = 15
  let narrow_bit = 14
  let increment_bit = 13

  let to_int { write; narrow; increment; addr } =
    (Bool.to_int write lsl write_bit)
    lor (Bool.to_int narrow lsl narrow_bit)
    lor (Bool.to_int increment lsl increment_bit)
    lor (addr land ((1 lsl Host.addr_bits) - 1))
  ;;
end

(** Bytes the host clocks before each word it reads. *)
let read_turnaround_bytes = 1

let word_bytes ~narrow = if narrow then 2 else 4

let big_endian value ~bytes =
  List.init bytes ~f:(fun i -> (value lsr (8 * (bytes - 1 - i))) land 0xFF)
;;

let of_big_endian bytes = List.fold bytes ~init:0 ~f:(fun acc byte -> (acc lsl 8) lor byte)

(** The bytes the host sends to write [words] starting at [addr]. *)
let write_bytes ?(narrow = false) ?(increment = false) ~addr words =
  big_endian (Command.to_int { write = true; narrow; increment; addr }) ~bytes:2
  @ List.concat_map words ~f:(big_endian ~bytes:(word_bytes ~narrow))
;;

(** The bytes the host sends to read [count] words starting at [addr]. *)
let read_bytes ?(narrow = false) ?(increment = false) ~addr ~count () =
  big_endian (Command.to_int { write = false; narrow; increment; addr }) ~bytes:2
  @ List.init (count * (read_turnaround_bytes + word_bytes ~narrow)) ~f:(fun _ -> 0)
;;

(** The words in what the host received during a read transaction, given all the bytes
    it received, from the first byte of the command on. *)
let words_read ?(narrow = false) received =
  List.drop received 2
  |> List.chunks_of ~length:(read_turnaround_bytes + word_bytes ~narrow)
  |> List.map ~f:(fun chunk -> of_big_endian (List.drop chunk read_turnaround_bytes))
;;
