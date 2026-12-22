open! Core
open Spec
open Isa

let instruction_generator =
  let open Quickcheck.Generator in
  let open Let_syntax in
  let reg = of_list Reg.all in
  let pin = Int.gen_incl 0 (Params.num_pins - 1) in
  let target = Int.gen_incl 0 Params.pc_mask in
  let count = Int.gen_incl 1 16 in
  let order = of_list Bit_order.all in
  let bool = Bool.quickcheck_generator in
  let addr = Int.gen_incl 0 255 in
  let%bind (op : Op.t) =
    union
      [ return Op.Nop
      ; (let%map rd = reg
         and v = Int.gen_incl 0 Params.word_mask in
         Op.Li (rd, v))
      ; (let%map fn = of_list Alu.all
         and rd = reg
         and rs = reg
         and operand =
           union
             [ (reg >>| fun r -> Operand.Reg r)
             ; (Int.gen_incl 0 Operand.max_imm >>| fun i -> Operand.Imm i)
             ]
         in
         Op.Alu { fn; rd; rs; operand })
      ; (let%map pin and level = of_list Level.all in
         Op.Set { pin; level })
      ; (let%map pin and count and order in
         Op.Out { pin; count; order })
      ; (let%map pin and count and order in
         Op.In { pin; count; order })
      ; (target >>| fun a -> Op.Jmp a)
      ; (let%map cond = of_list Cond.all
         and ra = reg
         and rb = reg
         and target in
         (* The one-register conditions ignore the second register. *)
         let rb =
           match cond with
           | Z | Nz -> Reg.X
           | Eq | Ne | Ltu | Geu -> rb
         in
         Op.Br { cond; ra; rb; target })
      ; (let%map reg and target in
         Op.Djnz { reg; target })
      ; (let%map pin and level = bool and target in
         Op.Jpin { pin; level; target })
      ; (let%map level = bool and target in
         Op.Jev { level; target })
      ; (let%map fifo = of_list Fifo.all
         and level = bool
         and target in
         Op.Jfifo { fifo; level; target })
      ; (let%map rd = reg and target in
         Op.Jal { rd; target })
      ; (reg >>| fun r -> Op.Jr r)
      ; (let%map rd = reg and addr = reg and increment = bool in
         Op.Load { rd; addr; increment })
      ; (let%map rs = reg and addr = reg and increment = bool in
         Op.Store { rs; addr; increment })
      ; (let%map clock = Int.gen_incl 0 (Params.num_clocks - 1) and restart = bool in
         Op.Use { clock; restart })
      ; (let%map addr and src = reg in
         Op.Cfg_write { addr; src })
      ; (let%map addr and dst = reg in
         Op.Cfg_read { dst; addr })
      ; (let%map thread = Int.gen_incl 0 (Params.num_threads - 1) and target in
         Op.Start { thread; target })
      ; (Int.gen_incl 0 (Params.num_threads - 1) >>| fun thread -> Op.Stop { thread })
      ; (reg >>| fun r -> Op.Push r)
      ; (reg >>| fun r -> Op.Pull r)
      ; return Op.Rebase
      ; return Op.Halt
      ; return Op.Illegal
      ]
  in
  let%map (dur : Dur.t) =
    let ticks ~max = Int.gen_incl 1 max >>| fun n -> Dur.Ticks n in
    let from_reg = reg >>| fun r -> Dur.Ticks_reg r in
    match op with
    | Halt | Illegal -> return Dur.No_wait
    | Nop -> union [ return Dur.No_wait; ticks ~max:Dur.max_ticks; from_reg ]
    | _ -> union [ return Dur.No_wait; ticks ~max:Dur.max_short_ticks; from_reg ]
  in
  { op; dur }
;;

let%expect_test "every instruction survives encoding and decoding" =
  Quickcheck.test instruction_generator ~sexp_of:[%sexp_of: Isa.t] ~trials:20_000 ~f:(fun i ->
    let word = encode_exn i in
    assert (word >= 0 && word < 1 lsl 32);
    [%test_result: Isa.t] (decode word) ~expect:i)
;;

let%expect_test "every 32-bit word decodes to a valid instruction" =
  Quickcheck.test
    (Int.gen_incl 0 ((1 lsl 32) - 1))
    ~sexp_of:[%sexp_of: int]
    ~trials:20_000
    ~f:(fun word ->
      let i = decode word in
      Or_error.ok_exn (validate i);
      (* Decoding ignores unused bits, so compare after a second round trip. *)
      [%test_result: Isa.t] (decode (encode_exn i)) ~expect:i)
;;

let%expect_test "the assembler reads back what the disassembler prints" =
  Quickcheck.test instruction_generator ~sexp_of:[%sexp_of: Isa.t] ~trials:20_000 ~f:(fun i ->
    match i.op with
    | Illegal -> ()
    | _ ->
      let text = Isa.to_string i in
      let program = Asm.assemble_exn text in
      [%test_result: Isa.t] (decode program.words.(0)) ~expect:i)
;;

let%expect_test "a listing" =
  let program = Asm.assemble_exn (In_channel.read_all "../programs/uart_rx.s") in
  print_endline (Asm.listing program);
  [%expect {|
    000  61000000  use c1
    001  88000000  rebase
    002  00000001  nop for 1
    003  62800000  use c2, restart
    004  10001003  li x, 8 for 3
    005  35800002  in ui3, 1 lsb for 2
    006  48000500  djnz x, 5
    007  55800000  jnpin ui3, 0
    008  1b540800  shr isr, isr, 8
    009  78800000  push isr
    00a  38000000  jmp 0
    |}]
;;

let%expect_test "errors name the line" =
  let show source =
    match Asm.assemble source with
    | Ok _ -> print_endline "ok"
    | Error error -> print_endline (Error.to_string_hum error)
  in
  show "nop\n  out uo9, 1";
  show "x: nop\nx: nop";
  show "set uo1, 1 for 300";
  show "jmp nowhere";
  [%expect {|
    line 2: expected an output pin (uio0-uio7 or uo0-uo7), got "uo9"
    line 2: label "x" is defined twice
    line 1: duration must be 1 to 251 ticks (use a register, or a separate nop, for more)
    line 1: expected a number or a label, got "nowhere"
    |}]
;;

let%expect_test "a warning for a loop that looks at a pin and never lets time pass" =
  let warn source = List.iter (Asm.warnings (Asm.assemble_exn source)) ~f:print_endline in
  (* An instruction that looks at pins sees the sample of the last deadline. Nothing in
     this loop makes a new deadline, so it would see one sample for ever. *)
  warn {|
wait:   jnpin ui0, wait           ; wait for the pin to go high
        set   uo4, 1   for 1
|};
  [%expect {| line 2: 'jnpin ui0, 0' is in a loop that never lets time pass, so it sees the same sample of the pins every time round; give an instruction in the loop a duration, such as 'for 1' |}];
  warn {|
top:    in    ui0, 1
        push  isr
        jmp   top
|};
  [%expect {| line 2: 'in ui0, 1 lsb' is in a loop that never lets time pass, so it sees the same sample of the pins every time round; give an instruction in the loop a duration, such as 'for 1' |}];
  (* A duration anywhere in the loop makes a new sample each time round, and so does
     rebase. *)
  warn {|
wait:   jnpin ui0, wait  for 1
        set   uo4, 1     for 1
top:    in    ui0, 1
        rebase
        jmp   top
|};
  [%expect {| |}]
;;

let%expect_test "the example programs give no warnings" =
  Stdlib.Sys.readdir "../programs"
  |> Array.to_list
  |> List.filter ~f:(String.is_suffix ~suffix:".s")
  |> List.sort ~compare:String.compare
  |> List.iter ~f:(fun name ->
    let program = Asm.assemble_exn (In_channel.read_all ("../programs/" ^ name)) in
    printf "%s: %d\n" name (List.length (Asm.warnings program)));
  [%expect {|
    can_node.s: 0
    dali_lamp.s: 0
    i2c_master.s: 0
    i2c_memory.s: 0
    ir_remote.s: 0
    logic_analyser.s: 0
    memory.s: 0
    onewire_master.s: 0
    onewire_sensor.s: 0
    ps2_keyboard.s: 0
    selftest.s: 0
    shift_out.s: 0
    spi_master.s: 0
    spi_memory.s: 0
    tune.s: 0
    uart_rx.s: 0
    uart_rx_auto.s: 0
    uart_spi_bridge.s: 0
    uart_tx.s: 0
    uart_tx_crc.s: 0
    usb_device.s: 0
    vga.s: 0
    ws2812.s: 0
    |}]
;;

let%expect_test "registers of the configuration space have names" =
  let show source =
    match Asm.assemble source with
    | Ok program -> print_endline (Asm.listing program)
    | Error error -> print_endline (Error.to_string_hum error)
  in
  (* A clock's registers follow the clock, whatever .def or -def says it is. *)
  show
    {|
        .def  BIT c3
        cfgw  BIT.limit, x
        cfgr  y, BIT.capture
        cfgw  c0.phase, x
        cfgw  out_set, x
        cfgr  y, pins_now
        cfgw  0x24, x
|};
  [%expect {|
    000  68000c00  cfgw 0x0c, x
    001  70400f00  cfgr y, 0x0f
    002  68000200  cfgw 0x02, x
    003  68002200  cfgw 0x22, x
    004  70402100  cfgr y, 0x21
    005  68002400  cfgw 0x24, x
    |}];
  show "cfgw c9.limit, x";
  show "cfgw c1.speed, x";
  show "cfgw nothing, x";
  [%expect {|
    line 1: expected a clock (c0-c7), got "c9"
    line 1: expected limit, ctrl, phase, capture or out after the dot, got "speed"
    line 1: expected a number or a label, got "nothing"
    |}]
;;
