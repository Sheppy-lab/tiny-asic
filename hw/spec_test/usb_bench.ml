(* A test bench for the USB device program: the chip (the reference model, running
   programs/usb_device.s), a microcontroller on its host link, and a PC on the two
   wires.

   The PC and the microcontroller are written here, apart from the chip. The PC keeps
   to the timing in the USB specification and checks what comes back cycle by cycle. *)

open! Core
open Spec
open Usb

module Config = struct
  type t =
    { bit_cycles : int (** chip clock cycles in one of the device's bit times *)
    ; host_bit : float (** the PC's bit time, in chip clock cycles *)
    ; host_jitter : float (** each of the PC's edges is early or late by up to this *)
    ; turnaround : float (** bit times the PC leaves between packets *)
    ; spi_cycles : int (** chip clock cycles one access by the microcontroller takes *)
    ; seed : int
    }

  let default =
    { bit_cycles = 32
    ; host_bit = 32.
    ; host_jitter = 0.
    ; turnaround = 3.
    ; spi_cycles = 200
    ; seed = 1
    }
  ;;
end

let hex bytes = String.concat ~sep:" " (List.map bytes ~f:(sprintf "%02x"))

(** Bytes in rows of sixteen, under a name. *)
let print_bytes name bytes =
  printf "%s:\n" name;
  List.chunks_of bytes ~length:16 |> List.iter ~f:(fun row -> printf "  %s\n" (hex row))
;;

(* {1 The microcontroller} *)

(** The cells of the program that the microcontroller uses, by number. *)
module Cells = struct
  type t =
    { tok : int
    ; buf : int
    ; stat : int
    ; ep : int array
    }

  let of_program (program : Asm.Program.t) =
    let cell name = 2 * Asm.Program.label_exn program name in
    { tok = cell "tok"
    ; buf = cell "buf"
    ; stat = cell "stat"
    ; ep = [| cell "ep0"; cell "ep1" |]
    }
  ;;
end

module Descriptors = struct
  let device =
    [ 0x12; 0x01; 0x10; 0x01; 0x00; 0x00; 0x00; 0x08; 0x09; 0x12; 0x01; 0x00; 0x00; 0x01 ]
    @ [ 0x00; 0x00; 0x00; 0x01 ]
  ;;

  let report =
    [ 0x05; 0x01; 0x09; 0x06; 0xA1; 0x01; 0x05; 0x07; 0x19; 0xE0; 0x29; 0xE7; 0x15; 0x00 ]
    @ [ 0x25; 0x01; 0x75; 0x01; 0x95; 0x08; 0x81; 0x02; 0x95; 0x01; 0x75; 0x08; 0x81; 0x01 ]
    @ [ 0x95; 0x05; 0x75; 0x01; 0x05; 0x08; 0x19; 0x01; 0x29; 0x05; 0x91; 0x02; 0x95; 0x01 ]
    @ [ 0x75; 0x03; 0x91; 0x01; 0x95; 0x06; 0x75; 0x08; 0x15; 0x00; 0x25; 0x65; 0x05; 0x07 ]
    @ [ 0x19; 0x00; 0x29; 0x65; 0x81; 0x00; 0xC0 ]
  ;;

  (** Configuration, interface, HID and endpoint descriptors: a boot keyboard that is
      asked for its keys every 10 ms on endpoint 1, takes its power from the bus and
      cannot wake a sleeping PC. *)
  let configuration =
    [ 0x09; 0x02; 0x22; 0x00; 0x01; 0x01; 0x00; 0x80; 0x32 ]
    @ [ 0x09; 0x04; 0x00; 0x00; 0x01; 0x03; 0x01; 0x01; 0x00 ]
    @ [ 0x09; 0x21; 0x11; 0x01; 0x00; 0x01; 0x22; List.length report; 0x00 ]
    @ [ 0x07; 0x05; 0x81; 0x03; 0x08; 0x00; 0x0A ]
  ;;
end

(** The two bytes after the PID of a token for [address] and [endpoint], as the program
    keeps them: one word, the first byte in the low half. *)
let token_word ~address ~endpoint =
  let fields = bits_of_int address ~count:7 @ bits_of_int endpoint ~count:4 in
  int_of_bits (fields @ crc5 fields)
;;

module Mcu = struct
  type op =
    | Write of int * int
    | Read of int * (int -> unit)

  (** A packet to make ready on an endpoint. *)
  type job =
    { endpoint : int
    ; pid : Pid.t
    ; bytes : int list
    ; generation : int
    }

  type control =
    | Idle
    | In_data of
        { rest : int list (** what follows the packet that is ready now *)
        ; next : Pid.t
        ; zero_length : bool (** an empty packet has to end the data *)
        }
    | Out_data of int list (** the request whose data is awaited *)
    | Status of (unit -> unit) (** what to do once the host has taken the empty packet *)

  type t =
    { cells : Cells.t
    ; spi_cycles : int
    ; ops : op Queue.t
    ; mutable ready_at : int
    ; mutable reading : (int -> unit) option
    ; jobs : job Queue.t
    ; mutable running : job option
    ; generation : int array
    ; mutable address : int
    ; mutable configuration : int
    ; mutable protocol : int (** 0: the boot protocol; 1: reports as the descriptor says *)
    ; mutable idle : int (** how often the PC wants an unchanged report again; 0 is never *)
    ; mutable control : control
    ; mutable ep1_pid : Pid.t
    ; reports : int list Queue.t
    ; mutable ep1_busy : bool
    ; mutable leds : int list
    ; mutable now : int
    ; mutable last_reset : int (** when the watch thread last reported both lines low *)
    ; mutable log : string list
    ; mutable accesses : int
    }

  let create ~cells ~spi_cycles =
    { cells
    ; spi_cycles
    ; ops = Queue.create ()
    ; ready_at = 0
    ; reading = None
    ; jobs = Queue.create ()
    ; running = None
    ; generation = [| 0; 0 |]
    ; address = 0
    ; configuration = 0
    ; protocol = 1
    ; idle = 0
    ; control = Idle
    ; ep1_pid = Data0
    ; reports = Queue.create ()
    ; ep1_busy = false
    ; leds = []
    ; now = 0
    ; last_reset = -1_000_000
    ; log = []
    ; accesses = 0
    }
  ;;

  let say t fmt = ksprintf (fun s -> t.log <- s :: t.log) fmt
  let write t addr data = Queue.enqueue t.ops (Write (addr, data))
  let read t addr k = Queue.enqueue t.ops (Read (addr, k))

  (** Writes cells [first], [first + 1], ...; [first] must be even. *)
  let write_cells t ~first cells =
    assert (first % 2 = 0);
    List.chunks_of cells ~length:2
    |> List.iteri ~f:(fun i pair ->
      let low, high =
        match pair with
        | [ low; high ] -> low, high
        | [ low ] -> low, 0
        | _ -> assert false
      in
      write t (Host.program ~addr:((first / 2) + i)) (low lor (high lsl 16)))
  ;;

  (* Making a packet ready: write it, have the crc thread add the CRC, then let it go.
     One at a time, because the crc thread does one at a time. A packet that was
     cancelled meanwhile (a new SETUP came) is not let go. *)

  let under_marker byte = 0x100 lor byte

  let rec start_job t =
    match t.running, Queue.dequeue t.jobs with
    | Some _, _ | None, None -> ()
    | None, Some job ->
      if job.generation <> t.generation.(job.endpoint)
      then start_job t
      else (
        t.running <- Some job;
        let first = t.cells.ep.(job.endpoint) in
        write_cells
          t
          ~first
          ([ 0; under_marker (Pid.to_byte job.pid) ] @ List.map job.bytes ~f:under_marker @ [ 0 ]);
        write t (Host.fifo ~thread:1) first)
  ;;

  let crc_done t =
    (match t.running with
     | None -> say t "the crc thread answered, but nothing was asked of it"
     | Some job ->
       if job.generation = t.generation.(job.endpoint)
       then
         write_cells
           t
           ~first:t.cells.ep.(job.endpoint)
           [ 1; under_marker (Pid.to_byte job.pid) ]);
    t.running <- None;
    start_job t
  ;;

  let send t ~endpoint pid bytes =
    Queue.enqueue t.jobs { endpoint; pid; bytes; generation = t.generation.(endpoint) };
    start_job t
  ;;

  (** Takes back whatever endpoint [endpoint] has ready or is getting ready. *)
  let cancel t ~endpoint =
    t.generation.(endpoint) <- t.generation.(endpoint) + 1;
    write_cells t ~first:t.cells.ep.(endpoint) [ 0; 0 ]
  ;;

  let release t = write_cells t ~first:t.cells.stat [ 0; 0 ]

  let set_address t address =
    t.address <- address;
    write_cells
      t
      ~first:t.cells.tok
      [ token_word ~address ~endpoint:0; token_word ~address ~endpoint:1 ]
  ;;

  let toggle : Pid.t -> Pid.t = function
    | Data0 -> Data1
    | _ -> Data0
  ;;

  (* Endpoint 1: the keys. *)

  let next_report t =
    if not t.ep1_busy
    then (
      match Queue.dequeue t.reports with
      | None -> ()
      | Some report ->
        t.ep1_busy <- true;
        send t ~endpoint:1 t.ep1_pid report)
  ;;

  let report t bytes =
    Queue.enqueue t.reports bytes;
    next_report t
  ;;

  (* Endpoint 0: requests. *)

  let send_data t ~rest ~pid ~zero_length =
    let now, rest = List.split_n rest 8 in
    let zero_length = zero_length && List.length now = 8 in
    send t ~endpoint:0 pid now;
    t.control
    <- (if List.is_empty rest && not zero_length
        then Idle
        else In_data { rest; next = toggle pid; zero_length })
  ;;

  let status t after =
    send t ~endpoint:0 Data1 [];
    t.control <- Status after
  ;;

  let stall t =
    say t "a request it does not know: STALL";
    write_cells t ~first:t.cells.ep.(0) [ 1; under_marker (Pid.to_byte Stall); 0 ];
    t.control <- Idle
  ;;

  let setup t request =
    cancel t ~endpoint:0;
    (match request with
     | [ kind; code; value_low; value_high; _; _; length_low; length_high ] ->
       let length = length_low lor (length_high lsl 8) in
       let answer bytes =
         let bytes = List.take bytes length in
         send_data t ~rest:bytes ~pid:Data1 ~zero_length:(List.length bytes < length)
       in
       (match kind, code, value_high with
        | 0x80, 0x06, 0x01 -> answer Descriptors.device
        | 0x80, 0x06, 0x02 -> answer Descriptors.configuration
        | 0x81, 0x06, 0x22 -> answer Descriptors.report
        | 0x80, 0x08, _ -> answer [ t.configuration ]
        (* Status, of the device, the interface or an endpoint: nothing to tell. *)
        | (0x80 | 0x81 | 0x82), 0x00, _ -> answer [ 0; 0 ]
        | 0x00, 0x05, _ -> status t (fun () -> set_address t value_low)
        | 0x00, 0x09, _ -> status t (fun () -> t.configuration <- value_low)
        (* What a keyboard that works before the PC's system has started must take: the
           idle rate and the protocol. Both protocols give this keyboard's reports the
           same eight bytes, and it sends a report only when a key changes. *)
        | 0x21, 0x0A, _ -> status t (fun () -> t.idle <- value_high)
        | 0xA1, 0x02, _ -> answer [ t.idle ]
        | 0x21, 0x0B, _ -> status t (fun () -> t.protocol <- value_low)
        | 0xA1, 0x03, _ -> answer [ t.protocol ]
        | 0x21, 0x09, _ -> t.control <- Out_data request
        | _ -> stall t)
     | _ -> say t "a SETUP packet of %d bytes" (List.length request));
    release t
  ;;

  let out t bytes =
    (match t.control with
     | Out_data _ ->
       t.leds <- bytes;
       status t ignore
     | Idle | In_data _ | Status _ ->
       (* The host ends a request by sending an empty packet. *)
       cancel t ~endpoint:0;
       t.control <- Idle);
    release t
  ;;

  let delivered t ~endpoint =
    if endpoint = 1
    then (
      t.ep1_busy <- false;
      t.ep1_pid <- toggle t.ep1_pid;
      next_report t)
    else (
      match t.control with
      | In_data { rest; next; zero_length } -> send_data t ~rest ~pid:next ~zero_length
      | Status after ->
        t.control <- Idle;
        after ()
      | Idle | Out_data _ -> ())
  ;;

  let bus_event t word =
    if word = t.cells.ep.(0)
    then delivered t ~endpoint:0
    else if word = t.cells.ep.(1)
    then delivered t ~endpoint:1
    else (
      (* Data arrived: the event says what, the cells hold it. *)
      let word_at cell k = read t (Host.program ~addr:(cell / 2)) k in
      word_at t.cells.buf (fun first ->
        word_at (t.cells.buf + 2) (fun second ->
          let bytes =
            List.concat_map [ first; second ] ~f:(fun word ->
              List.init 4 ~f:(fun i -> (word lsr (8 * i)) land 0xFF))
          in
          let count = (word land 0xFF) - 3 in
          match word lsr 8 with
          | 0x2D -> setup t bytes
          | 0xE1 -> out t (List.take bytes count)
          | _ -> say t "an event it does not know: %04x" word)))
  ;;

  (* The watch thread reports the lines every 1.2 ms for as long as nothing moves. *)
  let watch_event t lines =
    if lines land 3 = 0
    then (
      (* Both low: a reset. It lasts 10 ms or more, so this comes several times. *)
      if t.now - t.last_reset > 200_000 then say t "bus reset";
      t.last_reset <- t.now;
      cancel t ~endpoint:0;
      cancel t ~endpoint:1;
      Queue.clear t.reports;
      t.ep1_busy <- false;
      t.ep1_pid <- Data0;
      t.control <- Idle;
      t.configuration <- 0;
      t.protocol <- 1;
      t.idle <- 0;
      set_address t 0;
      release t)
  ;;

  (** Looks for words from the three threads. *)
  let poll t =
    read t Host.fifo_status (fun status ->
      let from thread k =
        if status land Host.Fifo_status.readable ~thread <> 0
        then read t (Host.fifo ~thread) (fun word -> k (word land 0xFFFF))
      in
      from 0 (bus_event t);
      from 1 (fun (_ : int) -> crc_done t);
      from 2 (watch_event t))
  ;;

  (** The access to make in this cycle, if any. *)
  let next_op t ~cycle : Host.Op.t option =
    t.now <- cycle;
    if cycle < t.ready_at
    then None
    else (
      if Queue.is_empty t.ops then poll t;
      t.ready_at <- cycle + t.spi_cycles;
      t.accesses <- t.accesses + 1;
      match Queue.dequeue_exn t.ops with
      | Write (addr, data) -> Some (Write { addr; data })
      | Read (addr, k) ->
        t.reading <- Some k;
        Some (Read { addr }))
  ;;

  let result t data =
    Option.iter t.reading ~f:(fun k ->
      t.reading <- None;
      k data)
  ;;
end

(* {1 The chip and the wires} *)

module Reply = struct
  type t =
    | Packet of Packet.t
    | Silence
    | Garbled of string
  [@@deriving sexp_of, equal]
end

type t =
  { model : Model.t
  ; config : Config.t
  ; mcu : Mcu.t
  ; random : Random.State.t
  ; pads : Line.t option Queue.t (** what the chip drove in each cycle *)
  ; mutable host_drive : Line.t option
  ; mutable line_free_at : int (** the cycle in which the last packet's SE0 ended *)
  ; mutable shortest_gap : float (** between a packet of the PC and the chip's answer, *)
  ; mutable longest_gap : float (** in bit times *)
  ; mutable answers : int
  ; notes : int String.Table.t (** how often each noteworthy thing happened in the chip *)
  ; recording : (int * Host.Op.t option) Queue.t
  (** the chip's inputs in every cycle: the pins, and the microcontroller's access. The
      same inputs given to the hardware must make it do the same. *)
  }

let thread_of_label = [ "bus", 0; "crc", 1; "watch", 2 ]
let now t = Model.cycle t.model

(** One cycle of the chip's clock, with [host] as the access on the host link. *)
let step_with t ~host =
  let cycle = now t in
  let device =
    match Model.pin_oe t.model land 3 with
    | 0 -> None
    | 3 -> Some (Line.of_pins (Model.pin_out t.model))
    | _ -> raise_s [%message "the chip drives only one of the two lines" (cycle : int)]
  in
  let line : Line.t =
    match device, t.host_drive with
    | Some line, None | None, Some line -> line
    | None, None -> J
    | Some _, Some _ -> raise_s [%message "the chip and the PC both drive the lines" (cycle : int)]
  in
  let pins = Line.to_pins line in
  Queue.enqueue t.recording (pins, host);
  Queue.enqueue t.pads device;
  Model.step_host t.model ~pins ~host
;;

let step t =
  let host = Mcu.next_op t.mcu ~cycle:(now t) in
  Mcu.result t.mcu (step_with t ~host)
;;

(** What the microcontroller writes to the chip before anything else: the program, the
    clocks, the CRC objects, the schedule, and the three threads' starting points. *)
let set_up (config : Config.t) (program : Asm.Program.t) =
  let bit = config.bit_cycles in
  let on_edges_of_d_minus =
    Cfg.Clock_ctrl.to_int { Cfg.Clock_ctrl.default with on_edge = Resync; polarity = Both; pin = 1 }
  in
  let clock n ~period ~phase ~ctrl =
    [ Cfg.Clock_reg.addr ~clock:n Limit, period - 1
    ; Cfg.Clock_reg.addr ~clock:n Phase, phase
    ; Cfg.Clock_reg.addr ~clock:n Ctrl, ctrl
    ]
  in
  let crc n (ctrl : Cfg.Crc_ctrl.t) =
    [ Cfg.Crc_reg.addr ~crc:n Poly, 0xA001; Cfg.Crc_reg.addr ~crc:n Ctrl, Cfg.Crc_ctrl.to_int ctrl ]
  in
  List.concat
    [ Array.to_list program.words
      |> List.mapi ~f:(fun i word -> Host.program ~addr:(program.origin + i), word)
    ; clock 0 ~period:bit ~phase:(bit / 2) ~ctrl:on_edges_of_d_minus
    ; clock 1 ~period:bit ~phase:0 ~ctrl:(Cfg.Clock_ctrl.to_int Cfg.Clock_ctrl.default)
    ; (* 1.2 ms *)
      clock 2 ~period:(1800 * bit) ~phase:0 ~ctrl:on_edges_of_d_minus
    ; crc 0 { Cfg.Crc_ctrl.default with follow_in = true; thread = 0 }
    ; crc 1 Cfg.Crc_ctrl.default
    ; (* The bus thread has every second slot; the other two share the rest. *)
      List.init Params.num_slots ~f:(fun slot ->
        Host.slot ~index:slot, if slot % 2 = 0 then 0 else if slot % 4 = 1 then 1 else 2)
    ; List.map thread_of_label ~f:(fun (label, thread) ->
        ( Host.thread_ctrl ~thread
        , Host.Thread_ctrl.to_int
            (Host.Thread_ctrl.start ~pc:(Asm.Program.label_exn program label)) ))
    ]
;;

let create ?(config = Config.default) () =
  let program = Harness.program "usb_device.s" in
  let model = Model.create () in
  let notes = String.Table.create () in
  model.note <- Hashtbl.incr notes;
  let t =
    { model
    ; config
    ; mcu = Mcu.create ~cells:(Cells.of_program program) ~spi_cycles:config.spi_cycles
    ; random = Random.State.make [| config.seed |]
    ; pads = Queue.create ()
    ; host_drive = None
    ; line_free_at = 0
    ; shortest_gap = Float.infinity
    ; longest_gap = 0.
    ; answers = 0
    ; notes
    ; recording = Queue.create ()
    }
  in
  List.iter (set_up config program) ~f:(fun (addr, data) ->
    ignore (step_with t ~host:(Some (Write { addr; data })) : int));
  t
;;

let run_until t cycle =
  while now t < cycle do
    step t
  done
;;

(* {1 The PC} *)

let bits t n = Float.iround_nearest_exn (n *. t.config.host_bit)

(** Drives each of [states] for one bit time, starting no sooner than the gap between
    packets allows, and lets go of the lines after the last. *)
let drive t (states : Line.t list) =
  let start = Int.max (now t + 1) (t.line_free_at + bits t t.config.turnaround) in
  let jitter () =
    if Float.equal t.config.host_jitter 0.
    then 0.
    else Random.State.float_range t.random (-.t.config.host_jitter) t.config.host_jitter
  in
  let edge i =
    Float.iround_nearest_exn
      (Float.of_int start +. (Float.of_int i *. t.config.host_bit) +. if i = 0 then 0. else jitter ())
  in
  List.iteri states ~f:(fun i state ->
    run_until t (edge i);
    t.host_drive <- Some state;
    if i > 0 && Line.equal state J && Line.equal (List.nth_exn states (i - 1)) Se0
    then t.line_free_at <- now t);
  run_until t (start + bits t (Float.of_int (List.length states)));
  t.host_drive <- None
;;

let send ?(damage = Fn.id) t packet = drive t (damage (line_states packet))

(** What the low-speed devices on a bus get every millisecond when nothing else is sent
    to them. *)
let keep_alive t = drive t [ Se0; Se0; J ]

(** Holds both lines low, as a PC does to a device it has just found. *)
let reset t ~ms =
  run_until t (now t + 1);
  t.host_drive <- Some Se0;
  run_until t (now t + bits t (1500. *. ms));
  t.host_drive <- None;
  t.line_free_at <- now t
;;

(** Idles for [ms], sending what keeps a low-speed device awake. *)
let idle t ~ms =
  for _ = 1 to ms do
    run_until t (now t + bits t 1495.);
    keep_alive t
  done
;;

(** Waits for the chip's answer to the packet just sent, and reads it the way the
    specification describes the signal: every bit time the same length, counted in chip
    clock cycles from the first edge; two bit times with both lines low at the end, one
    at J, and then the lines let go. *)
let answer t : Reply.t =
  let sent = t.line_free_at in
  let driven () = Option.is_some (Queue.last_exn t.pads) in
  let give_up = sent + bits t 18. in
  while (not (driven ())) && now t < give_up do
    step t
  done;
  if not (driven ())
  then Silence
  else (
    let first = now t - 1 in
    let longest = first + (200 * t.config.bit_cycles) in
    while driven () && now t < longest do
      step t
    done;
    let last = now t - 1 in
    let bit = t.config.bit_cycles in
    let gap = Float.of_int (first - sent) /. t.config.host_bit in
    t.shortest_gap <- Float.min t.shortest_gap gap;
    t.longest_gap <- Float.max t.longest_gap gap;
    t.answers <- t.answers + 1;
    let result =
      let open Or_error.Let_syntax in
      let%bind () =
        if driven () then Or_error.error_string "the chip does not let go of the lines" else Ok ()
      in
      let%bind () =
        if (last - first) % bit = 0
        then Ok ()
        else Or_error.errorf "it drove the lines for %d cycles" (last - first)
      in
      let%bind states =
        List.init ((last - first) / bit) ~f:(fun i ->
          let from = first + (i * bit) in
          let state = Option.value_exn (Queue.get t.pads from) in
          if List.for_all (List.range from (from + bit)) ~f:(fun cycle ->
               [%equal: Line.t option] (Queue.get t.pads cycle) (Some state))
          then Ok state
          else Or_error.errorf "the lines changed inside bit time %d" i)
        |> Or_error.all
      in
      let count = List.length states in
      let%bind () =
        if count >= 3 && [%equal: Line.t list] (List.drop states (count - 3)) [ Se0; Se0; J ]
        then Ok ()
        else Or_error.error_string "it does not end with two bit times low and one at J"
      in
      t.line_free_at <- last - bit;
      packet_of_line_states (List.take states (count - 3))
    in
    match result with
    | Ok packet -> Packet packet
    | Error error -> Garbled (Error.to_string_hum error))
;;

(** How the PC's side of things went, for the tests to print. *)
let summary t =
  let status thread = Model.thread_status (Model.thread t.model thread) in
  let threads = List.map [ 0; 1; 2 ] ~f:status in
  [%message
    ""
      ~answers:(t.answers : int)
      ~shortest_gap_in_bit_times:(sprintf "%.2f" t.shortest_gap)
      ~longest_gap_in_bit_times:(sprintf "%.2f" t.longest_gap)
      ~a_thread_was_late:(List.exists threads ~f:(fun s -> s.overrun) : bool)
      ~bits_looked_at_late:
        (Hashtbl.find t.notes "deadline: passed before the thread was ready" |> Option.value ~default:0
         : int)
      ~a_thread_stopped:(List.exists threads ~f:(fun s -> s.halted || s.fault) : bool)
      ~microcontroller_said:(List.rev t.mcu.log : string list)]
;;

(* {1 Transactions, as a PC's USB stack makes them} *)

module Pc = struct
  type bench = t

  type t =
    { bench : bench
    ; mutable address : int
    ; mutable naks : int
    ; mutable retries : int (** packets sent again because no answer came *)
    ; mutable repeats : int (** packets the device sent again because it missed our ACK *)
    ; mutable keys_expect : Pid.t
    }

  let create bench =
    { bench; address = 0; naks = 0; retries = 0; repeats = 0; keys_expect = Data0 }
  ;;
  let token t pid ~endpoint = send t.bench (Token { pid; address = t.address; endpoint })

  let setup ?damage t bytes =
    token t Setup ~endpoint:0;
    send ?damage t.bench (Data { pid = Data0; bytes });
    answer t.bench
  ;;

  let in_ ?(acknowledge = true) t ~endpoint =
    token t In ~endpoint;
    let reply = answer t.bench in
    (match reply with
     | Packet (Data _) when acknowledge -> send t.bench (Handshake Ack)
     | Packet _ | Silence | Garbled _ -> ());
    reply
  ;;

  let out ?damage t ~endpoint pid bytes =
    token t Out ~endpoint;
    send ?damage t.bench (Data { pid; bytes });
    answer t.bench
  ;;

  (** Repeats a transaction while the device says it is not ready, or says nothing. *)
  let rec persist ?(tries = 0) t transaction =
    match (transaction () : Reply.t) with
    | Packet (Handshake Nak) when tries < 2000 ->
      t.naks <- t.naks + 1;
      persist ~tries:(tries + 1) t transaction
    | Silence when tries < 3 ->
      t.retries <- t.retries + 1;
      persist ~tries:(tries + 1) t transaction
    | reply -> reply
  ;;

  let fail what (reply : Reply.t) = raise_s [%message what (reply : Reply.t)]

  let request ~kind ~code ~value ~index ~length =
    [ kind; code; value land 0xFF; value lsr 8; index land 0xFF; index lsr 8 ]
    @ [ length land 0xFF; length lsr 8 ]
  ;;

  let begin_ t request =
    match persist t (fun () -> setup t request) with
    | Packet (Handshake Ack) -> ()
    | reply -> fail "SETUP was not acknowledged" reply
  ;;

  (** A request that the device answers with data. *)
  let read t ~kind ~code ~value ~index ~length =
    begin_ t (request ~kind ~code ~value ~index ~length);
    let rec data ~(expect : Pid.t) acc =
      match persist t (fun () -> in_ t ~endpoint:0) with
      | Packet (Data { pid; bytes }) when Pid.equal pid expect ->
        let acc = acc @ bytes in
        if List.length bytes < 8 || List.length acc >= length
        then acc
        else data ~expect:(Mcu.toggle expect) acc
      | Packet (Data _) when t.repeats < 100 ->
        (* The same packet again: the device did not get our ACK. It has it now. *)
        t.repeats <- t.repeats + 1;
        data ~expect acc
      | reply -> fail "no data" reply
    in
    let bytes = data ~expect:Data1 [] in
    (match persist t (fun () -> out t ~endpoint:0 Data1 []) with
     | Packet (Handshake Ack) -> ()
     | reply -> fail "the end of the request was not acknowledged" reply);
    bytes
  ;;

  (** A request that carries data to the device, or none. *)
  let write ?(data = []) t ~kind ~code ~value ~index =
    begin_ t (request ~kind ~code ~value ~index ~length:(List.length data));
    List.chunks_of data ~length:8
    |> List.iteri ~f:(fun i chunk ->
      let pid : Pid.t = if i % 2 = 0 then Data1 else Data0 in
      match persist t (fun () -> out t ~endpoint:0 pid chunk) with
      | Packet (Handshake Ack) -> ()
      | reply -> fail "data was not acknowledged" reply);
    match persist t (fun () -> in_ t ~endpoint:0) with
    | Packet (Data { pid = Data1; bytes = [] }) -> ()
    | reply -> fail "the request was not completed" reply
  ;;

  (** Asks the keyboard for its keys once. *)
  let rec keys t =
    match in_ t ~endpoint:1 with
    | Packet (Handshake Nak) -> None
    | Packet (Data { pid; bytes }) when Pid.equal pid t.keys_expect ->
      t.keys_expect <- Mcu.toggle t.keys_expect;
      Some bytes
    | Packet (Data _) when t.repeats < 100 ->
      t.repeats <- t.repeats + 1;
      keys t
    | Silence when t.retries < 100 ->
      t.retries <- t.retries + 1;
      keys t
    | reply -> fail "no keys" reply
  ;;
end
