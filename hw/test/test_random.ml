(* Random programs, random pin activity and a random host, on the hardware and the
   reference model side by side. Most of what happens here is nonsense as a protocol, and
   that is the point: threads reconfigure clocks under each other, miss deadlines, fight
   over pins, get restarted halfway through an instruction. Every register must still
   agree after every cycle. *)
open! Core
open Spec

let program_words = 48

module Coverage = struct
  type t = int String.Table.t

  let create () : t = String.Table.create ()
  let count (t : t) event = Hashtbl.incr t event

  let print (t : t) =
    Hashtbl.to_alist t
    |> List.sort ~compare:[%compare: string * int]
    |> List.iter ~f:(fun (event, n) -> printf "%-45s %7d\n" event n)
  ;;
end

let op_name (op : Isa.Op.t) =
  match op with
  | Nop -> "nop"
  | Li _ -> "li"
  | Alu { fn; _ } -> Isa.Alu.to_string fn
  | Set { level; _ } -> "set " ^ Sexp.to_string [%sexp (level : Isa.Level.t)]
  | Out _ -> "out"
  | In _ -> "in"
  | Jmp _ -> "jmp"
  | Br _ -> "br"
  | Djnz _ -> "djnz"
  | Jpin _ -> "jpin"
  | Jev _ -> "jev"
  | Jfifo { fifo = From_host; _ } -> "jpull"
  | Jfifo { fifo = To_host; _ } -> "jpush"
  | Jal _ -> "jal"
  | Jr _ -> "jr"
  | Load _ -> "ld"
  | Store _ -> "st"
  | Use _ -> "use"
  | Cfg_write _ -> "cfgw"
  | Cfg_read _ -> "cfgr"
  | Push _ -> "push"
  | Pull _ -> "pull"
  | Rebase -> "rebase"
  | Halt -> "halt"
  | Illegal -> "illegal"
;;

(* {1 Random things} *)

let pick rng choices =
  let total = List.sum (module Int) choices ~f:fst in
  let rec go n = function
    | [] -> assert false
    | (weight, choice) :: rest -> if n < weight then choice else go (n - weight) rest
  in
  go (Random.State.int rng total) choices
;;

let int rng ~lo ~hi = lo + Random.State.int rng (hi - lo + 1)
let chance rng percent = Random.State.int rng 100 < percent
let of_list rng list = List.nth_exn list (Random.State.int rng (List.length list))
let reg rng = of_list rng Isa.Reg.all
let word rng = Random.State.int rng (Params.word_mask + 1)

(** What one run concentrates on. Using few pins and few clocks makes threads collide. *)
module Profile = struct
  type t =
    { pins : int list (** the pins that programs and clocks mostly use *)
    ; clocks : int list (** the clocks that programs mostly use *)
    ; pin_activity : int (** 1: input pins change often; 3: rarely *)
    ; host_activity : int (** percentage of cycles in which the host does something *)
    }

  let subset rng ~of_ ~size =
    List.permute (List.init of_ ~f:Fn.id) ~random_state:rng |> Fn.flip List.take size
  ;;

  let create rng =
    { pins =
        subset rng ~of_:Params.num_pins ~size:(of_list rng [ 1; 2; 4; Params.num_pins ])
    ; clocks =
        subset rng ~of_:Params.num_clocks ~size:(of_list rng [ 1; 2; 3; Params.num_clocks ])
    ; pin_activity = int rng ~lo:1 ~hi:3
    ; host_activity = of_list rng [ 2; 10; 30 ]
    }
  ;;
end

let pin rng (profile : Profile.t) =
  if chance rng 90 then of_list rng profile.pins else int rng ~lo:0 ~hi:(Params.num_pins - 1)
;;

let clock rng (profile : Profile.t) =
  if chance rng 90
  then of_list rng profile.clocks
  else int rng ~lo:0 ~hi:(Params.num_clocks - 1)
;;

(** Mostly small numbers, so that loops and waits finish. *)
let value rng = if chance rng 70 then int rng ~lo:0 ~hi:9 else word rng

let cfg_addr rng = if chance rng 85 then int rng ~lo:0 ~hi:0x37 else int rng ~lo:0 ~hi:255

let crc_write rng : Host.Op.t =
  let crc = int rng ~lo:0 ~hi:(Params.num_crcs - 1) in
  let register = of_list rng Cfg.Crc_reg.all in
  Write
    { addr = Cfg.Crc_reg.addr ~crc register
    ; data =
        (match register with
         | Ctrl ->
           Cfg.Crc_ctrl.to_int
             { follow_in = chance rng 70
             ; follow_out = chance rng 70
             ; thread = int rng ~lo:0 ~hi:(Params.num_threads - 1)
             }
         | Value | Poly | Feed -> word rng)
    }
;;

let thread_base_write rng ~thread : Host.Op.t =
  Write { addr = Host.thread_base ~thread; data = (if chance rng 50 then 0 else word rng) }
;;

let clock_out_write rng profile ~clock : Host.Op.t =
  Write
    { addr = Cfg.Clock_out.addr ~clock
    ; data =
        (if chance rng 90
         then Cfg.Clock_out.to_int { enable = chance rng 60; pin = pin rng profile }
         else word rng)
    }
;;

let clock_ctrl rng profile : Cfg.Clock_ctrl.t =
  { enable = chance rng 95
  ; source = (if chance rng 75 then System else Edges)
  ; on_edge = of_list rng Cfg.Clock_ctrl.On_edge.all
  ; polarity = of_list rng Cfg.Clock_ctrl.Polarity.all
  ; pin = pin rng profile
  ; gate = (if chance rng 15 then Some (pin rng profile, Random.State.bool rng) else None)
  }
;;

let random_word rng = Random.State.bits rng lxor (Random.State.bits rng lsl 16) land 0xFFFF_FFFF

(** A word with a real opcode, but with a code that means nothing in [field], whose
    first [defined] codes are the ones that mean something. *)
let undefined_code rng ~opcode ~field ~defined =
  let code = int rng ~lo:defined ~hi:(Isa.field_mask field) in
  let in_place field = Isa.put field (-1) in
  (random_word rng land lnot (in_place Isa.Layout.opcode lor in_place field))
  lor Isa.put Isa.Layout.opcode opcode
  lor Isa.put field code
;;

let instruction rng profile : int =
  let pin rng = pin rng profile in
  let target () = int rng ~lo:0 ~hi:(program_words - 1) in
  let count () = int rng ~lo:1 ~hi:16 in
  let order () = of_list rng Isa.Bit_order.all in
  let word = ref None in
  let just word' =
    word := Some word';
    None
  in
  let op : Isa.Op.t option =
    pick
      rng
      [ 24, (fun () -> Some Isa.Op.Nop)
      ; 30, (fun () -> Some (Li (reg rng, value rng)))
      ; ( 30
        , fun () ->
            Some
              (Alu
                 { fn = of_list rng Isa.Alu.all
                 ; rd = reg rng
                 ; rs = reg rng
                 ; operand =
                     (if Random.State.bool rng
                      then Reg (reg rng)
                      else Imm (int rng ~lo:0 ~hi:Isa.Operand.max_imm))
                 }) )
      ; 50, (fun () -> Some (Set { pin = pin rng; level = of_list rng Isa.Level.all }))
      ; 24, (fun () -> Some (Out { pin = pin rng; count = count (); order = order () }))
      ; 24, (fun () -> Some (In { pin = pin rng; count = count (); order = order () }))
      ; 12, (fun () -> Some (Jmp (target ())))
      ; ( 18
        , fun () ->
            Some
              (Br
                 { cond = of_list rng Isa.Cond.all
                 ; ra = reg rng
                 ; rb = reg rng
                 ; target = target ()
                 }) )
      ; 18, (fun () -> Some (Djnz { reg = reg rng; target = target () }))
      ; ( 15
        , fun () ->
            Some (Jpin { pin = pin rng; level = Random.State.bool rng; target = target () }) )
      ; 12, (fun () -> Some (Jev { level = Random.State.bool rng; target = target () }))
      ; ( 12
        , fun () ->
            Some
              (Jfifo
                 { fifo = of_list rng Isa.Fifo.all
                 ; level = Random.State.bool rng
                 ; target = target ()
                 }) )
      ; 8, (fun () -> Some (Jal { rd = reg rng; target = target () }))
      ; 5, (fun () -> Some (Jr (reg rng)))
      ; ( 12
        , fun () ->
            Some (Load { rd = reg rng; addr = reg rng; increment = Random.State.bool rng }) )
      ; ( 5
        , fun () ->
            Some (Store { rs = reg rng; addr = reg rng; increment = Random.State.bool rng }) )
      ; ( 18
        , fun () ->
            Some (Use { clock = clock rng profile; restart = Random.State.bool rng }) )
      ; 10, (fun () -> Some (Cfg_write { addr = cfg_addr rng; src = reg rng }))
      ; 12, (fun () -> Some (Cfg_read { dst = reg rng; addr = cfg_addr rng }))
      ; 12, (fun () -> Some (Push (reg rng)))
      ; 5, (fun () -> Some (Pull (reg rng)))
      ; 12, (fun () -> Some Rebase)
      ; 1, (fun () -> Some Halt)
      ; 1, (fun () -> Some Illegal)
      ; (* Words that no instruction encodes to. *)
        1, (fun () -> just (random_word rng))
      ; ( 1
        , fun () ->
            just
              (undefined_code
                 rng
                 ~opcode:Isa.Opcode.alu
                 ~field:Isa.Layout.alu_fn
                 ~defined:(List.length Isa.Alu.all)) )
      ; ( 1
        , fun () ->
            just
              (undefined_code
                 rng
                 ~opcode:Isa.Opcode.br
                 ~field:Isa.Layout.br_cond
                 ~defined:(List.length Isa.Cond.all)) )
      ]
      ()
  in
  match op with
  | None -> Option.value_exn !word
  | Some op ->
    let dur : Isa.Dur.t =
      match op with
      | Halt | Illegal -> No_wait
      | _ ->
        pick
          rng
          [ 55, (fun () -> Isa.Dur.No_wait)
          ; 36, (fun () -> Ticks (int rng ~lo:1 ~hi:4))
          ; 6, (fun () -> Ticks_reg (reg rng))
          ; ( 3
            , fun () ->
                Ticks
                  (int
                     rng
                     ~lo:5
                     ~hi:
                       (match op with
                        | Nop -> 300
                        | _ -> 60)) )
          ]
          ()
    in
    Isa.encode_exn { op; dur }
;;

(** A thread that has stopped or has made no progress for a while, if there is one. *)
let stuck_thread rng (model : Model.t) ~(last_progress : int array) =
  List.init Params.num_threads ~f:Fn.id
  |> List.filter ~f:(fun thread ->
    let th = Model.thread model thread in
    (not th.enabled) || th.halted || Model.cycle model - last_progress.(thread) > 400)
  |> function
  | [] -> None
  | stuck -> Some (of_list rng stuck)
;;

let host_op rng profile ~stuck : Host.Op.t =
  let thread () = int rng ~lo:0 ~hi:(Params.num_threads - 1) in
  let start thread ~flush : Host.Op.t =
    Write
      { addr = Host.thread_ctrl ~thread
      ; data =
          Host.Thread_ctrl.to_int
            { run = true; flush; keep = false; pc = int rng ~lo:0 ~hi:(program_words - 1) }
      }
  in
  let data () = Random.State.bits rng lxor (Random.State.bits rng lsl 16) land 0xFFFF_FFFF in
  let program () = Host.program ~addr:(int rng ~lo:0 ~hi:(program_words - 1)) in
  pick
    rng
    [ ( 20
      , fun () : Host.Op.t ->
          let clock = clock rng profile in
          let register = of_list rng Cfg.Clock_reg.all in
          Write
            { addr = Cfg.Clock_reg.addr ~clock register
            ; data =
                (match register with
                 | Ctrl ->
                   if chance rng 90
                   then Cfg.Clock_ctrl.to_int (clock_ctrl rng profile)
                   else word rng
                 | Limit | Phase | Capture -> value rng)
            } )
    ; 3, (fun () -> Write { addr = Cfg.open_drain; data = data () })
    ; 8, (fun () -> crc_write rng)
    ; 2, (fun () -> thread_base_write rng ~thread:(thread ()))
    ; 3, (fun () -> clock_out_write rng profile ~clock:(clock rng profile))
    ; ( 3
      , fun () ->
          Write
            { addr = of_list rng [ Cfg.out_set; Cfg.out_clear; Cfg.drive_set; Cfg.drive_clear ]
            ; data = data () land data ()
            } )
    ; 10, (fun () -> Read { addr = cfg_addr rng })
    ; 20, (fun () -> Write { addr = Host.fifo ~thread:(thread ()); data = value rng })
    ; 12, (fun () -> Read { addr = Host.fifo ~thread:(thread ()) })
    ; ( 25
      , fun () ->
          match stuck with
          | Some thread -> start thread ~flush:(chance rng 30)
          | None -> Read { addr = Host.fifo_status } )
    ; 4, (fun () -> Read { addr = Host.fifo_status })
    ; ( 4
      , fun () ->
          Read
            { addr =
                of_list
                  rng
                  [ Host.fifo_lost; Host.fifo_levels_to_host; Host.fifo_levels_from_host ]
            } )
    ; ( 6
      , fun () ->
          Write
            { addr = Host.thread_ctrl ~thread:(thread ())
            ; data =
                Host.Thread_ctrl.to_int
                  { run = chance rng 70
                  ; flush = chance rng 30
                  ; keep = chance rng 25
                  ; pc = int rng ~lo:0 ~hi:(program_words - 1)
                  }
            } )
    ; 5, (fun () -> Read { addr = Host.thread_ctrl ~thread:(thread ()) })
    ; ( 5
      , fun () ->
          Write
            { addr = Host.slot ~index:(int rng ~lo:0 ~hi:(Params.num_slots - 1))
            ; data = (if chance rng 90 then thread () else data ())
            } )
    ; 2, (fun () -> Read { addr = Host.slot ~index:(int rng ~lo:0 ~hi:(Params.num_slots - 1)) })
    ; 4, (fun () -> Write { addr = program (); data = instruction rng profile })
    ; 3, (fun () -> Read { addr = program () })
    ; ( 4
      , fun () ->
          let addr = Random.State.int rng (1 lsl Host.addr_bits) in
          if Random.State.bool rng then Read { addr } else Write { addr; data = data () } )
    ]
    ()
;;

(* {1 One run} *)

let run ~seed ~cycles (coverage : Coverage.t) =
  let rng = Random.State.make [| seed |] in
  let profile = Profile.create rng in
  let t = Lockstep.create () in
  let model = t.model in
  let count = Coverage.count coverage in
  model.note <- count;
  (* Set-up, through the host like everything else. *)
  for addr = 0 to program_words - 2 do
    Lockstep.write t ~addr:(Host.program ~addr) (instruction rng profile)
  done;
  (* The program ends by jumping back into itself, so that threads stay inside it. *)
  Lockstep.write
    t
    ~addr:(Host.program ~addr:(program_words - 1))
    (Isa.encode_exn { op = Jmp (int rng ~lo:0 ~hi:(program_words - 2)); dur = No_wait });
  for clock = 0 to Params.num_clocks - 1 do
    Lockstep.configure_clock
      t
      ~clock
      ~period:(int rng ~lo:1 ~hi:8)
      ~phase:(int rng ~lo:0 ~hi:3)
      (clock_ctrl rng profile)
  done;
  let host_write (op : Host.Op.t) =
    match op with
    | Write { addr; data } -> Lockstep.write t ~addr data
    | Read _ -> ()
  in
  for _ = 1 to 4 * Params.num_crcs do
    host_write (crc_write rng)
  done;
  for clock = 0 to Params.num_clocks - 1 do
    if chance rng 30 then host_write (clock_out_write rng profile ~clock)
  done;
  for thread = 0 to Params.num_threads - 1 do
    if chance rng 30 then host_write (thread_base_write rng ~thread)
  done;
  for thread = 0 to Params.num_threads - 1 do
    if chance rng 75
    then Lockstep.start_thread t ~thread ~pc:(int rng ~lo:0 ~hi:(program_words - 1))
  done;
  let pins = ref 0 in
  let last_progress = Array.create ~len:Params.num_threads 0 in
  for _ = 1 to cycles do
    let flips =
      List.init profile.pin_activity ~f:(fun _ -> word rng) |> List.reduce_exn ~f:( land )
    in
    pins := !pins lxor flips;
    let host =
      if chance rng profile.host_activity
      then Some (host_op rng profile ~stuck:(stuck_thread rng model ~last_progress))
      else None
    in
    let pcs = Array.map model.threads ~f:(fun th -> th.pc) in
    if model.ex_valid
    then (
      let th = model.threads.(model.ex_thread) in
      if th.enabled && (not th.halted) && not th.sealed
      then
        count
          ("executed: "
           ^
           match (Isa.decode model.ex_instr).op with
           | Illegal when Isa.get Isa.Layout.opcode model.ex_instr <> Isa.Opcode.illegal ->
             "a word that is no instruction"
           | op -> op_name op));
    ignore (Lockstep.step t ~pins:!pins ~host : int);
    Array.iteri model.threads ~f:(fun thread th ->
      if th.pc <> pcs.(thread) then last_progress.(thread) <- Model.cycle model)
  done
;;

let%expect_test "random programs: the hardware agrees with the model on every cycle" =
  let coverage = Coverage.create () in
  let runs = 60
  and cycles = 4_000 in
  for seed = 1 to runs do
    run ~seed ~cycles coverage
  done;
  printf "%d runs of %d cycles\n" runs cycles;
  Coverage.print coverage;
  [%expect {|
    60 runs of 4000 cycles
    clock: changes the level of its pin            108327
    clock: counted a pin edge                       67425
    clock: held by its gate                        131170
    clock: re-aligned by a pin edge                 58201
    clock: re-aligned in the cycle of a tick, which is dropped   21787
    clock: restarted by a thread                      769
    clock: tick                                    355947
    clock: tick forced by a pin edge                62317
    crc: a bit from a thread lost to the host's write       1
    crc: took a bit from a thread                     815
    deadline: on time, the next duration starts      5261
    deadline: on time, the thread can look at the pins    1375
    deadline: passed before the thread was ready    11779
    deadline: passed before the thread was ready, which rebase allows      28
    duration: a whole duration behind                3982
    duration: deadline passed, nothing lost          4239
    duration: early, the thread waits for its deadline    6599
    duration: just in time, in the deadline's own cycle     105
    duration: late with changes staged               1624
    duration: late with changes staged, and a whole duration behind    3134
    duration: starts time afresh                     2216
    execute: in the very cycle of the thread's deadline    1064
    execute: looks at pins on a fresh timebase        719
    execute: rebase with a deadline pending           273
    execute: waits for the deadline before looking at pins    1903
    executed: a word that is no instruction           159
    executed: add                                     411
    executed: and                                     552
    executed: br                                     4741
    executed: cfgr                                   2018
    executed: cfgw                                   1902
    executed: djnz                                   2374
    executed: halt                                     51
    executed: illegal                                  70
    executed: in                                     3287
    executed: jal                                    3207
    executed: jev                                    1757
    executed: jmp                                    3717
    executed: jpin                                   1676
    executed: jpull                                  1628
    executed: jpush                                  1788
    executed: jr                                      355
    executed: ld                                     1472
    executed: li                                     3735
    executed: nop                                    7139
    executed: or                                      203
    executed: out                                    3201
    executed: pull                                  11311
    executed: push                                   3190
    executed: rebase                                  924
    executed: set High                               1737
    executed: set Low                                1515
    executed: set Release                            1481
    executed: set Toggle                             1245
    executed: shl                                     505
    executed: shr                                     261
    executed: st                                      585
    executed: sub                                     779
    executed: use                                    1452
    executed: xor                                     481
    fetch: dropped, the host restarts or stops the thread     236
    fetch: skipped, a thread is reading or writing the memory    1941
    fetch: skipped, the host is using the program memory    1699
    fetch: skipped, the thread is executing         11962
    host: write to a full FIFO ignored               1428
    load: dropped, the host restarts or stops the thread       1
    pins: two threads apply changes in the same cycle     366
    pins: two threads change one pin in the same cycle     216
    stall: nothing from the host to pull            11007
    stall: the FIFO to the host is full              2497
    stall: the host is using the configuration space     158
    stall: the host is using the program memory        15
    |}]
;;
