(* The USB device against a USB host that somebody else wrote.

   One side is ours: hw/programs/usb_device.s on the reference model of the chip, with the
   tests' model of the microcontroller (Spec_test.Usb_bench.Mcu). The other side is
   nand2mario's usb_hid_host (https://github.com/nand2mario/usb_hid_host, Apache-2.0),
   unchanged, turned into a library by Verilator (build_host.sh) and loaded into this
   program. The two meet only on the two wires, each side with its own clock. run.sh
   builds everything and runs it in several settings.

   Prints what went over the wires and what the host made of the device, and exits with 0
   if the host set the device up as a keyboard and got every key that was typed. *)
open! Core
open Spec
open Spec_test
open Usb

(* {1 The host, a library that build_host.sh makes} *)

module Their_host = struct
  external open_library : string -> unit = "usb_host_open"
  external tick_library : int -> int = "usb_host_tick" [@@noalloc]
  external report_byte : int -> int = "usb_host_report" [@@noalloc]

  (** What the host shows after one tick of its clock. *)
  type out =
    { pins : int (** bit 0 is D+, bit 1 is D- *)
    ; drives : bool
    ; report : int list option (** a keyboard report: the modifier keys and six keys *)
    ; attached : bool
    ; gave_up : bool
    ; kind : int (** 1 is a keyboard *)
    ; set_up : bool
    }

  let quiet =
    { pins = 0; drives = false; report = None; attached = false; gave_up = false; kind = 0; set_up = false }
  ;;

  let start ~library = open_library library

  (** One tick of the host's clock, with [pins] as it sees the two wires. *)
  let tick ~pins ~reset =
    let a = tick_library (pins lor if reset then 0 else 4) in
    { pins = a land 3
    ; drives = a land 4 <> 0
    ; report = (if a land 8 = 0 then None else Some (List.init 7 ~f:report_byte))
    ; attached = a land 16 <> 0
    ; gave_up = (not reset) && a land 32 <> 0
    ; kind = (a lsr 8) land 7
    ; set_up = a land 0x800 <> 0
    }
  ;;
end

(* {1 Reading the wires}

   Nothing here asks either side what it meant to send: packets are read off the two
   wires the way the specification describes them, with the tests' own description of
   USB (Spec_test.Usb). *)

module Who = struct
  type t =
    | Nobody
    | Host
    | Device
    | Both
  [@@deriving equal]
end

module Wires = struct
  type t =
    { host_bit : float (** the host's bit time, in cycles of the chip's clock *)
    ; device_bit : float
    ; ms_per_cycle : float
    ; quiet : bool
    ; mutable line : Line.t
    ; mutable who : Who.t
    ; mutable since : int
    ; mutable before : Line.t (** the state before this one *)
    ; mutable packet : (Line.t * int) list (** the packet so far, newest first *)
    ; mutable packet_of : Who.t (** [Nobody]: no packet is on the wires *)
    ; mutable ended : (int * Who.t) option (** when the last packet's two low bits ended *)
    ; mutable parts : string list (** the transaction so far, newest first *)
    ; mutable parts_at : int
    ; mutable answered : bool
    ; mutable notes : (int * string) list
    (** what the host showed during the transaction, newest first *)
    ; mutable last : string
    ; mutable last_at : int
    ; mutable last_count : int
    ; counts : int String.Table.t
    ; mutable device_gap : float * float (** shortest and longest, in bit times *)
    ; mutable host_gap : float * float
    }

  let create ~host_bit ~device_bit ~ms_per_cycle ~quiet =
    { host_bit
    ; device_bit
    ; ms_per_cycle
    ; quiet
    ; line = J
    ; who = Nobody
    ; since = 0
    ; before = J
    ; packet = []
    ; packet_of = Nobody
    ; ended = None
    ; parts = []
    ; parts_at = 0
    ; answered = false
    ; notes = []
    ; last = ""
    ; last_at = 0
    ; last_count = 0
    ; counts = String.Table.create ()
    ; device_gap = Float.infinity, 0.
    ; host_gap = Float.infinity, 0.
    }
  ;;

  let count t what = Hashtbl.incr t.counts what
  let counted t what = Hashtbl.find t.counts what |> Option.value ~default:0

  let print_last t =
    if t.last_count > 0 && not t.quiet
    then
      printf
        "%9.3f ms  %s%s\n"
        (Float.of_int t.last_at *. t.ms_per_cycle)
        t.last
        (if t.last_count > 1 then sprintf "   [%d times]" t.last_count else "")
  ;;

  let say t ~at text =
    if String.equal text t.last
    then t.last_count <- t.last_count + 1
    else (
      print_last t;
      t.last <- text;
      t.last_at <- at;
      t.last_count <- 1)
  ;;

  (** The transaction on the wires is over: something else begins. *)
  let flush t =
    if not (List.is_empty t.parts)
    then (
      if not t.answered then count t "requests the device did not answer";
      let parts = if t.answered then t.parts else "device: nothing" :: t.parts in
      say t ~at:t.parts_at (String.concat ~sep:" | " (List.rev parts));
      t.parts <- []);
    List.iter (List.rev t.notes) ~f:(fun (at, text) -> say t ~at text);
    t.notes <- []
  ;;

  (** Something that is not on the wires: what the host shows. It is printed after the
      transaction that is on the wires now, if one is. *)
  let note t ~at text =
    let text = "        " ^ text in
    if List.is_empty t.parts && Who.equal t.packet_of Nobody
    then say t ~at text
    else t.notes <- (at, text) :: t.notes
  ;;

  let bytes_text bytes = String.concat ~sep:" " (List.map bytes ~f:(sprintf "%02x"))

  (** The packet in [runs] (a line state and for how many cycles, oldest first), which
      [who] sent. *)
  let read_packet t ~(who : Who.t) runs : Packet.t Or_error.t =
    let open Or_error.Let_syntax in
    let bit = if Who.equal who Host then t.host_bit else t.device_bit in
    let states =
      List.concat_map runs ~f:(fun (line, cycles) ->
        List.init (Float.iround_nearest_exn (Float.of_int cycles /. bit)) ~f:(fun _ -> line))
    in
    let (_ : Line.t), stuffed =
      List.fold_map states ~init:Line.J ~f:(fun line state -> state, Line.equal state line)
    in
    let%bind bits = unstuff stuffed in
    let%bind () =
      if List.length bits >= 16 && List.equal Bool.equal (List.take bits 8) sync
      then Ok ()
      else Or_error.error_string "no sync pattern"
    in
    let bits = List.drop bits 8 in
    let%bind () =
      if List.length bits % 8 = 0
      then Ok ()
      else Or_error.errorf "%d bits after the sync pattern" (List.length bits)
    in
    let pid_bits, rest = List.split_n bits 8 in
    let%bind pid =
      match Pid.of_byte (int_of_bits pid_bits) with
      | Some pid -> Ok pid
      | None -> Or_error.errorf "no such PID: %02x" (int_of_bits pid_bits)
    in
    match pid with
    | Ack | Nak | Stall ->
      if List.is_empty rest
      then Ok (Packet.Handshake pid)
      else Or_error.error_string "a handshake with something after it"
    | Data0 | Data1 ->
      if crc16_is_good rest
      then
        Ok (Packet.Data { pid; bytes = bytes_of_bits (List.take rest (List.length rest - 16)) })
      else Or_error.error_string "data with a bad CRC"
    | Out | In | Setup ->
      if List.length rest <> 16
      then Or_error.error_string "a token of the wrong length"
      else (
        let fields, sent = List.split_n rest 11 in
        if List.equal Bool.equal (crc5 fields) sent
        then
          Ok
            (Packet.Token
               { pid
               ; address = int_of_bits (List.take fields 7)
               ; endpoint = int_of_bits (List.drop fields 7)
               })
        else Or_error.error_string "a token with a bad CRC")
  ;;

  let packet_text : Packet.t -> string = function
    | Token { pid; address; endpoint } ->
      sprintf "%s to address %d, endpoint %d" (String.uppercase (Sexp.to_string [%sexp (pid : Pid.t)])) address endpoint
    | Data { pid; bytes } ->
      String.strip
        (sprintf "%s %s" (String.uppercase (Sexp.to_string [%sexp (pid : Pid.t)])) (bytes_text bytes))
    | Handshake pid -> String.uppercase (Sexp.to_string [%sexp (pid : Pid.t)])
  ;;

  let packet_done t ~(who : Who.t) ~at =
    let runs = List.rev t.packet in
    let name = if Who.equal who Host then "host" else "device" in
    match read_packet t ~who runs with
    | Error error ->
      count t (sprintf "packets from the %s that cannot be read" name);
      flush t;
      say t ~at (sprintf "%s: cannot be read: %s" name (Error.to_string_hum error))
    | Ok packet ->
      (match who, packet with
       | Host, Token { pid; _ } ->
         flush t;
         count t (sprintf "%s transactions" (String.uppercase (Sexp.to_string [%sexp (pid : Pid.t)])));
         t.parts <- [ packet_text packet ];
         t.parts_at <- at;
         t.answered <- false
       | Host, (Data _ | Handshake _) -> t.parts <- packet_text packet :: t.parts
       | _, _ ->
         t.answered <- true;
         (match packet with
          | Handshake Nak -> count t "answers of NAK (not ready yet)"
          | Handshake Stall -> count t "answers of STALL"
          | _ -> ());
         if List.is_empty t.parts then t.parts_at <- at;
         t.parts <- ("device: " ^ packet_text packet) :: t.parts)
  ;;

  let note_gap t ~(who : Who.t) ~at =
    match t.ended, who with
    | Some (ended, Host), Device ->
      let gap = Float.of_int (at - ended) /. t.host_bit in
      t.device_gap <- Float.min (fst t.device_gap) gap, Float.max (snd t.device_gap) gap
    | Some (ended, Device), Host ->
      let gap = Float.of_int (at - ended) /. t.host_bit in
      t.host_gap <- Float.min (fst t.host_gap) gap, Float.max (snd t.host_gap) gap
    | _ -> ()
  ;;

  (** The wires were at [line], driven by [who], from cycle [since] to [now]. *)
  let run t ~(line : Line.t) ~(who : Who.t) ~since ~now =
    let cycles = now - since in
    if not (Who.equal t.packet_of Nobody)
    then (
      match line with
      | (J | K) when Who.equal who t.packet_of -> t.packet <- (line, cycles) :: t.packet
      | Se0 when Who.equal who t.packet_of ->
        let who = t.packet_of in
        t.packet_of <- Nobody;
        packet_done t ~who ~at:since;
        t.ended <- Some (now, who)
      | _ ->
        count t "packets cut short";
        t.packet_of <- Nobody)
    else (
      match line, who with
      | K, (Host | Device) when Line.equal t.before J ->
        note_gap t ~who ~at:since;
        t.ended <- None;
        t.packet_of <- who;
        t.packet <- [ line, cycles ]
      | Se0, Host ->
        if Float.( > ) (Float.of_int cycles) (4. *. t.host_bit)
        then (
          flush t;
          count t "bus resets";
          say t ~at:since (sprintf "bus reset: both wires low for %.1f ms" (Float.of_int cycles *. t.ms_per_cycle)))
        else count t "keep-alives (both wires low for two bit times)"
      | Se0, Device -> count t "times the device pulled both wires low outside a packet"
      | Se1, _ -> count t "times both wires were high"
      | _ -> ())
  ;;

  (** Call once for every cycle of the chip's clock. *)
  let cycle t ~now ~(line : Line.t) ~(who : Who.t) =
    if Who.equal who Both then count t "cycles in which both sides drove the wires";
    if not (Line.equal line t.line && Who.equal who t.who)
    then (
      run t ~line:t.line ~who:t.who ~since:t.since ~now;
      if not (Line.equal line t.line) then t.before <- t.line;
      t.line <- line;
      t.who <- who;
      t.since <- now)
  ;;

  let finish t =
    flush t;
    print_last t
  ;;
end

(* {1 Typing} *)

(** The report a keyboard sends while [char] is held down. *)
let report_of_char char =
  let key ?(shift = false) code = [ (if shift then 0x02 else 0); 0; code; 0; 0; 0; 0; 0 ] in
  match char with
  | 'a' .. 'z' -> key (4 + Char.to_int char - Char.to_int 'a')
  | 'A' .. 'Z' -> key ~shift:true (4 + Char.to_int char - Char.to_int 'A')
  | '1' .. '9' -> key (30 + Char.to_int char - Char.to_int '1')
  | '0' -> key 39
  | ' ' -> key 44
  | _ -> failwithf "no key for %C" char ()
;;

let released = [ 0; 0; 0; 0; 0; 0; 0; 0 ]

(** What the host shows for a report: the modifier keys and the six keys. *)
let as_the_host_shows report = List.hd_exn report :: List.drop report 2

(* {1 The two together} *)

(* {1 The chip's inputs, written down}

   One line for every access of the microcontroller ("w PINS ADDRESS DATA" or
   "r PINS ADDRESS") and one for every run of cycles without one ("p PINS CYCLES"), for
   replay.ml to give to the hardware. *)

module Inputs = struct
  type t =
    { out : Out_channel.t
    ; mutable pins : int
    ; mutable cycles : int
    }

  let create file = { out = Out_channel.create file; pins = 0; cycles = 0 }

  let flush t =
    if t.cycles > 0 then fprintf t.out "p %d %d\n" t.pins t.cycles;
    t.cycles <- 0
  ;;

  let cycle t ~pins ~(host : Host.Op.t option) =
    match host with
    | None ->
      if pins <> t.pins then flush t;
      t.pins <- pins;
      t.cycles <- t.cycles + 1
    | Some (Write { addr; data }) ->
      flush t;
      fprintf t.out "w %d %d %d\n" pins addr data
    | Some (Read { addr }) ->
      flush t;
      fprintf t.out "r %d %d\n" pins addr
  ;;

  let close t =
    flush t;
    Out_channel.close t.out
  ;;
end

let run ~host ~hw ~chip_mhz ~host_mhz ~host_ppm ~spi_cycles ~keys ~limit_ms ~quiet ~record () =
  (* Time in thirds of a picosecond, in which a cycle of 48 MHz is a whole number. *)
  let period mhz = 3_000_000 / mhz in
  let chip_period = period chip_mhz in
  let host_period =
    Float.iround_nearest_exn (Float.of_int (period host_mhz) *. (1. +. (Float.of_int host_ppm /. 1e6)))
  in
  let host_bit = Float.of_int (host_mhz * 2 / 3 * host_period) /. Float.of_int chip_period in
  let ms_per_cycle = Float.of_int chip_period /. 3e9 in
  let config =
    { Usb_bench.Config.default with
      bit_cycles = Float.iround_nearest_exn (Float.of_int chip_mhz /. 1.5)
    ; spi_cycles
    }
  in
  (* [Harness.program] looks for programs from a directory next to hw/programs. *)
  Core_unix.chdir (Filename.concat hw "bin");
  let bench = Usb_bench.create ~config () in
  let model = bench.model in
  let mcu = bench.mcu in
  let wires =
    Wires.create ~host_bit ~device_bit:(Float.of_int config.bit_cycles) ~ms_per_cycle ~quiet
  in
  printf
    "The chip: %d MHz, %d cycles to a bit (%.3f Mbit/s). The host: %.4f MHz, %.3f Mbit/s.\n\
     The microcontroller: one access to the chip every %.0f us.\n\n\
     %!"
    chip_mhz
    config.bit_cycles
    (Float.of_int chip_mhz /. Float.of_int config.bit_cycles)
    (3e6 /. Float.of_int host_period)
    (1.5 *. Float.of_int (period host_mhz) /. Float.of_int host_period)
    (Float.of_int spi_cycles *. ms_per_cycle *. 1000.);
  Their_host.start ~library:host;
  let host_out = ref Their_host.quiet in
  let chip_time = ref (Model.cycle model * chip_period) in
  let host_time = ref !chip_time in
  let host_ticks = ref 0 in
  let seen = Queue.create () in
  let early = Queue.create () in
  let driven = ref 0 in
  let said_set_up = ref false in
  let set_up_at = ref None in
  let typed_at = ref None in
  (* Everything the chip gets from the first cycle on, the microcontroller's first
     writes included. *)
  let inputs = Option.map record ~f:Inputs.create in
  Option.iter inputs ~f:(fun inputs ->
    Queue.iter bench.recording ~f:(fun (pins, host) -> Inputs.cycle inputs ~pins ~host));
  let stop_at = ref Int.max_value in
  let expected =
    List.concat_map (String.to_list keys) ~f:(fun char ->
      [ as_the_host_shows (report_of_char char); as_the_host_shows released ])
  in
  let limit = Float.iround_nearest_exn (limit_ms /. ms_per_cycle) in
  let wire_levels () =
    let oe = Model.pin_oe model land 3 in
    let out = Model.pin_out model in
    let wire bit ~pulled =
      if !host_out.drives
      then !host_out.pins land bit
      else if oe land bit <> 0
      then out land bit
      else if pulled
      then bit
      else 0
    in
    (* The host pulls both wires down weakly; a low-speed device pulls D- up. *)
    wire 1 ~pulled:false lor wire 2 ~pulled:true, oe
  in
  while Model.cycle model < Int.min limit !stop_at do
    if !chip_time <= !host_time
    then (
      let now = Model.cycle model in
      let pins, oe = wire_levels () in
      let who : Who.t =
        match !host_out.drives, oe <> 0 with
        | false, false -> Nobody
        | true, false -> Host
        | false, true -> Device
        | true, true -> Both
      in
      if oe = 1 || oe = 2 then Wires.count wires "cycles in which the chip drove only one wire";
      if oe <> 0 then incr driven;
      Wires.cycle wires ~now ~line:(Line.of_pins pins) ~who;
      let op = Usb_bench.Mcu.next_op mcu ~cycle:now in
      Option.iter inputs ~f:(fun inputs -> Inputs.cycle inputs ~pins ~host:op);
      Usb_bench.Mcu.result mcu (Model.step_host model ~pins ~host:op);
      (* The keyboard is set up once the host says so and has chosen its configuration
         (one of the host's two engines says so before that). *)
      if !said_set_up && mcu.configuration <> 0 && Option.is_none !set_up_at
      then set_up_at := Some now;
      (match !set_up_at, !typed_at with
       | Some at, None when now > at + Float.iround_nearest_exn (20. /. ms_per_cycle) ->
         typed_at := Some now;
         String.iter keys ~f:(fun char ->
           Usb_bench.Mcu.report mcu (report_of_char char);
           Usb_bench.Mcu.report mcu released)
       | _ -> ());
      chip_time := !chip_time + chip_period)
    else (
      let pins, (_ : int) = wire_levels () in
      let out = Their_host.tick ~pins ~reset:(!host_ticks < 16) in
      incr host_ticks;
      let now = Model.cycle model in
      Option.iter out.report ~f:(fun report ->
        Queue.enqueue (if Option.is_some !typed_at then seen else early) report;
        Wires.note wires ~at:now (sprintf "the host reports the keys: %s" (Wires.bytes_text report));
        if Queue.length seen >= List.length expected && !stop_at = Int.max_value
        then stop_at := now + Float.iround_nearest_exn (5. /. ms_per_cycle));
      if out.set_up && out.kind = 1 && not !said_set_up
      then (
        said_set_up := true;
        Wires.note wires ~at:now "the host says: a keyboard, set up");
      if out.attached && not !host_out.attached
      then Wires.note wires ~at:now "the host sees that something is plugged in";
      if out.gave_up && not !host_out.gave_up
      then (
        Wires.note wires ~at:now "the host gives up on the device";
        stop_at := Int.min !stop_at (now + Float.iround_nearest_exn (2. /. ms_per_cycle)));
      host_out := out;
      host_time := !host_time + host_period)
  done;
  Wires.finish wires;
  Option.iter inputs ~f:Inputs.close;
  let status thread = Model.thread_status (Model.thread model thread) in
  let threads = List.map [ 0; 1; 2 ] ~f:status in
  let got = Queue.to_list seen in
  (* Before a key is pressed, a report can only say that none is. *)
  let early_ok = Queue.for_all early ~f:(List.for_all ~f:(( = ) 0)) in
  let ok =
    Option.is_some !set_up_at
    && early_ok
    && [%equal: int list list] got expected
    && Wires.counted wires "cycles in which both sides drove the wires" = 0
    && not (List.exists threads ~f:(fun s -> s.halted || s.fault))
  in
  let range (shortest, longest) =
    if Float.is_inf shortest then "none" else sprintf "%.2f to %.2f bit times" shortest longest
  in
  printf "\nSimulated: %.1f ms.\n" (Float.of_int (Model.cycle model) *. ms_per_cycle);
  (match !set_up_at with
   | Some at -> printf "The host had the keyboard set up after %.1f ms.\n" (Float.of_int at *. ms_per_cycle)
   | None -> printf "The host did NOT set the device up as a keyboard.\n");
  if not (Queue.is_empty early)
  then
    printf "Before any key was pressed the host showed %d reports, %s.\n" (Queue.length early)
      (if early_ok then "each of no key" else "NOT all of no key");
  printf "Typed %S: the host reported %d of %d key reports%s.\n" keys (List.length got)
    (List.length expected)
    (if [%equal: int list list] got expected then ", each as sent" else ", NOT as sent");
  printf "The chip drove the wires in %d of its %d cycles.\n" !driven (Model.cycle model);
  printf "The device answered %s after the host's packet ended (allowed: 2 to 6.5).\n"
    (range wires.device_gap);
  printf "The host went on %s after the device's packet ended.\n" (range wires.host_gap);
  Hashtbl.to_alist wires.counts
  |> List.sort ~compare:[%compare: string * int]
  |> List.iter ~f:(fun (what, count) -> printf "  %-58s %d\n" what count);
  printf "A thread was late: %b. A thread stopped: %b.\n"
    (List.exists threads ~f:(fun s -> s.overrun))
    (List.exists threads ~f:(fun s -> s.halted || s.fault));
  printf "Bits looked at late: %d.\n"
    (Hashtbl.find bench.notes "deadline: passed before the thread was ready" |> Option.value ~default:0);
  List.iter (List.rev mcu.log) ~f:(printf "The microcontroller: %s\n");
  printf "\n%s\n" (if ok then "PASS" else "FAIL");
  if not ok then exit 1
;;

let () =
  Command_unix.run
    (Command.basic
       ~summary:"The USB device against a USB host that somebody else wrote"
       (let%map_open.Command host =
          flag "host" (required string) ~doc:"FILE the host: a library made by build_host.sh"
        and hw = flag "hw" (optional_with_default "." string) ~doc:"DIR the hw directory"
        and chip_mhz =
          flag "chip-mhz" (optional_with_default 50 int) ~doc:"MHZ the chip's clock: 50 or 48"
        and host_mhz =
          flag "host-mhz" (optional_with_default 48 int) ~doc:"MHZ the host's clock: 48, or 12 for its minimal engine"
        and slower =
          flag "host-slower-ppm" (optional_with_default 0 int)
            ~doc:"PPM how much slower than that the host's clock runs"
        and faster =
          flag "host-faster-ppm" (optional_with_default 0 int) ~doc:"PPM or how much faster"
        and spi_cycles =
          flag "spi-cycles" (optional_with_default 200 int)
            ~doc:"N cycles of the chip's clock between two accesses by the microcontroller"
        and keys = flag "keys" (optional_with_default "Hello" string) ~doc:"TEXT what to type"
        and limit_ms =
          flag "limit-ms" (optional_with_default 2000. float) ~doc:"MS when to give up"
        and quiet = flag "quiet" no_arg ~doc:" leave out what went over the wires"
        and record =
          flag "record" (optional string)
            ~doc:"FILE write the chip's inputs in every cycle here, for replay.exe"
        in
        fun () ->
          let host = Filename_unix.realpath host in
          let hw = Filename_unix.realpath hw in
          let record =
            Option.map record ~f:(fun file ->
              Filename.concat (Filename_unix.realpath (Filename.dirname file)) (Filename.basename file))
          in
          run ~host ~hw ~chip_mhz ~host_mhz ~host_ppm:(slower - faster) ~spi_cycles ~keys ~limit_ms ~quiet
            ~record ()))
;;
