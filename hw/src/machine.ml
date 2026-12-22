(* The engine and its program memory.

   The memory has two parts behind the engine's one port. Every word is kept in two IHP
   memory blocks of 256 x 16 bits: one holds the low half of each word, the other the high
   half. The first [Params.program_flop_words] words are kept in flip-flops as well, and
   are read from there, so a program that stays below that address runs even if the
   blocks do not work on the real chip. The halves can be written one at a time, which is
   how a thread writes the memory as data.

   The blocks are clocked on the falling edge of the clock. They take the address half a
   cycle after the engine has set it and give the word in the second half of the cycle;
   an ordinary register picks the word up on the next rising edge. The engine therefore
   has the word one cycle after it gave the address, just as with a memory of
   flip-flops, and the blocks' inputs are steady well before and after the edge on which
   they are used. *)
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

(** How the memory blocks are described. *)
module Blocks = struct
  type t =
    | Model (** in plain RTL: what the tests in hw/ simulate *)
    | Macros (** as instances of the IHP macro: what goes on the chip *)
end

(* The macro. Its ports and what they do are in the model IHP ships with it, a copy of
   which is in test/sram_model. *)
let block_name = "RM_IHPSG13_1P_256x16_c2_bm_bist"
let block_words = 256
let block_bits = 16
let blocks_per_word = instruction_bits / block_bits
let block_bits_per_word = blocks_per_word * block_bits

(** One block, holding [block_bits] of every word. It writes when [write] is high and
    reads otherwise. *)
let block ~instance ~clock ~address ~write ~wdata =
  let unused_bist width = zero width in
  Instantiation.output
    (Instantiation.create
       ()
       ~name:block_name
       ~instance
       ~inputs:
         [ "A_CLK", clock
         ; "A_MEN", vdd
         ; "A_WEN", write
         ; "A_REN", ~:write
         ; "A_ADDR", address
         ; "A_DIN", wdata
         ; "A_DLY", vdd (* the datasheet's setting *)
         ; "A_BM", ones block_bits (* write every bit *)
         ; "A_BIST_CLK", unused_bist 1
         ; "A_BIST_EN", unused_bist 1
         ; "A_BIST_MEN", unused_bist 1
         ; "A_BIST_WEN", unused_bist 1
         ; "A_BIST_REN", unused_bist 1
         ; "A_BIST_ADDR", unused_bist (width address)
         ; "A_BIST_DIN", unused_bist block_bits
         ; "A_BIST_BM", unused_bist block_bits
         ]
       ~outputs:[ "A_DOUT", block_bits ])
    "A_DOUT"
;;

let () =
  assert (Params.program_words = block_words);
  assert (block_bits_per_word = instruction_bits);
  assert (Int.is_pow2 Params.program_flop_words);
  assert (Params.program_flop_words < Params.program_words)
;;

let create ?(blocks = Blocks.Model) scope ({ clocking; pins; host } : _ I.t) : _ O.t =
  let program_rdata = wire instruction_bits in
  let engine = Engine.hierarchical scope { clocking; pins; host; program_rdata } in
  let clock = clocking.clock in
  let write = engine.program.write in
  let wdata = engine.program.wdata in
  let half index v = v.:[((index + 1) * block_bits) - 1, index * block_bits] in
  let halves f = List.init blocks_per_word ~f |> concat_lsb in
  let%hw address = engine.program.addr.:[Int.ceil_log2 Params.program_words - 1, 0] in
  (* {1 The words in flip-flops} *)
  let flop_address_bits = Int.ceil_log2 Params.program_flop_words in
  let flop_address = address.:[flop_address_bits - 1, 0] in
  let%hw in_flops = address.:[width address - 1, flop_address_bits] ==:. 0 in
  let flop_word =
    halves (fun index ->
      (multiport_memory
         ~name:[%string "program_flops_%{index#Int}"]
         Params.program_flop_words
         ~write_ports:
           [| { write_clock = clock
              ; write_address = flop_address
              ; write_enable = write.:(index) &: in_flops
              ; write_data = half index wdata
              }
           |]
         ~read_addresses:[| flop_address |]).(0))
  in
  (* {1 The words in memory blocks} *)
  let%hw block_word =
    match blocks with
    | Model ->
      (* What the blocks give the register below, cycle for cycle, with one clock edge.
         A block that writes does not read: its output stays what it last read. So the
         tests fail if the engine ever uses the word of a cycle that wrote. *)
      halves (fun index ->
        let write = write.:(index) in
        let read =
          (multiport_memory
             ~name:[%string "program_block_%{index#Int}"]
             block_words
             ~write_ports:
               [| { write_clock = clock
                  ; write_address = address
                  ; write_enable = write
                  ; write_data = half index wdata
                  }
               |]
             ~read_addresses:[| address |]).(0)
        in
        let last_read = wire block_bits in
        let output = mux2 write last_read read in
        last_read <-- reg (Reg_spec.create ~clock ()) output;
        output)
    | Macros ->
      let%hw block_clock = ~:clock in
      List.init blocks_per_word ~f:(fun index ->
        block
          ~instance:[%string "program_block_%{index#Int}"]
          ~clock:block_clock
          ~address
          ~write:write.:(index)
          ~wdata:(half index wdata))
      |> concat_lsb
  in
  (* {1 The word the engine asked for}

     No reset: after a reset this holds nothing the engine uses until a word has been
     read. *)
  program_rdata <-- reg (Reg_spec.create ~clock ()) (mux2 in_flops flop_word block_word);
  { pin_out = engine.pin_out
  ; pin_oe = engine.pin_oe
  ; host_rdata = engine.host_rdata
  ; state = engine.state
  }
;;

let hierarchical ?blocks scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"machine" (create ?blocks)
;;
