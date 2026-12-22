(* The SPI memory program against a model of an SPI master.

   Two threads: one watches chip select, and starts and stops the other with [start] and
   [stop]. The host does nothing after it has started the first. *)

open! Core
open Spec
open Harness

let cs = 4
let sck = 5
let mosi = 6
let miso = 7

(** What the bench needs of the chip. The tests here give it the reference model; the
    hardware's test gives it the hardware and the model side by side. *)
module Chip = struct
  type t =
    { model : Model.t (** where the outputs are read *)
    ; step : pins:int -> unit
    ; load : Asm.Program.t -> unit
    ; configure_clock : clock:int -> period:int -> Cfg.Clock_ctrl.t -> unit
    ; cfg_write : addr:int -> int -> unit
    ; host_write : addr:int -> int -> unit
    ; set_slot_table : int array -> unit
    ; start_thread : thread:int -> pc:int -> unit
    ; pop : thread:int -> int option (** takes a word the thread pushed, if there is one *)
    }

  let of_model model =
    { model
    ; step = (fun ~pins -> Model.step model ~pins)
    ; load = load model
    ; configure_clock = (fun ~clock ~period ctrl -> Model.configure_clock model ~clock ~period ctrl)
    ; cfg_write = (fun ~addr data -> Model.cfg_write model ~addr data)
    ; host_write = (fun ~addr data -> Model.host_write model ~addr ~data)
    ; set_slot_table = Model.set_slot_table model
    ; start_thread = (fun ~thread ~pc -> Model.start_thread model ~thread ~pc)
    ; pop = (fun ~thread -> Model.host_pop model ~thread)
    }
  ;;
end

(** An SPI master, mode 0, and the chip. *)
module Bench = struct
  type t =
    { chip : Chip.t
    ; model : Model.t
    ; half : int (** cycles in half a period of SCK *)
    ; lead : int (** cycles from chip select falling to the first rising edge of SCK *)
    ; mutable cs : bool
    ; mutable sck : bool
    ; mutable mosi : bool
    ; mutable driven_while_deselected : int
    ; mutable not_driven_when_read : int
    }

  let step t =
    let pins =
      (Bool.to_int t.cs lsl cs) lor (Bool.to_int t.sck lsl sck) lor (Bool.to_int t.mosi lsl mosi)
    in
    t.chip.step ~pins
  ;;

  let hold t cycles =
    for _ = 1 to cycles do
      step t
    done
  ;;

  let create ?chip ?(fast = false) ?(lead = 60) ~half () =
    let chip =
      match chip with
      | Some chip -> chip
      | None -> Chip.of_model (Model.create ())
    in
    chip.load (program "spi_memory.s");
    let edges pin : Cfg.Clock_ctrl.t =
      { Cfg.Clock_ctrl.default with source = Edges; polarity = Both; pin }
    in
    chip.configure_clock ~clock:0 ~period:1 (edges sck);
    chip.configure_clock ~clock:1 ~period:1 (edges cs);
    (* With [fast], the thread that talks has every second slot; the one that watches
       chip select has the others. *)
    if fast then chip.set_slot_table (Array.init Params.num_slots ~f:(fun i -> (i + 1) % 2));
    let t =
      { chip
      ; model = chip.model
      ; half
      ; lead
      ; cs = true
      ; sck = false
      ; mosi = false
      ; driven_while_deselected = 0
      ; not_driven_when_read = 0
      }
    in
    hold t 20;
    chip.start_thread ~thread:0 ~pc:0;
    hold t 100;
    t
  ;;

  let select t =
    t.cs <- false;
    hold t t.lead
  ;;

  (** Chip select goes up, stays up for [idle] cycles, and MISO must then be let go. *)
  let deselect ?(idle = 100) t =
    hold t t.half;
    t.cs <- true;
    hold t idle;
    if pin_bit (Model.pin_oe t.model) miso
    then t.driven_while_deselected <- t.driven_while_deselected + 1
  ;;

  (** One bit: the master reads MISO as it raises SCK. *)
  let bit t out =
    t.mosi <- out;
    let level = pin_bit (Model.pin_out t.model) miso in
    let driven = pin_bit (Model.pin_oe t.model) miso in
    t.sck <- true;
    hold t t.half;
    t.sck <- false;
    hold t t.half;
    level, driven
  ;;

  (** Sends a byte and returns the byte that came back. [expect_answer]: the chip should
      be driving MISO. *)
  let byte ?(expect_answer = false) t out =
    List.fold (List.range 7 0 ~stride:(-1) ~stop:`inclusive) ~init:0 ~f:(fun acc i ->
      let level, driven = bit t (pin_bit out i) in
      if expect_answer && not driven
      then t.not_driven_when_read <- t.not_driven_when_read + 1;
      (acc lsl 1) lor Bool.to_int level)
  ;;

  let send t bytes = List.iter bytes ~f:(fun b -> ignore (byte t b : int))
  (* In order: List.init does not promise one. *)
  let receive ?(expect_answer = true) t count =
    List.map (List.range 0 count) ~f:(fun _ -> byte t 0 ~expect_answer)
  ;;

  let transaction ?idle ?expect_answer t ~send:bytes ~receive:count =
    select t;
    send t bytes;
    let answer = receive ?expect_answer t count in
    deselect ?idle t;
    answer
  ;;

  let wren t = ignore (transaction t ~send:[ 0x06 ] ~receive:0 : int list)
  let wrdi t = ignore (transaction t ~send:[ 0x04 ] ~receive:0 : int list)
  let status t = List.hd_exn (transaction t ~send:[ 0x05 ] ~receive:1)
  let read t ~address ~count = transaction t ~send:[ 0x03; address ] ~receive:count

  let write t ~address bytes =
    ignore (transaction t ~send:([ 0x02; address ] @ bytes) ~receive:0 : int list)
  ;;

  let summary t =
    print_s
      [%message
        ""
          ~threads_that_were_late:(overruns t.model : int list)
          ~miso_driven_while_deselected:(t.driven_while_deselected : int)
          ~miso_not_driven_when_read:(t.not_driven_when_read : int)]
  ;;
end

let text s = String.to_list s |> List.map ~f:Char.to_int
let as_text bytes = String.of_char_list (List.map bytes ~f:Char.of_int_exn)

(** Writes, reads back, gives up a read and a write half way, and reads again. Returns
    what the last read gave. Also run on the hardware. *)
let session (b : Bench.t) =
  Bench.wren b;
  Bench.write b ~address:0x7C (text "protocol");
  ignore (Bench.status b : int);
  Bench.select b;
  Bench.send b [ 0x03; 0x7C ];
  ignore (Bench.receive b 1 : int list);
  List.iter [ false; false; false ] ~f:(fun level -> ignore (Bench.bit b level : bool * bool));
  Bench.deselect b ~idle:20;
  Bench.wren b;
  Bench.select b;
  Bench.send b [ 0x02; 0x7E; Char.to_int 'T' ];
  List.iter [ true; false; true ] ~f:(fun level -> ignore (Bench.bit b level : bool * bool));
  Bench.deselect b ~idle:20;
  as_text (Bench.read b ~address:0x7C ~count:8)
;;

let%expect_test "a master writes the memory and reads it back" =
  let b = Bench.create ~half:250 () in
  printf "SCK at %d kHz, one slot in eight for each thread\n" (50_000 / (2 * b.half));
  printf "after reset:          %s\n" (hex (Bench.read b ~address:0 ~count:8));
  printf "status:               %02x\n" (Bench.status b);
  Bench.write b ~address:0 (text "refused");
  printf "written, not allowed: %s\n" (hex (Bench.read b ~address:0 ~count:8));
  Bench.wren b;
  printf "status after WREN:    %02x\n" (Bench.status b);
  Bench.write b ~address:0x10 (text "Hello, SPI!");
  printf "status after WRITE:   %02x\n" (Bench.status b);
  printf "read back:            %S\n" (as_text (Bench.read b ~address:0x10 ~count:11));
  printf "from the middle:      %S\n" (as_text (Bench.read b ~address:0x17 ~count:3));
  Bench.wren b;
  Bench.wrdi b;
  Bench.write b ~address:0x10 (text "XXXX");
  printf "after WREN and WRDI:  %S\n" (as_text (Bench.read b ~address:0x10 ~count:11));
  (* Addresses go round. *)
  Bench.wren b;
  Bench.write b ~address:126 [ 0xA1; 0xA2; 0xA3; 0xA4 ];
  printf "across the end:       %s\n" (hex (Bench.read b ~address:125 ~count:6));
  Bench.summary b;
  [%expect {|
    SCK at 100 kHz, one slot in eight for each thread
    after reset:          00 00 00 00 00 00 00 00
    status:               00
    written, not allowed: 00 00 00 00 00 00 00 00
    status after WREN:    02
    status after WRITE:   00
    read back:            "Hello, SPI!"
    from the middle:      "SPI"
    after WREN and WRDI:  "Hello, SPI!"
    across the end:       00 a1 a2 a3 a4 00
    ((threads_that_were_late ()) (miso_driven_while_deselected 0)
     (miso_not_driven_when_read 0))
    |}]
;;

let%expect_test "transactions the master gives up" =
  let b = Bench.create ~half:250 () in
  Bench.wren b;
  Bench.write b ~address:0 (text "abcdefgh");
  (* A read, dropped after three bits of the address. *)
  Bench.select b;
  Bench.send b [ 0x03 ];
  List.iter [ false; false; true ] ~f:(fun level -> ignore (Bench.bit b level : bool * bool));
  Bench.deselect b;
  printf "after half an address:   %S\n" (as_text (Bench.read b ~address:2 ~count:4));
  (* A read, dropped in the middle of a byte of data. *)
  Bench.select b;
  Bench.send b [ 0x03; 0x00 ];
  ignore (Bench.receive b 2 : int list);
  List.iter [ false; false; false ] ~f:(fun level -> ignore (Bench.bit b level : bool * bool));
  Bench.deselect b;
  printf "after half a byte read:  %S\n" (as_text (Bench.read b ~address:0 ~count:8));
  (* A write, dropped in the middle of its second byte: the first is stored. *)
  Bench.wren b;
  Bench.select b;
  Bench.send b [ 0x02; 0x04; Char.to_int 'E' ];
  List.iter [ true; true; true; true; true ] ~f:(fun level ->
    ignore (Bench.bit b level : bool * bool));
  Bench.deselect b;
  printf "after half a byte write: %S\n" (as_text (Bench.read b ~address:0 ~count:8));
  (* A command the chip does not know, and chip select with no clock at all. *)
  let answer = Bench.transaction b ~expect_answer:false ~send:[ 0x9F ] ~receive:2 in
  printf "an unknown command:      %s\n" (hex answer);
  Bench.select b;
  Bench.deselect b;
  printf "and after all that:      %S\n" (as_text (Bench.read b ~address:0 ~count:8));
  Bench.summary b;
  [%expect {|
    after half an address:   "cdef"
    after half a byte read:  "abcdefgh"
    after half a byte write: "abcdEfgh"
    an unknown command:      00 00
    and after all that:      "abcdEfgh"
    ((threads_that_were_late ()) (miso_driven_while_deselected 0)
     (miso_not_driven_when_read 0))
    |}]
;;

let%expect_test "the session that is also run on the hardware" =
  let b = Bench.create ~fast:true ~lead:20 ~half:25 () in
  printf "%S\n" (session b);
  Bench.summary b;
  [%expect {|
    "prTtocol"
    ((threads_that_were_late ()) (miso_driven_while_deselected 0)
     (miso_not_driven_when_read 0))
    |}]
;;

let%expect_test "how fast the master can go" =
  let message = text "The quick brown fox" in
  let attempt ~fast ~half ~lead ~idle =
    let b = Bench.create ~fast ~lead ~half () in
    ignore (Bench.transaction b ~idle ~send:[ 0x06 ] ~receive:0 : int list);
    ignore (Bench.transaction b ~idle ~send:([ 0x02; 0x20 ] @ message) ~receive:0 : int list);
    let status = List.hd_exn (Bench.transaction b ~idle ~send:[ 0x05 ] ~receive:1) in
    let back = Bench.transaction b ~idle ~send:[ 0x03; 0x20 ] ~receive:(List.length message) in
    let ok =
      [%equal: int list] back message
      && status = 0
      && List.is_empty (overruns b.model)
      && b.driven_while_deselected = 0
      && b.not_driven_when_read = 0
    in
    printf
      "%-22s SCK %4d kHz, select %3d cycles before the clock, %3d between transactions: %s\n"
      (if fast then "every second slot" else "one slot in eight")
      (50_000 / (2 * half))
      lead
      idle
      (if ok then "ok" else "no")
  in
  attempt ~fast:false ~half:250 ~lead:60 ~idle:100;
  attempt ~fast:false ~half:100 ~lead:60 ~idle:100;
  attempt ~fast:false ~half:75 ~lead:60 ~idle:100;
  attempt ~fast:false ~half:62 ~lead:60 ~idle:100;
  attempt ~fast:false ~half:50 ~lead:60 ~idle:100;
  attempt ~fast:true ~half:25 ~lead:20 ~idle:30;
  attempt ~fast:true ~half:20 ~lead:20 ~idle:30;
  attempt ~fast:true ~half:17 ~lead:20 ~idle:30;
  attempt ~fast:true ~half:15 ~lead:20 ~idle:30;
  attempt ~fast:true ~half:12 ~lead:20 ~idle:30;
  (* How soon after chip select the clock may start, and how short a pause may be. *)
  attempt ~fast:true ~half:25 ~lead:12 ~idle:30;
  attempt ~fast:true ~half:25 ~lead:8 ~idle:30;
  attempt ~fast:true ~half:25 ~lead:20 ~idle:16;
  attempt ~fast:true ~half:25 ~lead:20 ~idle:10;
  [%expect {|
    one slot in eight      SCK  100 kHz, select  60 cycles before the clock, 100 between transactions: ok
    one slot in eight      SCK  250 kHz, select  60 cycles before the clock, 100 between transactions: ok
    one slot in eight      SCK  333 kHz, select  60 cycles before the clock, 100 between transactions: ok
    one slot in eight      SCK  403 kHz, select  60 cycles before the clock, 100 between transactions: ok
    one slot in eight      SCK  500 kHz, select  60 cycles before the clock, 100 between transactions: no
    every second slot      SCK 1000 kHz, select  20 cycles before the clock,  30 between transactions: ok
    every second slot      SCK 1250 kHz, select  20 cycles before the clock,  30 between transactions: ok
    every second slot      SCK 1470 kHz, select  20 cycles before the clock,  30 between transactions: ok
    every second slot      SCK 1666 kHz, select  20 cycles before the clock,  30 between transactions: no
    every second slot      SCK 2083 kHz, select  20 cycles before the clock,  30 between transactions: no
    every second slot      SCK 1000 kHz, select  12 cycles before the clock,  30 between transactions: ok
    every second slot      SCK 1000 kHz, select   8 cycles before the clock,  30 between transactions: no
    every second slot      SCK 1000 kHz, select  20 cycles before the clock,  16 between transactions: ok
    every second slot      SCK 1000 kHz, select  20 cycles before the clock,  10 between transactions: no
    |}]
;;
