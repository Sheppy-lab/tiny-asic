(* The host's SPI link: turns SPI transactions into accesses to the host's registers.
   The protocol is described in hw/spec/spi.ml.

   The SPI clock is not used as a clock. The three SPI inputs are sampled with the chip's
   clock, and things happen when a rising edge of the SPI clock is seen. The output
   changes a few cycles after such an edge, well before the next one. *)
open! Core
open! Hardcaml
open! Signal
open Spec

module I = struct
  type 'a t =
    { clocking : 'a State.Clocking.t
    ; cs_n : 'a
    ; sck : 'a
    ; mosi : 'a
    ; rdata : 'a [@bits Host.data_bits]
    (** what the access of the previous cycle read *)
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { miso : 'a
    ; active : 'a (** a transaction is in progress *)
    ; host : 'a Engine.Host_bus.t
    }
  [@@deriving hardcaml]
end

module Phase = struct
  type t =
    | Command
    | Write_word
    | Read_turnaround
    | Read_word
  [@@deriving sexp_of, compare ~localize, enumerate]
end

let create scope ({ clocking; cs_n; sck; mosi; rdata } : _ I.t) : _ O.t =
  let spec = State.Clocking.to_spec clocking in
  (* Two flip-flops bring each input into the chip's clock domain. *)
  let synchronise ?(idle = Bits.gnd) pin = reg spec ~reset_to:idle (reg spec ~reset_to:idle pin) in
  let%hw active = ~:(synchronise ~idle:Bits.vdd cs_n) in
  let%hw sck = synchronise sck in
  let%hw mosi = synchronise mosi in
  let%hw rise = active &: sck &: ~:(reg spec sck) in
  let open Always in
  let%hw.State_machine phase = State_machine.create (module Phase) spec in
  let%hw_var count = Variable.reg spec ~width:5 in
  let%hw_var shift_in = Variable.reg spec ~width:Host.data_bits in
  let%hw_var shift_out = Variable.reg spec ~width:Host.data_bits in
  let%hw_var write = Variable.reg spec ~width:1 in
  let%hw_var narrow = Variable.reg spec ~width:1 in
  let%hw_var increment = Variable.reg spec ~width:1 in
  let%hw_var flag = Variable.reg spec ~width:1 in
  let%hw_var addr = Variable.reg spec ~width:Host.addr_bits in
  (* The access, on the bus for one cycle. *)
  let%hw_var host_valid = Variable.reg spec ~width:1 in
  let%hw_var host_write = Variable.reg spec ~width:1 in
  let%hw_var host_wdata = Variable.reg spec ~width:Host.data_bits in
  let%hw_var host_addr = Variable.reg spec ~width:Host.addr_bits in
  let shifted = shift_in.value.:[Host.data_bits - 2, 0] @: mosi in
  let half = Host.data_bits / 2 in
  let last_bit_of_word = mux2 narrow.value (count.value ==:. half - 1) (count.value ==:. Host.data_bits - 1) in
  let next_addr = addr.value +: uresize increment.value ~width:Host.addr_bits in
  let access ~is_write =
    [ host_valid <-- vdd; host_write <-- of_bool is_write; host_addr <-- addr.value ]
  in
  (* The word read arrives the cycle after the access is on the bus. *)
  let%hw read_done = reg spec (host_valid.value &: ~:(host_write.value)) in
  compile
    [ host_valid <-- gnd
    ; when_
        read_done
        [ shift_out
          <-- mux2 narrow.value (rdata.:[half - 1, 0] @: zero half) rdata
        ; flag <-- rdata.:(Spi.flag_bit)
        ]
    ; when_
        rise
        [ shift_in <-- shifted
        ; count <-- count.value +:. 1
        ; phase.switch
            [ ( Command
              , [ when_
                    (count.value ==:. Spi.Command.bits - 1)
                    [ write <-- shifted.:(Spi.Command.write_bit)
                    ; narrow <-- shifted.:(Spi.Command.narrow_bit)
                    ; increment <-- shifted.:(Spi.Command.increment_bit)
                    ; addr <-- shifted.:[Host.addr_bits - 1, 0]
                    ; count <--. 0
                    ; if_
                        shifted.:(Spi.Command.write_bit)
                        [ phase.set_next Write_word ]
                        [ phase.set_next Read_turnaround ]
                    ]
                ] )
            ; ( Write_word
              , [ when_
                    last_bit_of_word
                    (access ~is_write:true
                     @ [ host_wdata
                         <-- mux2
                               narrow.value
                               (uresize shifted.:[half - 1, 0] ~width:Host.data_bits)
                               shifted
                       ; addr <-- next_addr
                       ; count <--. 0
                       ])
                ] )
            ; ( Read_turnaround
              , [ when_ (count.value ==:. 0) (access ~is_write:false)
                ; when_
                    (count.value ==:. (8 * Spi.read_turnaround_bytes) - 1)
                    [ count <--. 0; phase.set_next Read_word ]
                ] )
            ; ( Read_word
              , [ shift_out <-- sll shift_out.value ~by:1
                ; when_
                    last_bit_of_word
                    [ addr <-- next_addr; count <--. 0; phase.set_next Read_turnaround ]
                ] )
            ]
        ]
    ; when_ ~:active [ phase.set_next Command; count <--. 0 ]
    ];
  (* The flag goes out as the last bit of the turnaround, the word after it. *)
  let last_bit_of_turnaround =
    phase.is Read_turnaround &: (count.value ==:. (8 * Spi.read_turnaround_bytes) - 1)
  in
  { miso =
      reg
        spec
        ((phase.is Read_word &: msb shift_out.value) |: (last_bit_of_turnaround &: flag.value))
  ; active
  ; host =
      { valid = host_valid.value
      ; write = host_write.value
      ; addr = host_addr.value
      ; wdata = host_wdata.value
      }
  }
;;

let hierarchical scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ~scope ~name:"spi_host" create
;;
