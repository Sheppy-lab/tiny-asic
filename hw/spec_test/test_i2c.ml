(* The I2C master program on the reference model, against a model of a slave on an
   open-drain bus. *)

open! Core
open Spec
open Harness

let sda = 0 (* uio0 *)
let scl = 1 (* uio1 *)
let tick = 30 (* a quarter of a bit time: 417 kHz from a 50 MHz clock *)

(** A slave at one address. It acknowledges its address and every byte written to it,
    and answers reads with [to_send]. After each byte it receives it holds SCL low for
    [stretch] cycles. *)
module Slave = struct
  type mode =
    | Idle
    | Receiving of { address : bool }
    | Sending

  type t =
    { address : int
    ; stretch : int
    ; mutable to_send : int list
    ; mutable mode : mode
    ; mutable bits : int (** rising edges of SCL in this byte *)
    ; mutable shift : int
    ; mutable sda_low : bool (** the slave pulls SDA low *)
    ; mutable scl_low_for : int (** cycles for which the slave still pulls SCL low *)
    ; mutable written : int list
    ; mutable events : string list
    ; mutable sda_was : bool
    ; mutable scl_was : bool
    }

  let create ~address ~stretch ~to_send =
    { address
    ; stretch
    ; to_send
    ; mode = Idle
    ; bits = 0
    ; shift = 0
    ; sda_low = false
    ; scl_low_for = 0
    ; written = []
    ; events = []
    ; sda_was = true
    ; scl_was = true
    }
  ;;

  let event t name = t.events <- name :: t.events

  let present_bit t =
    (* The next bit of the byte being sent; a 1 is sent by letting go of the line. *)
    t.sda_low <- not (pin_bit t.shift 7);
    t.shift <- (t.shift lsl 1) land 0xFF
  ;;

  let load_byte t =
    match t.to_send with
    | [] -> t.shift <- 0xFF
    | byte :: rest ->
      t.shift <- byte;
      t.to_send <- rest
  ;;

  (** Takes the levels of the two lines on one cycle. *)
  let step t ~sda:sda_now ~scl:scl_now =
    if t.scl_low_for > 0 then t.scl_low_for <- t.scl_low_for - 1;
    if scl_now && t.scl_was && t.sda_was && not sda_now
    then (
      event t "start";
      t.mode <- Receiving { address = true };
      t.bits <- 0;
      t.shift <- 0;
      t.sda_low <- false)
    else if scl_now && t.scl_was && sda_now && not t.sda_was
    then (
      event t "stop";
      t.mode <- Idle;
      t.sda_low <- false)
    else if scl_now && not t.scl_was
    then (
      (* Rising edge: both sides read the line. *)
      t.bits <- t.bits + 1;
      match t.mode with
      | Receiving _ when t.bits <= 8 -> t.shift <- (t.shift lsl 1) lor Bool.to_int sda_now
      | Sending when t.bits = 9 ->
        if sda_now
        then (
          event t "master does not acknowledge";
          t.mode <- Idle)
      | _ -> ())
    else if t.scl_was && not scl_now
    then (
      (* Falling edge: whoever sends changes the line. *)
      match t.mode with
      | Idle -> ()
      | Receiving { address } ->
        if t.bits = 8
        then
          if address && t.shift lsr 1 <> t.address
          then (
            event t "not my address";
            t.mode <- Idle)
          else (
            t.sda_low <- true;
            t.scl_low_for <- t.stretch)
        else if t.bits = 9
        then (
          t.sda_low <- false;
          t.bits <- 0;
          if not address
          then t.written <- t.shift :: t.written
          else if pin_bit t.shift 0
          then (
            t.mode <- Sending;
            load_byte t;
            present_bit t)
          else t.mode <- Receiving { address = false };
          t.shift <- (if phys_equal t.mode Sending then t.shift else 0))
      | Sending ->
        if t.bits = 8
        then t.sda_low <- false
        else if t.bits = 9
        then (
          t.bits <- 0;
          load_byte t;
          present_bit t)
        else present_bit t);
    t.sda_was <- sda_now;
    t.scl_was <- scl_now
  ;;
end

(** What the host sends for nine bits on the bus. *)
let word ?(start = false) ?(stop = false) byte ~ack =
  (((byte lsl 1) lor Bool.to_int (not ack)) lsl 2) lor (Bool.to_int stop lsl 1) lor Bool.to_int start
;;

type result =
  { answers : (int * bool) list (** the byte on the bus and whether it was acknowledged *)
  ; written : int list
  ; events : string list
  ; shortest_scl_high : int
  ; shortest_scl_low : int
  ; longest_scl_low : int
  ; late : int list
  }

let run_bus ?(stretch = 0) words ~to_send =
  let model = Model.create () in
  load model (program "i2c_master.s");
  Model.set_slot_table model (Array.create ~len:Params.num_slots 0);
  Model.cfg_write model ~addr:Cfg.open_drain ((1 lsl sda) lor (1 lsl scl));
  Model.configure_clock model ~clock:0 ~period:tick Cfg.Clock_ctrl.default;
  Model.configure_clock
    model
    ~clock:1
    ~period:tick
    { Cfg.Clock_ctrl.default with gate = Some (scl, true) };
  Model.start_thread model ~thread:0 ~pc:0;
  let slave = Slave.create ~address:0x50 ~stretch ~to_send in
  let answers = Queue.create () in
  let to_host = ref words in
  let scl_levels = Queue.create () in
  let (_ : int array) =
    run
      model
      ~cycles:(List.length words * ((45 * tick) + stretch + 200))
      ~pins:(fun () ->
        (* The host sends the next word when it has the answer to the last one. *)
        (match !to_host with
         | word :: rest when Queue.length answers = List.length words - List.length !to_host ->
           assert (Model.host_push model ~thread:0 word);
           to_host := rest
         | _ -> ());
        Option.iter (Model.host_pop model ~thread:0) ~f:(fun nine_bits ->
          Queue.enqueue answers (nine_bits lsr 1, not (pin_bit nine_bits 0)));
        (* An open-drain line is low if anyone pulls it low. *)
        let master_low pin =
          pin_bit (Model.pin_oe model) pin && not (pin_bit (Model.pin_out model) pin)
        in
        let sda_line = not (master_low sda || slave.sda_low) in
        let scl_line = not (master_low scl || slave.scl_low_for > 0) in
        Slave.step slave ~sda:sda_line ~scl:scl_line;
        Queue.enqueue scl_levels scl_line;
        (Bool.to_int sda_line lsl sda) lor (Bool.to_int scl_line lsl scl))
  in
  (* Lengths of the times SCL spent high and low, leaving out the idle bus at each end. *)
  let runs =
    Queue.to_list scl_levels
    |> List.group ~break:(fun a b -> not (Bool.equal a b))
    |> List.map ~f:(fun run -> List.hd_exn run, List.length run)
  in
  let inner = List.drop_last_exn (List.drop runs 1) in
  let lengths level =
    List.filter_map inner ~f:(fun (l, n) -> Option.some_if (Bool.equal l level) n)
  in
  let shortest level = List.min_elt (lengths level) ~compare:Int.compare |> Option.value_exn in
  { answers = Queue.to_list answers
  ; written = List.rev slave.written
  ; events = List.rev slave.events
  ; shortest_scl_high = shortest true
  ; shortest_scl_low = shortest false
  ; longest_scl_low = List.max_elt (lengths false) ~compare:Int.compare |> Option.value_exn
  ; late = overruns model
  }
;;

let print
  { answers; written; events; shortest_scl_high; shortest_scl_low; longest_scl_low; late }
  =
  let answers =
    List.map answers ~f:(fun (byte, ack) -> sprintf "%02x%s" byte (if ack then "+" else "-"))
  in
  print_s
    [%message
      ""
        (answers : string list)
        ~slave_was_written:(hex written : string)
        (events : string list)
        (shortest_scl_high : int)
        (shortest_scl_low : int)
        (longest_scl_low : int)
        (late : int list)]
;;

let write_then_read =
  [ (* Write two bytes to the slave at 0x50. The master leaves the acknowledge bit to
       the slave. *)
    word ~start:true 0xa0 ~ack:false
  ; word 0x12 ~ack:false
  ; word 0x34 ~ack:false ~stop:true
  ; (* Read two bytes from it. The master leaves the data bits to the slave,
       acknowledges the first byte and not the last. *)
    word ~start:true 0xa1 ~ack:false
  ; word 0xff ~ack:true
  ; word 0xff ~ack:false ~stop:true
  ]
;;

let%expect_test "write two bytes, then read two" =
  print (run_bus write_then_read ~to_send:[ 0xc3; 0x5a ]);
  [%expect {|
    ((answers (a0+ 12+ 34+ a1+ c3+ 5a-)) (slave_was_written "12 34")
     (events (start stop start "master does not acknowledge" stop))
     (shortest_scl_high 62) (shortest_scl_low 60) (longest_scl_low 60) (late ()))
    |}]
;;

let%expect_test "a slave that holds SCL low stops the program's clock" =
  print (run_bus write_then_read ~to_send:[ 0xc3; 0x5a ] ~stretch:137);
  [%expect {|
    ((answers (a0+ 12+ 34+ a1+ c3+ 5a-)) (slave_was_written "12 34")
     (events (start stop start "master does not acknowledge" stop))
     (shortest_scl_high 62) (shortest_scl_low 60) (longest_scl_low 138)
     (late ()))
    |}]
;;

let%expect_test "nobody answers at another address" =
  print (run_bus [ word ~start:true 0x42 ~ack:false ~stop:true ] ~to_send:[]);
  [%expect {|
    ((answers (42-)) (slave_was_written "")
     (events (start "not my address" stop)) (shortest_scl_high 62)
     (shortest_scl_low 60) (longest_scl_low 60) (late ()))
    |}]
;;
