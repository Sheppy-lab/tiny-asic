(* Low-speed USB as it is on the wire, for the tests: what a PC sends and what it accepts.

   Written from the USB 2.0 specification (chapters 7 and 8), and deliberately without
   using anything of the chip's: the CRCs here are the shift registers the specification
   draws, not the chip's CRC objects. *)

open! Core

(** The state of the pair of wires. At low speed J, the idle state, is D- high and D+
    low; K is the opposite; SE0 is both low. *)
module Line = struct
  type t =
    | J
    | K
    | Se0
    | Se1 (** both high: never valid *)
  [@@deriving sexp_of, compare, equal]

  (** As two pins: bit 0 is D+, bit 1 is D-. *)
  let to_pins = function
    | J -> 0b10
    | K -> 0b01
    | Se0 -> 0b00
    | Se1 -> 0b11
  ;;

  let of_pins pins =
    match pins land 0b11 with
    | 0b10 -> J
    | 0b01 -> K
    | 0b00 -> Se0
    | _ -> Se1
  ;;

  let to_char = function
    | J -> 'J'
    | K -> 'K'
    | Se0 -> '0'
    | Se1 -> '1'
  ;;
end

module Pid = struct
  type t =
    | Out
    | In
    | Setup
    | Data0
    | Data1
    | Ack
    | Nak
    | Stall
  [@@deriving sexp_of, compare, equal, enumerate]

  (** The four-bit code. On the wire it is followed by its complement. *)
  let code = function
    | Out -> 0b0001
    | In -> 0b1001
    | Setup -> 0b1101
    | Data0 -> 0b0011
    | Data1 -> 0b1011
    | Ack -> 0b0010
    | Nak -> 0b1010
    | Stall -> 0b1110
  ;;

  let to_byte t = code t lor ((code t lxor 0xF) lsl 4)
  let of_byte byte = List.find all ~f:(fun t -> to_byte t = byte)
end

(** Bits in the order they are sent: every field goes least significant bit first. *)
let bits_of_int value ~count = List.init count ~f:(fun i -> (value lsr i) land 1 = 1)

let bits_of_bytes bytes = List.concat_map bytes ~f:(bits_of_int ~count:8)

let int_of_bits bits =
  List.foldi bits ~init:0 ~f:(fun i acc bit -> if bit then acc lor (1 lsl i) else acc)
;;

let bytes_of_bits bits = List.chunks_of bits ~length:8 |> List.map ~f:int_of_bits

(** A CRC as the specification describes it: a shift register that starts as all ones;
    each bit sent is compared with the register's top bit while the register shifts
    left, and the polynomial is exclusive-ored in if they differ. The CRC sent is the
    register's complement, top bit first. Returns those bits in the order sent. *)
let crc ~width ~poly bits =
  let mask = (1 lsl width) - 1 in
  let register =
    List.fold bits ~init:mask ~f:(fun register bit ->
      let top = (register lsr (width - 1)) land 1 = 1 in
      let shifted = (register lsl 1) land mask in
      if Bool.( <> ) top bit then shifted lxor poly else shifted)
  in
  List.init width ~f:(fun i -> (lnot register lsr (width - 1 - i)) land 1 = 1)
;;

let crc5 = crc ~width:5 ~poly:0b00101
let crc16 = crc ~width:16 ~poly:0x8005

(** What is left in such a register when it has also been fed a correct CRC. *)
let crc16_is_good bits =
  (* Feeding the complement of the register leaves a constant; easier to recompute. *)
  let n = List.length bits in
  n >= 16
  &&
  let data, sent = List.split_n bits (n - 16) in
  List.equal Bool.equal (crc16 data) sent
;;

(** A packet's bits after the sync pattern, in the order sent. *)
module Packet = struct
  type t =
    | Token of
        { pid : Pid.t
        ; address : int
        ; endpoint : int
        }
    | Data of
        { pid : Pid.t
        ; bytes : int list
        }
    | Handshake of Pid.t
  [@@deriving sexp_of, compare, equal]

  let pid_bits pid = bits_of_int (Pid.to_byte pid) ~count:8

  let bits = function
    | Token { pid; address; endpoint } ->
      let fields = bits_of_int address ~count:7 @ bits_of_int endpoint ~count:4 in
      pid_bits pid @ fields @ crc5 fields
    | Data { pid; bytes } ->
      let data = bits_of_bytes bytes in
      pid_bits pid @ data @ crc16 data
    | Handshake pid -> pid_bits pid
  ;;

  (** The reverse, for what a device sent. Checks the PID's complement and the CRC. *)
  let of_bits bits =
    let open Or_error.Let_syntax in
    let%bind () =
      if List.length bits >= 8 && List.length bits % 8 = 0
      then Ok ()
      else Or_error.errorf "a packet of %d bits" (List.length bits)
    in
    let pid_bits, rest = List.split_n bits 8 in
    let%bind pid =
      match Pid.of_byte (int_of_bits pid_bits) with
      | Some pid -> Ok pid
      | None -> Or_error.errorf "no such PID: %02x" (int_of_bits pid_bits)
    in
    match pid with
    | Ack | Nak | Stall ->
      if List.is_empty rest
      then Ok (Handshake pid)
      else Or_error.error_string "a handshake with something after it"
    | Data0 | Data1 ->
      if crc16_is_good rest
      then Ok (Data { pid; bytes = bytes_of_bits (List.take rest (List.length rest - 16)) })
      else Or_error.error_string "data with a bad CRC"
    | Out | In | Setup -> Or_error.error_string "a token from a device"
  ;;
end

(** The sync pattern: seven zeros and a one. *)
let sync = bits_of_int 0x80 ~count:8

(** Adds a zero after every run of six ones. The run can begin in the sync pattern. *)
let stuff bits =
  let rec go bits ~ones acc =
    match bits with
    | [] -> List.rev acc
    | true :: rest ->
      if ones = 5 then go rest ~ones:0 (false :: true :: acc) else go rest ~ones:(ones + 1) (true :: acc)
    | false :: rest -> go rest ~ones:0 (false :: acc)
  in
  go bits ~ones:0 []
;;

(** Removes them again, insisting that each is there. *)
let unstuff bits =
  let rec go bits ~ones acc =
    match bits with
    | [] -> Ok (List.rev acc)
    | bit :: rest when ones = 6 ->
      if bit then Or_error.error_string "seven ones in a row" else go rest ~ones:0 acc
    | true :: rest -> go rest ~ones:(ones + 1) (true :: acc)
    | false :: rest -> go rest ~ones:0 (false :: acc)
  in
  go bits ~ones:0 []
;;

(** The line state during each bit time of a packet whose bits (sync pattern and stuffed
    bits included) are [bits], to the end of packet: two bit times of SE0 and one of J.
    A zero is a change of state, a one is none; the line is at J before the packet. *)
let line_states_of_bits bits =
  let rec nrzi bits ~(line : Line.t) acc =
    match bits with
    | [] -> List.rev acc
    | bit :: rest ->
      let line : Line.t =
        if bit
        then line
        else (
          match line with
          | J -> K
          | K | Se0 | Se1 -> J)
      in
      nrzi rest ~line (line :: acc)
  in
  nrzi bits ~line:J [] @ [ Line.Se0; Se0; J ]
;;

(** The same for a packet, as a PC sends it. *)
let line_states packet = line_states_of_bits (stuff (sync @ Packet.bits packet))

(** The reverse: the packet in a list of line states, one per bit time, that starts
    with the first bit of a sync pattern and ends before the end of packet. *)
let packet_of_line_states states =
  let open Or_error.Let_syntax in
  let rec bits states ~(line : Line.t) acc =
    match (states : Line.t list) with
    | [] -> Ok (List.rev acc)
    | (Se0 | Se1) :: _ -> Or_error.error_string "both wires at the same level inside a packet"
    | state :: rest -> bits rest ~line:state (Line.equal state line :: acc)
  in
  let%bind stuffed = bits states ~line:J [] in
  let%bind all = unstuff stuffed in
  let%bind () =
    if List.length all >= 8 && List.equal Bool.equal (List.take all 8) sync
    then Ok ()
    else Or_error.error_string "no sync pattern"
  in
  Packet.of_bits (List.drop all 8)
;;
