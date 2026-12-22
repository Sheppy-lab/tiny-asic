(* The SPI master program on the reference model, against a model of a slave. *)

open! Core
open Spec
open Harness

let sck = 13 (* uo5 *)
let mosi = 14 (* uo6 *)
let cs = 15 (* uo7 *)
let miso = 12 (* ui4 *)

(** An SPI slave, mode 0: answers each byte it is sent with the next byte of [replies]. *)
module Slave = struct
  type t =
    { mutable replies : int list
    ; mutable shift_out : int
    ; mutable shift_in : int
    ; mutable bits : int
    ; mutable received : int list
    ; mutable rising_edges : int list (** cycles on which the clock rose *)
    ; mutable seen_idle : bool
    (** the chip's outputs are low until a program sets them, so the slave ignores its
        chip select until it has been high once *)
    ; mutable was_selected : bool
    ; mutable sck_was : bool
    }

  let create replies =
    { replies
    ; shift_out = 0
    ; shift_in = 0
    ; bits = 0
    ; received = []
    ; rising_edges = []
    ; seen_idle = false
    ; was_selected = false
    ; sck_was = false
    }
  ;;

  (** Takes the master's pins on one cycle and returns the level the slave drives. *)
  let step t ~cycle ~pins =
    if pin_bit pins cs then t.seen_idle <- true;
    let selected = t.seen_idle && not (pin_bit pins cs) in
    let sck_now = pin_bit pins sck in
    if selected && not t.was_selected
    then (
      (match t.replies with
       | [] -> t.shift_out <- 0
       | reply :: rest ->
         t.shift_out <- reply;
         t.replies <- rest);
      t.shift_in <- 0;
      t.bits <- 0);
    if selected && sck_now && not t.sck_was
    then (
      t.rising_edges <- cycle :: t.rising_edges;
      t.shift_in <- (t.shift_in lsl 1) lor Bool.to_int (pin_bit pins mosi);
      t.bits <- t.bits + 1;
      if t.bits = 8 then t.received <- t.shift_in :: t.received);
    if selected && t.sck_was && not sck_now then t.shift_out <- (t.shift_out lsl 1) land 0xFF;
    t.was_selected <- selected;
    t.sck_was <- sck_now;
    selected && pin_bit t.shift_out 7
  ;;
end

type result =
  { slave_received : int list
  ; master_received : int list
  ; cycles_per_bit : int list
  ; late : int list
  }

(** Exchanges [bytes] for [replies], with the SPI clock's half period [tick] cycles long. *)
let exchange ?(slots = Array.create ~len:Params.num_slots 0) ~tick bytes ~replies =
  let model = Model.create () in
  load model (program "spi_master.s");
  Model.set_slot_table model slots;
  Model.configure_clock model ~clock:0 ~period:tick Cfg.Clock_ctrl.default;
  Model.start_thread model ~thread:0 ~pc:0;
  let slave = Slave.create replies in
  let cycle = ref 0 in
  let to_send = ref bytes in
  let master_received = Queue.create () in
  let (_ : int array) =
    run
      model
      ~cycles:(List.length bytes * ((20 * tick) + 600))
      ~pins:(fun () ->
        (* The host sends the next byte once it has the answer to the last one. *)
        (match !to_send with
         | byte :: rest
           when Queue.length master_received = List.length bytes - List.length !to_send ->
           assert (Model.host_push model ~thread:0 byte);
           to_send := rest
         | _ -> ());
        Option.iter (Model.host_pop model ~thread:0) ~f:(fun word ->
          Queue.enqueue master_received (word land 0xFF));
        let level = Slave.step slave ~cycle:!cycle ~pins:(Model.pin_out model) in
        incr cycle;
        Bool.to_int level lsl miso)
  in
  let edges = List.rev slave.rising_edges in
  { slave_received = List.rev slave.received
  ; master_received = Queue.to_list master_received
  ; cycles_per_bit =
      (* within the first byte *)
      List.map2_exn (List.drop edges 1) (List.drop_last_exn edges) ~f:( - )
      |> Fn.flip List.take 7
      |> List.dedup_and_sort ~compare:Int.compare
  ; late = overruns model
  }
;;

let bytes = [ 0xa5; 0x01; 0x80; 0xff; 0x3c ]
let replies = [ 0x5a; 0xfe; 0x7f; 0x00; 0xc3 ]

let print { slave_received; master_received; cycles_per_bit; late } =
  print_s
    [%message
      ""
        ~slave_received:(hex slave_received : string)
        ~master_received:(hex master_received : string)
        (cycles_per_bit : int list)
        (late : int list)]
;;

let%expect_test "bytes go both ways" =
  print (exchange ~tick:25 bytes ~replies);
  [%expect {|
    ((slave_received "a5 01 80 ff 3c") (master_received "5a fe 7f 00 c3")
     (cycles_per_bit (50)) (late ()))
    |}]
;;

let correct result =
  List.is_empty result.late
  && [%equal: int list] result.slave_received bytes
  && [%equal: int list] result.master_received replies
;;

let%expect_test "how fast it can go" =
  let fastest slots =
    List.find_exn (List.range 1 400) ~f:(fun tick ->
      (* Every slower clock must work too. *)
      List.for_all (List.range tick (tick + 20)) ~f:(fun tick ->
        correct (exchange ~slots ~tick bytes ~replies)))
  in
  let every_slot = Array.create ~len:Params.num_slots 0 in
  let one_slot_in_eight = Array.init Params.num_slots ~f:(fun slot -> slot % Params.num_threads) in
  print_s
    [%message
      "fastest SPI clock, in chip clock cycles per bit"
        ~thread_has_every_slot:(2 * fastest every_slot : int)
        ~thread_has_one_slot_in_eight:(2 * fastest one_slot_in_eight : int)];
  [%expect {|
    ("fastest SPI clock, in chip clock cycles per bit" (thread_has_every_slot 14)
     (thread_has_one_slot_in_eight 60))
    |}]
;;
