(* The DALI lamp, [dali_lamp.s], against a controller written from the standard: it
   sends Manchester-coded frames on a bus either side can pull low, reads the lamp's
   answers off the bus, and the test measures how long the lamp's pin is on. *)

open! Core
open Spec
open Harness
module Chip = Test_spi_memory.Chip

let rx_pin = 11 (* ui3 *)
let tx_pin = 12 (* uo4 *)
let lamp_pin = 13 (* uo5 *)
let pwm_tick = 64
let model_chip () = Chip.of_model (Model.create ())

(** Loads the program, sets the clocks for a bit of [bit] cycles and the lamp's address,
    and starts the first thread. *)
let start ?(address = 5) ~bit (chip : Chip.t) =
  let program = program "dali_lamp.s" in
  chip.load program;
  let clock n ~limit (ctrl : Cfg.Clock_ctrl.t) =
    chip.cfg_write ~addr:(Cfg.Clock_reg.addr ~clock:n Limit) limit;
    chip.cfg_write ~addr:(Cfg.Clock_reg.addr ~clock:n Ctrl) (Cfg.Clock_ctrl.to_int ctrl)
  in
  clock
    0
    ~limit:((bit * 3 / 2) - 1)
    { Cfg.Clock_ctrl.default with on_edge = Tick; polarity = Both; pin = rx_pin };
  clock 1 ~limit:((bit * 3 / 4) - 1) Cfg.Clock_ctrl.default;
  clock 2 ~limit:((bit / 2) - 1) Cfg.Clock_ctrl.default;
  clock 3 ~limit:(pwm_tick - 1) Cfg.Clock_ctrl.default;
  chip.cfg_write ~addr:Cfg.out_set (1 lsl tx_pin);
  let at = Asm.Program.label_exn program "address" in
  chip.host_write ~addr:(Host.program ~addr:at) address;
  chip.start_thread ~thread:0 ~pc:(Asm.Program.label_exn program "gear");
  program
;;

(** The bus and the controller on it. *)
module Bus = struct
  type t =
    { chip : Chip.t
    ; mutable level : bool
    ; mutable cycle : int
    ; mutable lamp_on : int (** cycles the lamp's pin was high *)
    ; mutable last_rise : int (** when the bus last went high *)
    }

  let create chip = { chip; level = true; cycle = 0; lamp_on = 0; last_rise = 0 }

  (** One cycle, with the controller pulling the bus low or not. *)
  let step t ~controller =
    let out = Model.pin_out t.chip.model in
    let level = controller && pin_bit out tx_pin in
    if level && not t.level then t.last_rise <- t.cycle;
    t.level <- level;
    t.chip.step ~pins:(Bool.to_int level lsl rx_pin);
    if pin_bit out lamp_pin then t.lamp_on <- t.lamp_on + 1;
    t.cycle <- t.cycle + 1
  ;;

  let idle t cycles =
    for _ = 1 to cycles do
      step t ~controller:true
    done
  ;;

  (** Sends the bits, a start bit before them, at [bit] cycles a bit. *)
  let send t ~bit bits =
    let start = t.cycle in
    let halves = List.concat_map (true :: bits) ~f:(fun b -> [ not b; b ]) in
    List.iteri halves ~f:(fun i level ->
      let until = start + Float.to_int (Float.of_int (i + 1) *. bit /. 2.) in
      while t.cycle < until do
        step t ~controller:level
      done)
  ;;

  (** Waits up to [wait] cycles for the lamp to pull the bus low, then reads its answer:
      two looks at each bit, a quarter and three quarters of the way through. Returns
      the byte, and how long after the frame's last rising edge the answer began. *)
  let answer t ~bit ~wait =
    idle t bit;
    let rise = t.last_rise in
    let until = t.cycle + wait in
    while t.level && t.cycle < until do
      step t ~controller:true
    done;
    if t.level
    then None
    else (
      let start = t.cycle - 1 in
      let look at =
        while t.cycle <= start + at do
          step t ~controller:true
        done;
        t.level
      in
      let bits =
        List.map (List.range 0 9) ~f:(fun i ->
          let first = look ((i * bit) + (bit / 4)) in
          let second = look ((i * bit) + (bit * 3 / 4)) in
          if Bool.equal first second then None else Some second)
      in
      idle t (2 * bit);
      let text =
        match Option.all bits with
        | Some (true :: byte) when t.level ->
          sprintf "%02x" (List.fold byte ~init:0 ~f:(fun acc b -> (2 * acc) + Bool.to_int b))
        | _ -> "NOT A FRAME"
      in
      Some (text, start - rise))
  ;;
end

let bits_of ~address ~data =
  List.map (List.range 0 16) ~f:(fun i -> (((address lsl 8) lor data) lsr (15 - i)) land 1 = 1)
;;

(** The level in the lamp's cell, and how bright the pin was over ten periods. *)
let brightness (bus : Bus.t) program =
  let level = Test_can.cell bus.chip (2 * Asm.Program.label_exn program "level") in
  Bus.idle bus (2 * 255 * pwm_tick);
  let before = bus.lamp_on in
  let cycles = 10 * 255 * pwm_tick in
  Bus.idle bus cycles;
  sprintf "level %3d, the lamp is on %5.1f%% of the time" level
    (100. *. Float.of_int (bus.lamp_on - before) /. Float.of_int cycles)
;;

(** Sends a frame and prints what the lamp did. *)
let frame ?(sender = 1.0) (bus : Bus.t) program ~bit ~address ~data what =
  Bus.send bus ~bit:(Float.of_int bit *. sender) (bits_of ~address ~data);
  let answer =
    match Bus.answer bus ~bit ~wait:(16 * bit) with
    | None -> "no answer"
    | Some (byte, after) ->
      sprintf "answers %s, %.1f ms after the frame's last rising edge" byte
        (Float.of_int after /. Float.of_int bit /. 1.2)
  in
  printf "%02x %02x  %-34s %s\n       %s\n" address data what answer (brightness bus program)
;;

let%expect_test "a lamp with address 5: levels, commands and questions" =
  let chip = model_chip () in
  let bit = 400 in
  let program = start chip ~bit ~address:5 in
  let bus = Bus.create chip in
  Bus.idle bus 1000;
  let frame = frame bus program ~bit in
  frame ~address:0x0a ~data:128 "lamp 5: level 128";
  frame ~address:0x0b ~data:0xa0 "lamp 5: your level?";
  frame ~address:0x0c ~data:200 "lamp 6: level 200";
  frame ~address:0x0d ~data:0xa0 "lamp 6: your level?";
  frame ~address:0xfe ~data:17 "every lamp: level 17";
  frame ~address:0xff ~data:0xa0 "every lamp: your level?";
  frame ~address:0x0b ~data:0x05 "lamp 5: highest";
  frame ~address:0x0b ~data:0x91 "lamp 5: are you there?";
  frame ~address:0x0a ~data:255 "lamp 5: stay as you are";
  frame ~address:0x0b ~data:0x06 "lamp 5: lowest";
  frame ~address:0x0b ~data:0x00 "lamp 5: off";
  frame ~address:0x0b ~data:0x42 "lamp 5: a command it does not know";
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  [%expect {|
    0a 80  lamp 5: level 128                  no answer
           level 128, the lamp is on  50.2% of the time
    0b a0  lamp 5: your level?                answers 80, 6.5 ms after the frame's last rising edge
           level 128, the lamp is on  50.2% of the time
    0c c8  lamp 6: level 200                  no answer
           level 128, the lamp is on  50.2% of the time
    0d a0  lamp 6: your level?                no answer
           level 128, the lamp is on  50.2% of the time
    fe 11  every lamp: level 17               no answer
           level  17, the lamp is on   6.7% of the time
    ff a0  every lamp: your level?            answers 11, 6.5 ms after the frame's last rising edge
           level  17, the lamp is on   6.7% of the time
    0b 05  lamp 5: highest                    no answer
           level 254, the lamp is on  99.6% of the time
    0b 91  lamp 5: are you there?             answers ff, 6.9 ms after the frame's last rising edge
           level 254, the lamp is on  99.6% of the time
    0a ff  lamp 5: stay as you are            no answer
           level 254, the lamp is on  99.6% of the time
    0b 06  lamp 5: lowest                     no answer
           level   1, the lamp is on   0.4% of the time
    0b 00  lamp 5: off                        no answer
           level   0, the lamp is on   0.0% of the time
    0b 42  lamp 5: a command it does not know no answer
           level   0, the lamp is on   0.0% of the time
    (threads_that_were_late ())
    |}]
;;

let%expect_test "a controller whose clock is 10% slow or fast, as the standard allows" =
  List.iter [ 0.9; 1.1 ] ~f:(fun sender ->
    let chip = model_chip () in
    let bit = 400 in
    let program = start chip ~bit ~address:63 in
    let bus = Bus.create chip in
    Bus.idle bus 1000;
    printf "bits %.0f%% as long as they should be\n" (100. *. sender);
    let frame = frame bus program ~bit ~sender in
    frame ~address:0x7e ~data:0x55 "lamp 63: level 85";
    frame ~address:0x7f ~data:0xa0 "lamp 63: your level?";
    frame ~address:0x7e ~data:0xaa "lamp 63: level 170";
    frame ~address:0x7f ~data:0xa0 "lamp 63: your level?";
    print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)]);
  [%expect {|
    bits 90% as long as they should be
    7e 55  lamp 63: level 85                  no answer
           level  85, the lamp is on  33.3% of the time
    7f a0  lamp 63: your level?               answers 55, 6.5 ms after the frame's last rising edge
           level  85, the lamp is on  33.3% of the time
    7e aa  lamp 63: level 170                 no answer
           level 170, the lamp is on  66.7% of the time
    7f a0  lamp 63: your level?               answers aa, 6.5 ms after the frame's last rising edge
           level 170, the lamp is on  66.7% of the time
    (threads_that_were_late ())
    bits 110% as long as they should be
    7e 55  lamp 63: level 85                  no answer
           level  85, the lamp is on  33.3% of the time
    7f a0  lamp 63: your level?               answers 55, 6.4 ms after the frame's last rising edge
           level  85, the lamp is on  33.3% of the time
    7e aa  lamp 63: level 170                 no answer
           level 170, the lamp is on  66.7% of the time
    7f a0  lamp 63: your level?               answers aa, 6.4 ms after the frame's last rising edge
           level 170, the lamp is on  66.7% of the time
    (threads_that_were_late ())
    |}]
;;

let%expect_test "frames that are not followed by a quiet bus are left alone" =
  let chip = model_chip () in
  let bit = 400 in
  let program = start chip ~bit ~address:5 in
  let bus = Bus.create chip in
  Bus.idle bus 1000;
  (* 24 bits, as newer devices on the bus send to each other: not for a lamp. *)
  Bus.send
    bus
    ~bit:400.
    (bits_of ~address:0x0a ~data:99 @ [ true; false; true; false; true; false; true; false ]);
  Bus.idle bus (20 * bit);
  printf "24 bits: %s\n" (brightness bus program);
  Bus.send
    bus
    ~bit:400.
    (bits_of ~address:0x0a ~data:98 @ [ false; false; true; false; true; false; true; false ]);
  Bus.idle bus (20 * bit);
  printf "24 bits: %s\n" (brightness bus program);
  frame bus program ~bit ~address:0x0a ~data:40 "then a good frame";
  (* A frame cut off in the middle. *)
  Bus.send bus ~bit:400. (List.take (bits_of ~address:0x0a ~data:97) 9);
  Bus.idle bus (12 * bit);
  frame bus program ~bit ~address:0x0a ~data:42 "half a frame, then a good one";
  print_s [%message "" ~threads_that_were_late:(overruns chip.model : int list)];
  (* A spike on the bus, six bit times before a frame. Its two edges are five cycles
     apart, which is less than the thread's turn comes round in: the thread's late flag
     tells the host that it missed something. *)
  for _ = 1 to 5 do
    Bus.step bus ~controller:false
  done;
  Bus.idle bus (6 * bit);
  frame bus program ~bit ~address:0x0a ~data:41 "a spike, then a good frame";
  print_s [%message "" ~threads_that_missed_something:(overruns chip.model : int list)];
  [%expect {|
    24 bits: level   0, the lamp is on   0.0% of the time
    24 bits: level   0, the lamp is on   0.0% of the time
    0a 28  then a good frame                  no answer
           level  40, the lamp is on  15.7% of the time
    0a 2a  half a frame, then a good one      no answer
           level  42, the lamp is on  16.5% of the time
    (threads_that_were_late ())
    0a 29  a spike, then a good frame         no answer
           level  41, the lamp is on  16.1% of the time
    (threads_that_missed_something (0))
    |}]
;;
