(* The whole chip through its pins: programs loaded and run over the SPI link. *)
open! Core
open Spec
open Spec_test

let%expect_test "over SPI: load a program, read it back, run it, feed it" =
  let t = Chip.create () in
  let tx = Harness.program "uart_tx.s" in
  Chip.load t tx;
  let read_back =
    Chip.read
      t
      ~increment:true
      ~addr:(Host.program ~addr:tx.origin)
      ~count:(Array.length tx.words)
      ()
  in
  print_s [%message "" ~program_reads_back:(List.equal Int.equal read_back (Array.to_list tx.words) : bool)];
  [%expect {| (program_reads_back true) |}];
  let bit_cycles = 24 in
  Chip.configure_clock t ~clock:0 ~period:bit_cycles Cfg.Clock_ctrl.default;
  Chip.start_thread t ~thread:0 ~pc:tx.origin;
  (* Three bytes in one transaction to the thread's FIFO register. *)
  Chip.write t ~narrow:true ~addr:(Host.fifo ~thread:0) [ 0x48; 0x69; 0x21 ];
  Chip.run t ~cycles:(40 * bit_cycles);
  let line = Harness.levels (Queue.to_array t.uo_trace) ~pin:4 in
  print_endline (Harness.hex (Harness.decode_uart line ~bit_cycles));
  [%expect {| 48 69 21 |}];
  let status =
    Chip.read t ~narrow:true ~addr:(Host.thread_ctrl ~thread:0) ~count:1 ()
    |> List.hd_exn
    |> Host.Thread_status.of_int
  in
  print_s [%sexp (status : Host.Thread_status.t)];
  [%expect {|
    ((enabled true) (halted false) (fault false) (overrun false) (sealed false)
     (armed false) (pc 2))
    |}]
;;

let%expect_test "over SPI: a thread's words come back, each once" =
  let t = Chip.create () in
  let program =
    Asm.assemble_exn
      {|
        li    x, 5
loop:   push  x
        djnz  x, loop
        halt
      |}
  in
  Chip.load t program;
  Chip.start_thread t ~thread:3 ~pc:0;
  Chip.run t ~cycles:200;
  (* The FIFO holds four words; the thread waits to push the fifth. Read more words than
     there are, in one transaction. *)
  let words = Chip.read t ~addr:(Host.fifo ~thread:3) ~count:7 () in
  List.iter words ~f:(fun word ->
    if word land Host.fifo_valid <> 0
    then printf "%d " (word land Params.word_mask)
    else printf "- ");
  [%expect {| 5 4 3 2 1 - - |}]
;;

let%expect_test "over SPI with 16-bit words: the bit before each word says whether it is one" =
  let t = Chip.create () in
  let program =
    Asm.assemble_exn
      {|
        li    x, 0
        push  x
        li    x, 5
        push  x
        li    x, 0
        push  x
        halt
      |}
  in
  Chip.load t program;
  Chip.start_thread t ~thread:3 ~pc:0;
  Chip.run t ~cycles:200;
  (* A word of zero and an empty FIFO both read as zero in 16 bits. *)
  let received =
    Chip.spi t (Spi.read_bytes ~narrow:true ~addr:(Host.fifo ~thread:3) ~count:5 ())
  in
  List.iter2_exn
    (Spi.words_read ~narrow:true received)
    (Spi.flags_read ~narrow:true received)
    ~f:(fun word is_a_word -> if is_a_word then printf "%d " word else printf "- ");
  [%expect {| 0 5 0 - - |}]
;;

(* Every SPI transaction must make exactly the accesses the protocol says, and return
   what they read. *)
let%expect_test "SPI link: random transactions at random speeds" =
  let rng = Random.State.make [| 7 |] in
  let t = Chip.create () in
  let int ~lo ~hi = lo + Random.State.int rng (hi - lo + 1) in
  let transactions = 300 in
  for _ = 1 to transactions do
    let narrow = Random.State.bool rng in
    let increment = Random.State.bool rng in
    let addr = Random.State.int rng (1 lsl Host.addr_bits) in
    let count = int ~lo:0 ~hi:4 in
    let half_period = int ~lo:4 ~hi:9 in
    let mask = (1 lsl Host.addr_bits) - 1 in
    let addr_of index = if increment then (addr + index) land mask else addr in
    ignore (Chip.take_accesses t : (Host.Op.t * int) list);
    if Random.State.bool rng
    then (
      let width = if narrow then 16 else 32 in
      let words = List.init count ~f:(fun _ -> Random.State.int rng (1 lsl width)) in
      (* Sometimes the host gives up partway through the last word. *)
      let bytes = Spi.write_bytes ~narrow ~increment ~addr words in
      let cut = if count > 0 && Random.State.int rng 4 = 0 then int ~lo:1 ~hi:(width - 1) else 0 in
      ignore
        (Chip.spi t ~half_period ~stop_after_bits:((8 * List.length bytes) - cut) bytes
         : int list);
      let expected =
        List.mapi words ~f:(fun index data -> Host.Op.Write { addr = addr_of index; data })
      in
      let expected = if cut > 0 then List.drop_last_exn expected else expected in
      [%test_result: Host.Op.t list] (List.map (Chip.take_accesses t) ~f:fst) ~expect:expected)
    else (
      let received =
        Chip.spi t ~half_period (Spi.read_bytes ~narrow ~increment ~addr ~count ())
      in
      let words = Spi.words_read ~narrow received in
      let accesses = Chip.take_accesses t in
      [%test_result: Host.Op.t list]
        (List.map accesses ~f:fst)
        ~expect:(List.init count ~f:(fun index -> Host.Op.Read { addr = addr_of index }));
      [%test_result: int list]
        words
        ~expect:
          (List.map accesses ~f:(fun (_, rdata) ->
             if narrow then rdata land 0xFFFF else rdata));
      (* Bit 16 of each word read comes ahead of it, whatever the width. *)
      [%test_result: bool list]
        (Spi.flags_read ~narrow received)
        ~expect:(List.map accesses ~f:(fun (_, rdata) -> rdata land Host.fifo_valid <> 0)))
  done;
  printf "%d transactions, %d cycles\n" transactions (Model.cycle t.model);
  [%expect {| 300 transactions, 277923 cycles |}]
;;
