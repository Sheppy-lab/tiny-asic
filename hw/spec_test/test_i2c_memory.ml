(* The I2C memory program against a model of an I2C master.

   Two threads: one watches for START and STOP, and starts and stops the other with
   [start] and [stop]. The host does nothing after it has started the first. *)

open! Core
open Spec
open Harness

let sda = 0
let scl = 1
let address = 0x50

(** An I2C master and the bus: both lines are high unless somebody holds them low. *)
module Bench = struct
  type t =
    { model : Model.t
    ; quarter : int (** cycles in a quarter of a period of SCL *)
    ; mutable scl : bool
    ; mutable master_sda_low : bool
    ; mutable sda_was : bool
    ; mutable chip_was_low : bool
    ; mutable chip_changed_sda_while_scl_high : int
    ; mutable chip_held_scl : int
    }

  let chip_low t pin = pin_bit (Model.pin_oe t.model) pin && not (pin_bit (Model.pin_out t.model) pin)
  let sda_line t = not (t.master_sda_low || chip_low t sda)

  let step t =
    let chip_sda = chip_low t sda in
    if t.scl && Bool.( <> ) chip_sda t.chip_was_low
    then t.chip_changed_sda_while_scl_high <- t.chip_changed_sda_while_scl_high + 1;
    if chip_low t scl then t.chip_held_scl <- t.chip_held_scl + 1;
    t.chip_was_low <- chip_sda;
    Model.step
      t.model
      ~pins:((Bool.to_int (sda_line t) lsl sda) lor (Bool.to_int t.scl lsl scl))
  ;;

  let hold t =
    for _ = 1 to t.quarter do
      step t
    done
  ;;

  let create ?(fast = false) ~quarter () =
    let model = Model.create () in
    load model (program "i2c_memory.s");
    Model.cfg_write model ~addr:Cfg.open_drain ((1 lsl sda) lor (1 lsl scl));
    Model.configure_clock
      model
      ~clock:0
      ~period:1
      { Cfg.Clock_ctrl.default with
        source = Edges
      ; polarity = Both
      ; pin = sda
      ; gate = Some (scl, true)
      };
    Model.configure_clock
      model
      ~clock:1
      ~period:1
      { Cfg.Clock_ctrl.default with source = Edges; polarity = Both; pin = scl };
    if fast
    then Model.set_slot_table model (Array.init Params.num_slots ~f:(fun i -> (i + 1) % 2));
    let t =
      { model
      ; quarter
      ; scl = true
      ; master_sda_low = false
      ; sda_was = true
      ; chip_was_low = false
      ; chip_changed_sda_while_scl_high = 0
      ; chip_held_scl = 0
      }
    in
    hold t;
    Model.start_thread model ~thread:0 ~pc:0;
    for _ = 1 to 100 do
      step t
    done;
    t
  ;;

  (** START, or a repeated START: SDA falls while SCL is high. *)
  let start t =
    if not t.scl
    then (
      t.master_sda_low <- false;
      hold t;
      t.scl <- true;
      hold t);
    t.master_sda_low <- true;
    hold t;
    t.scl <- false;
    hold t
  ;;

  (** STOP: SDA rises while SCL is high. *)
  let stop t =
    t.master_sda_low <- true;
    hold t;
    t.scl <- true;
    hold t;
    t.master_sda_low <- false;
    hold t;
    hold t
  ;;

  (** One clock: the master puts [low] on SDA, and reads the line half way through the
      time SCL is high. *)
  let clock t ~low =
    t.master_sda_low <- low;
    hold t;
    t.scl <- true;
    hold t;
    let level = sda_line t in
    hold t;
    t.scl <- false;
    hold t;
    level
  ;;

  (** Sends a byte. Returns whether it was acknowledged. *)
  let write t byte =
    for i = 7 downto 0 do
      ignore (clock t ~low:(not (pin_bit byte i)) : bool)
    done;
    not (clock t ~low:false)
  ;;

  (** Reads a byte, and acknowledges it or not. *)
  let read t ~ack =
    let byte =
      List.fold (List.range 0 8) ~init:0 ~f:(fun acc _ ->
        (acc lsl 1) lor Bool.to_int (clock t ~low:false))
    in
    ignore (clock t ~low:ack : bool);
    byte
  ;;

  let write_address t ~read = write t ((address lsl 1) lor Bool.to_int read)

  (** A whole write transfer. Returns the acknowledgements. *)
  let store t ~place bytes =
    start t;
    let acks = List.map ((address lsl 1) :: place :: bytes) ~f:(write t) in
    stop t;
    acks
  ;;

  (** Sets the place, then reads [count] bytes after a repeated START. *)
  let fetch t ~place ~count =
    start t;
    ignore (write_address t ~read:false : bool);
    ignore (write t place : bool);
    start t;
    ignore (write_address t ~read:true : bool);
    let bytes = List.map (List.range 0 count) ~f:(fun i -> read t ~ack:(i < count - 1)) in
    stop t;
    bytes
  ;;

  let summary t =
    print_s
      [%message
        ""
          ~threads_that_were_late:(overruns t.model : int list)
          ~times_the_chip_changed_sda_while_scl_was_high:
            (t.chip_changed_sda_while_scl_high : int)]
  ;;
end

let text s = String.to_list s |> List.map ~f:Char.to_int
let as_text bytes = String.of_char_list (List.map bytes ~f:Char.of_int_exn)
let acks list = String.concat (List.map list ~f:(fun ack -> if ack then "A" else "-"))

let%expect_test "a master writes the memory and reads it back" =
  let b = Bench.create ~quarter:125 () in
  printf "SCL at %d kHz, one slot in eight for each thread\n" (50_000 / (4 * b.quarter));
  printf "written:             %s\n" (acks (Bench.store b ~place:0x20 (text "Hello, I2C!")));
  ignore (Bench.store b ~place:0x2B [ 0x11; 0x22 ] : bool list);
  printf "read back:           %S\n" (as_text (Bench.fetch b ~place:0x20 ~count:11));
  (* A read with no place given carries on from where the last one stopped. *)
  Bench.start b;
  ignore (Bench.write_address b ~read:true : bool);
  let first = Bench.read b ~ack:true in
  let second = Bench.read b ~ack:false in
  Bench.stop b;
  printf "and the next two:    %s\n" (hex [ first; second ]);
  printf "across the end:      %s\n" (acks (Bench.store b ~place:126 [ 0xA1; 0xA2; 0xA3 ]));
  printf "                     %s\n" (hex (Bench.fetch b ~place:125 ~count:5));
  Bench.summary b;
  [%expect {|
    SCL at 100 kHz, one slot in eight for each thread
    written:             AAAAAAAAAAAAA
    read back:           "Hello, I2C!"
    and the next two:    11 22
    across the end:      AAAAA
                         00 a1 a2 a3 00
    ((threads_that_were_late ())
     (times_the_chip_changed_sda_while_scl_was_high 0))
    |}]
;;

let%expect_test "other addresses, and transfers the master gives up" =
  let b = Bench.create ~quarter:125 () in
  ignore (Bench.store b ~place:0 (text "abcdefgh") : bool list);
  (* Another chip's address is not acknowledged, and what follows is not stored. *)
  Bench.start b;
  let other = List.map [ 0x51 lsl 1; 0x00; Char.to_int 'X' ] ~f:(Bench.write b) in
  Bench.stop b;
  printf "another chip's address:      %s\n" (acks other);
  (* A STOP in the middle of a byte. *)
  Bench.start b;
  ignore (Bench.write_address b ~read:false : bool);
  ignore (Bench.write b 0x02 : bool);
  List.iter [ true; false; true ] ~f:(fun low -> ignore (Bench.clock b ~low : bool));
  Bench.stop b;
  (* A START in the middle of a byte the chip is sending. *)
  Bench.start b;
  ignore (Bench.write_address b ~read:false : bool);
  ignore (Bench.write b 0x00 : bool);
  Bench.start b;
  ignore (Bench.write_address b ~read:true : bool);
  ignore (Bench.read b ~ack:true : int);
  List.iter [ false; false; false ] ~f:(fun low -> ignore (Bench.clock b ~low : bool));
  (* 'b' is 0x62: after three bits the chip holds SDA low, so the master cannot make a
     START; it clocks until the chip lets go, as a real master must. *)
  while not (Bench.sda_line b) do
    ignore (Bench.clock b ~low:false : bool)
  done;
  printf "and after all that:          %S\n" (as_text (Bench.fetch b ~place:0 ~count:8));
  Bench.summary b;
  [%expect {|
    another chip's address:      ---
    and after all that:          "abcdefgh"
    ((threads_that_were_late ())
     (times_the_chip_changed_sda_while_scl_was_high 0))
    |}]
;;

let%expect_test "how fast the master can go" =
  let message = text "The quick brown fox" in
  let attempt ~fast ~quarter =
    let b = Bench.create ~fast ~quarter () in
    let stored = Bench.store b ~place:0x30 message in
    let back = Bench.fetch b ~place:0x30 ~count:(List.length message) in
    let ok =
      [%equal: int list] back message
      && List.for_all stored ~f:Fn.id
      && b.chip_changed_sda_while_scl_high = 0
    in
    printf
      "%-18s SCL %4d kHz: %s%s\n"
      (if fast then "every second slot" else "one slot in eight")
      (50_000 / (4 * quarter))
      (if ok then "ok" else "no")
      (if List.is_empty (overruns b.model) then "" else ", a thread was late")
  in
  attempt ~fast:false ~quarter:125;
  attempt ~fast:false ~quarter:62;
  attempt ~fast:false ~quarter:31;
  attempt ~fast:true ~quarter:31;
  attempt ~fast:true ~quarter:12;
  attempt ~fast:true ~quarter:8;
  [%expect {|
    one slot in eight  SCL  100 kHz: ok
    one slot in eight  SCL  201 kHz: ok
    one slot in eight  SCL  403 kHz: ok
    every second slot  SCL  403 kHz: ok
    every second slot  SCL 1041 kHz: ok
    every second slot  SCL 1562 kHz: ok
    |}]
;;
