(* The assembler: program text to instruction words.

   One instruction per line:

   {v
   label:  mnemonic operand, operand   for duration   ; comment
   v}

   - Registers: x, y, isr, osr. Clocks: c0 to c7.
   - Pins: uio0-uio7 (bidirectional), uo0-uo7 (outputs), ui0-ui7 (inputs).
   - Numbers: decimal, 0x hex or 0b binary. A label can be used wherever an address can.
   - [.def NAME text] makes NAME stand for one operand, for example [.def TX uo4].
     Whoever assembles the program can give definitions of their own, which win over the
     program's: that is how two programs written for clock c0 run side by side.
   - Threads, for [start] and [stop]: self is the thread that runs the instruction,
     self+1 the next one, up to self+7.
   - [for N] or [for x]: the instruction lasts that many ticks of the thread's clock. *)

open! Core
open Isa

module Program = struct
  type t =
    { origin : int (** address of the first word *)
    ; words : int array
    ; labels : (string * int) list
    ; source_lines : int array (** the line each word came from, counting from 1 *)
    ; data : bool array (** whether each word is data from .data, not an instruction *)
    }
  [@@deriving sexp_of]

  let label_exn t name = List.Assoc.find_exn t.labels name ~equal:String.equal
end

type line =
  { number : int
  ; tokens : string list
  }

let fail fmt = ksprintf failwith fmt

let is_identifier s =
  (not (String.is_empty s))
  && (Char.is_alpha s.[0] || Char.equal s.[0] '_')
  && String.for_all s ~f:(fun c -> Char.is_alphanum c || Char.equal c '_')
;;

(** Splits a line into an optional label and the tokens after it. *)
let split_line text =
  let text =
    match String.lsplit2 text ~on:';' with
    | Some (before, _) -> before
    | None -> text
  in
  let label, rest =
    match String.lsplit2 text ~on:':' with
    | Some (label, rest) -> Some (String.strip label), rest
    | None -> None, text
  in
  let tokens =
    String.split_on_chars rest ~on:[ ' '; '\t'; ','; '\r' ]
    |> List.filter ~f:(fun s -> not (String.is_empty s))
  in
  label, tokens
;;

let reg_of_string s : Reg.t option =
  match String.lowercase s with
  | "x" -> Some X
  | "y" -> Some Y
  | "isr" -> Some Isr
  | "osr" -> Some Osr
  | _ -> None
;;

let indexed ~prefix ~count s =
  let s = String.lowercase s in
  match String.chop_prefix s ~prefix with
  | None -> None
  | Some digits ->
    (match Int.of_string_opt digits with
     | Some n when n >= 0 && n < count && String.for_all digits ~f:Char.is_digit -> Some n
     | Some _ | None -> None)
;;

let assemble_exn ?(origin = 0) ?(defs = []) source =
  let aliases = Hashtbl.create (module String) in
  List.iter defs ~f:(fun (name, value) ->
    if not (is_identifier name) then fail "bad name %S" name;
    Hashtbl.set aliases ~key:name ~data:value);
  let given name = List.Assoc.mem defs name ~equal:String.equal in
  let labels = Hashtbl.create (module String) in
  (* First pass: find labels and definitions, and number the instructions. *)
  let lines =
    String.split_lines source
    |> List.mapi ~f:(fun i text ->
      let label, tokens = split_line text in
      i + 1, label, tokens)
  in
  let instructions = Queue.create () in
  List.iter lines ~f:(fun (number, label, tokens) ->
    try
      Option.iter label ~f:(fun label ->
        if not (is_identifier label) then fail "bad label %S" label;
        if Hashtbl.mem labels label then fail "label %S is defined twice" label;
        Hashtbl.set labels ~key:label ~data:(origin + Queue.length instructions));
      match tokens with
      | [] -> ()
      | [ ".def"; name; value ] ->
        if not (is_identifier name) then fail "bad name %S" name;
        if not (given name) then Hashtbl.set aliases ~key:name ~data:value
      | ".def" :: _ -> fail ".def takes a name and one operand"
      | ".data" :: [] -> fail ".data takes one or more values"
      | ".data" :: cells ->
        (* Two cells to a word, the first in the low half. *)
        List.chunks_of cells ~length:2
        |> List.iter ~f:(fun pair ->
          Queue.enqueue instructions { number; tokens = ".cells" :: pair })
      | directive :: _ when String.is_prefix directive ~prefix:"." ->
        fail "unknown directive %S" directive
      | tokens -> Queue.enqueue instructions { number; tokens }
    with
    | Failure message -> fail "line %d: %s" number message);
  if origin + Queue.length instructions > Params.program_words
  then
    fail
      "program ends at address %d; the last address is %d"
      (origin + Queue.length instructions - 1)
      (Params.program_words - 1);
  (* Second pass: translate each instruction. *)
  let resolve token = Hashtbl.find aliases token |> Option.value ~default:token in
  let reg token =
    match reg_of_string token with
    | Some r -> r
    | None -> fail "expected a register (x, y, isr, osr), got %S" token
  in
  let number token =
    let label name =
      match Hashtbl.find labels name with
      | Some address -> address
      | None -> fail "expected a number or a label, got %S" token
    in
    match Int.of_string_opt token with
    | Some n -> n
    | None ->
      (* @label is the number of the first memory cell of the word at the label. *)
      (match String.chop_prefix token ~prefix:"@" with
       | Some name -> 2 * label name
       | None -> label token)
  in
  (* A register that holds a cell number, with + if it is to go up by one. *)
  let cell_reg token =
    match String.chop_suffix token ~suffix:"+" with
    | Some r -> reg r, true
    | None -> reg token, false
  in
  let output_pin token =
    match indexed ~prefix:"uio" ~count:8 token, indexed ~prefix:"uo" ~count:8 token with
    | Some n, _ -> n
    | None, Some n -> n + 8
    | None, None -> fail "expected an output pin (uio0-uio7 or uo0-uo7), got %S" token
  in
  let input_pin token =
    match indexed ~prefix:"uio" ~count:8 token, indexed ~prefix:"ui" ~count:8 token with
    | Some n, _ -> n
    | None, Some n -> n + 8
    | None, None -> fail "expected an input pin (uio0-uio7 or ui0-ui7), got %S" token
  in
  let clock token =
    match indexed ~prefix:"c" ~count:Params.num_clocks token with
    | Some n -> n
    | None -> fail "expected a clock (c0-c%d), got %S" (Params.num_clocks - 1) token
  in
  let thread_offset token =
    match String.lowercase token with
    | "self" -> 0
    | token ->
      (match indexed ~prefix:"self+" ~count:Params.num_threads token with
       | Some n -> n
       | None ->
         fail "expected a thread (self, or self+1 to self+%d), got %S" (Params.num_threads - 1) token)
  in
  (* A register of the configuration space: a number, a name such as out_set, or a
     register of a clock or CRC object such as c3.limit or crc0.value. The object can be
     a name from .def, so that BIT.limit follows BIT to whichever clock it stands for. *)
  let cfg_addr token =
    match String.lsplit2 token ~on:'.' with
    | Some (object_, register) ->
      let object_ = resolve object_ in
      (match indexed ~prefix:"crc" ~count:Params.num_crcs object_ with
       | Some crc ->
         (match
            List.find Cfg.Crc_reg.all ~f:(fun r -> String.equal (Cfg.Crc_reg.name r) register)
          with
          | Some register -> Cfg.Crc_reg.addr ~crc register
          | None -> fail "expected value, poly, ctrl or feed after the dot, got %S" register)
       | None ->
         let clock = clock object_ in
         (match
            List.find Cfg.Clock_reg.all ~f:(fun r -> String.equal (Cfg.Clock_reg.name r) register)
          with
          | Some register -> Cfg.Clock_reg.addr ~clock register
          | None when String.equal register "out" -> Cfg.Clock_out.addr ~clock
          | None -> fail "expected limit, ctrl, phase, capture or out after the dot, got %S" register))
    | None ->
      (match List.Assoc.find Cfg.named token ~equal:String.equal with
       | Some addr -> addr
       | None -> number token)
  in
  let order : string list -> Bit_order.t = function
    | [] | [ "lsb" ] -> Lsb_first
    | [ "msb" ] -> Msb_first
    | _ -> fail "expected lsb or msb"
  in
  let op_of_tokens tokens : Op.t =
    match tokens with
    | [ "nop" ] -> Nop
    | [ "li"; rd; value ] -> Li (reg rd, number value)
    | [ "mov"; rd; src ] ->
      (match reg_of_string src with
       | Some rs -> Alu { fn = Add; rd = reg rd; rs; operand = Imm 0 }
       | None -> Li (reg rd, number src))
    | name :: operands
      when List.exists Alu.all ~f:(fun a -> String.equal (Alu.to_string a) name) ->
      let fn = List.find_exn Alu.all ~f:(fun a -> String.equal (Alu.to_string a) name) in
      let rd, rs, operand =
        match operands with
        | [ rd; rs; operand ] -> rd, rs, operand
        | [ rd; operand ] -> rd, rd, operand
        | _ -> fail "%s takes a destination, an optional source, and an operand" name
      in
      let operand : Operand.t =
        match reg_of_string operand with
        | Some r -> Reg r
        | None -> Imm (number operand)
      in
      Alu { fn; rd = reg rd; rs = reg rs; operand }
    | [ "set"; pin; level ] ->
      let level : Level.t =
        match String.lowercase level with
        | "0" | "low" -> Low
        | "1" | "high" -> High
        | "z" | "release" -> Release
        | "t" | "toggle" -> Toggle
        | _ -> fail "expected 0, 1, z or t, got %S" level
      in
      Set { pin = output_pin pin; level }
    | "out" :: pin :: count :: rest ->
      Out { pin = output_pin pin; count = number count; order = order rest }
    | "in" :: pin :: count :: rest ->
      In { pin = input_pin pin; count = number count; order = order rest }
    | [ "jmp"; target ] -> Jmp (number target)
    | [ "br"; cond; ra; rb; target ] ->
      let cond : Cond.t =
        match cond with
        | "eq" -> Eq
        | "ne" -> Ne
        | "ltu" -> Ltu
        | "geu" -> Geu
        | _ -> fail "expected eq, ne, ltu or geu, got %S" cond
      in
      Br { cond; ra = reg ra; rb = reg rb; target = number target }
    | [ "brz"; ra; target ] -> Br { cond = Z; ra = reg ra; rb = X; target = number target }
    | [ "brnz"; ra; target ] -> Br { cond = Nz; ra = reg ra; rb = X; target = number target }
    | [ "djnz"; r; target ] -> Djnz { reg = reg r; target = number target }
    | [ "jpin"; pin; target ] ->
      Jpin { pin = input_pin pin; level = true; target = number target }
    | [ "jnpin"; pin; target ] ->
      Jpin { pin = input_pin pin; level = false; target = number target }
    | [ "jev"; target ] -> Jev { level = true; target = number target }
    | [ "jnev"; target ] -> Jev { level = false; target = number target }
    | [ "jpull"; target ] -> Jfifo { fifo = From_host; level = true; target = number target }
    | [ "jnpull"; target ] -> Jfifo { fifo = From_host; level = false; target = number target }
    | [ "jpush"; target ] -> Jfifo { fifo = To_host; level = true; target = number target }
    | [ "jnpush"; target ] -> Jfifo { fifo = To_host; level = false; target = number target }
    | [ "jal"; rd; target ] -> Jal { rd = reg rd; target = number target }
    | [ "jr"; rs ] -> Jr (reg rs)
    | [ "ld"; rd; addr ] ->
      let addr, increment = cell_reg addr in
      Load { rd = reg rd; addr; increment }
    | [ "st"; rs; addr ] ->
      let addr, increment = cell_reg addr in
      Store { rs = reg rs; addr; increment }
    | [ "use"; c ] -> Use { clock = clock c; restart = false }
    | [ "use"; c; "restart" ] -> Use { clock = clock c; restart = true }
    | [ "cfgw"; addr; src ] -> Cfg_write { addr = cfg_addr addr; src = reg src }
    | [ "cfgr"; dst; addr ] -> Cfg_read { dst = reg dst; addr = cfg_addr addr }
    | [ "start"; thread; target ] ->
      Start { thread = thread_offset thread; target = number target }
    | [ "stop"; thread ] -> Stop { thread = thread_offset thread }
    | [ "push"; rs ] -> Push (reg rs)
    | [ "pull"; rd ] -> Pull (reg rd)
    | [ "rebase" ] -> Rebase
    | [ "halt" ] -> Halt
    | mnemonic :: _ -> fail "cannot make sense of this %S instruction" mnemonic
    | [] -> fail "empty instruction"
  in
  let instruction_of_tokens tokens : Isa.t =
    let tokens = List.map tokens ~f:resolve in
    let body, dur =
      match List.split_while tokens ~f:(fun token -> not (String.equal token "for")) with
      | body, [] -> body, Dur.No_wait
      | body, [ "for"; ticks ] ->
        ( body
        , (match reg_of_string ticks with
           | Some r -> Dur.Ticks_reg r
           | None -> Ticks (number ticks)) )
      | _, _ -> fail "expected one duration after 'for'"
    in
    match body with
    | [ "wait"; ticks ] when Dur.equal dur No_wait -> { op = Nop; dur = Ticks (number ticks) }
    | _ -> { op = op_of_tokens body; dur }
  in
  let instructions = Queue.to_array instructions in
  let is_data { tokens; _ } =
    match tokens with
    | ".cells" :: _ -> true
    | _ -> false
  in
  let cell token =
    let value = number (resolve token) in
    if value < 0 || value > Params.word_mask then fail "a cell holds 0 to %d" Params.word_mask;
    value
  in
  let words =
    Array.map instructions ~f:(fun { number; tokens } ->
      try
        match tokens with
        | [ ".cells"; low ] -> cell low
        | [ ".cells"; low; high ] -> cell low lor (cell high lsl Params.word_bits)
        | _ ->
          let instruction = instruction_of_tokens tokens in
          (match Isa.validate instruction with
           | Ok () -> ()
           | Error error -> fail "%s" (Error.to_string_hum error));
          Isa.encode_exn instruction
      with
      | Failure message -> fail "line %d: %s" number message)
  in
  { Program.origin
  ; words
  ; data = Array.map instructions ~f:is_data
  ; labels = Hashtbl.to_alist labels |> List.sort ~compare:[%compare: string * int]
  ; source_lines = Array.map instructions ~f:(fun line -> line.number)
  }
;;

let assemble ?origin ?defs source =
  match assemble_exn ?origin ?defs source with
  | program -> Ok program
  | exception Failure message -> Or_error.error_string message
;;

(** What looks wrong in a program that assembles, as messages with line numbers.

    One trap is checked: an instruction that looks at pins sees the sample taken on the
    thread's last deadline, and only an instruction with a duration (or [rebase]) makes a
    new one. A loop that looks at pins and never lets time pass sees the same sample for
    ever. [jpin] with no duration, jumping to itself to wait for a pin, is the usual case;
    it needs "for 1". *)
let warnings (program : Program.t) =
  let size = Array.length program.words in
  let instructions = Array.map program.words ~f:Isa.decode in
  let index address =
    let i = address - program.origin in
    Option.some_if (i >= 0 && i < size) i
  in
  (* Instructions after which the thread sees a new sample. *)
  let renews ({ op; dur } : Isa.t) =
    (not (Dur.equal dur No_wait))
    ||
    match op with
    | Rebase -> true
    | _ -> false
  in
  let successors i =
    let next = [ program.origin + i + 1 ] in
    (match instructions.(i).op with
     | Jmp target -> [ target ]
     | Br { target; _ }
     | Djnz { target; _ }
     | Jpin { target; _ }
     | Jev { target; _ }
     | Jfifo { target; _ } -> target :: next
     | Jal { target; _ } -> [ target ]
     (* Where a jump through a register goes is not known here. *)
     | Jr _ | Halt | Illegal -> []
     | _ -> next)
    |> List.filter_map ~f:index
  in
  (* Can the thread come back to instruction [start] without seeing a new sample? *)
  let comes_back_unchanged start =
    let seen = Array.create ~len:size false in
    let rec visit i =
      i = start
      || ((not seen.(i))
          && (not (renews instructions.(i)))
          &&
          (seen.(i) <- true;
           List.exists (successors i) ~f:visit))
    in
    List.exists (successors start) ~f:visit
  in
  List.filter_map (List.range 0 size) ~f:(fun i ->
    let instruction = instructions.(i) in
    if (not program.data.(i))
       && Op.needs_snapshot instruction.op
       && (not (renews instruction))
       && comes_back_unchanged i
    then
      Some
        (sprintf
           "line %d: '%s' is in a loop that never lets time pass, so it sees the same sample \
            of the pins every time round; give an instruction in the loop a duration, such \
            as 'for 1'"
           program.source_lines.(i)
           (Isa.to_string instruction))
    else None)
;;

(** The program as a listing: address, word and instruction on each line. *)
let listing (program : Program.t) =
  Array.to_list program.words
  |> List.mapi ~f:(fun address word ->
    sprintf
      "%03x  %08x  %s"
      (program.origin + address)
      word
      (if program.data.(address)
       then
         sprintf
           ".data 0x%04x, 0x%04x"
           (word land Params.word_mask)
           (word lsr Params.word_bits)
       else Isa.to_string (Isa.decode word)))
  |> String.concat ~sep:"\n"
;;
