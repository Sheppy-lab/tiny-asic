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
let pin rng = int rng ~lo:0 ~hi:(Params.num_pins - 1)
let word rng = Random.State.int rng (Params.word_mask + 1)

(** Mostly small numbers, so that loops and waits finish. *)
let value rng = if chance rng 70 then int rng ~lo:0 ~hi:9 else word rng

let cfg_addr rng = if chance rng 85 then int rng ~lo:0 ~hi:0x23 else int rng ~lo:0 ~hi:255

let clock_ctrl rng : Cfg.Clock_ctrl.t =
  { enable = chance rng 90
  ; source = (if chance rng 70 then System else Edges)
  ; on_edge = of_list rng Cfg.Clock_ctrl.On_edge.all
  ; polarity = of_list rng Cfg.Clock_ctrl.Polarity.all
  ; pin = pin rng
  ; gate = (if chance rng 20 then Some (pin rng, Random.State.bool rng) else None)
  }
;;

let instruction rng : int =
  let target () = int rng ~lo:0 ~hi:(program_words - 1) in
  let count () = int rng ~lo:1 ~hi:16 in
  let order () = of_list rng Isa.Bit_order.all in
  let op : Isa.Op.t option =
    pick
      rng
      [ 8, (fun () -> Some Isa.Op.Nop)
      ; 10, (fun () -> Some (Li (reg rng, value rng)))
      ; ( 10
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
      ; 12, (fun () -> Some (Set { pin = pin rng; level = of_list rng Isa.Level.all }))
      ; 8, (fun () -> Some (Out { pin = pin rng; count = count (); order = order () }))
      ; 8, (fun () -> Some (In { pin = pin rng; count = count (); order = order () }))
      ; 4, (fun () -> Some (Jmp (target ())))
      ; ( 6
        , fun () ->
            Some
              (Br
                 { cond = of_list rng Isa.Cond.all
                 ; ra = reg rng
                 ; rb = reg rng
                 ; target = target ()
                 }) )
      ; 6, (fun () -> Some (Djnz { reg = reg rng; target = target () }))
      ; ( 5
        , fun () ->
            Some (Jpin { pin = pin rng; level = Random.State.bool rng; target = target () }) )
      ; 4, (fun () -> Some (Jev { level = Random.State.bool rng; target = target () }))
      ; ( 6
        , fun () ->
            Some
              (Use
                 { clock = int rng ~lo:0 ~hi:(Params.num_clocks - 1)
                 ; restart = Random.State.bool rng
                 }) )
      ; 5, (fun () -> Some (Cfg_write { addr = cfg_addr rng; src = reg rng }))
      ; 4, (fun () -> Some (Cfg_read { dst = reg rng; addr = cfg_addr rng }))
      ; 4, (fun () -> Some (Push (reg rng)))
      ; 4, (fun () -> Some (Pull (reg rng)))
      ; 4, (fun () -> Some Rebase)
      ; 1, (fun () -> Some Halt)
      ; 1, (fun () -> Some Illegal)
      ; 2, (fun () -> None)
      ]
      ()
  in
  match op with
  | None -> Random.State.bits rng lxor (Random.State.bits rng lsl 16) land 0xFFFF_FFFF
  | Some op ->
    let dur : Isa.Dur.t =
      match op with
      | Halt | Illegal -> No_wait
      | _ ->
        pick
          rng
          [ 55, (fun () -> Isa.Dur.No_wait)
          ; 32, (fun () -> Ticks (int rng ~lo:1 ~hi:4))
          ; 8, (fun () -> Ticks_reg (reg rng))
          ; ( 5
            , fun () ->
                Ticks
                  (int
                     rng
                     ~lo:5
                     ~hi:
                       (match op with
                        | Nop -> 400
                        | _ -> Isa.Dur.max_short_ticks)) )
          ]
          ()
    in
    Isa.encode_exn { op; dur }
;;

let host_op rng : Host.Op.t =
  let thread () = int rng ~lo:0 ~hi:(Params.num_threads - 1) in
  let data () = Random.State.bits rng lxor (Random.State.bits rng lsl 16) land 0xFFFF_FFFF in
  let program () = Host.program ~addr:(int rng ~lo:0 ~hi:(program_words - 1)) in
  pick
    rng
    [ ( 20
      , fun () : Host.Op.t ->
          let clock = int rng ~lo:0 ~hi:(Params.num_clocks - 1) in
          let register = of_list rng Cfg.Clock_reg.all in
          Write
            { addr = Cfg.Clock_reg.addr ~clock register
            ; data =
                (match register with
                 | Ctrl ->
                   if chance rng 90 then Cfg.Clock_ctrl.to_int (clock_ctrl rng) else word rng
                 | Limit | Phase | Capture -> value rng)
            } )
    ; 3, (fun () -> Write { addr = Cfg.open_drain; data = data () })
    ; 10, (fun () -> Read { addr = cfg_addr rng })
    ; 15, (fun () -> Write { addr = Host.fifo ~thread:(thread ()); data = value rng })
    ; 15, (fun () -> Read { addr = Host.fifo ~thread:(thread ()) })
    ; 4, (fun () -> Read { addr = Host.fifo_status })
    ; ( 10
      , fun () ->
          Write
            { addr = Host.thread_ctrl ~thread:(thread ())
            ; data =
                Host.Thread_ctrl.to_int
                  { run = chance rng 85
                  ; flush = chance rng 30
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
    ; 4, (fun () -> Write { addr = program (); data = instruction rng })
    ; 3, (fun () -> Read { addr = program () })
    ; ( 4
      , fun () ->
          let addr = Random.State.int rng (1 lsl Host.addr_bits) in
          if Random.State.bool rng then Read { addr } else Write { addr; data = data () } )
    ]
    ()
;;

(* {1 One run} *)

let observe (coverage : Coverage.t) ~(before : Model.Thread.t array) (model : Model.t) =
  Array.iteri before ~f:(fun index before ->
    let after = Model.thread model index in
    let rose f = f after && not (f before) in
    let fell f = f before && not (f after) in
    let count = Coverage.count coverage in
    if rose (fun th -> th.sealed) then count "thread: finished its instant early";
    if fell (fun th -> th.sealed) && after.enabled then count "thread: deadline, on time";
    if rose (fun th -> th.overrun) then count "thread: first overrun";
    if rose (fun th -> th.fault) then count "thread: illegal instruction";
    if rose (fun th -> th.halted) then count "thread: halted";
    if before.clock <> after.clock then count "thread: changed clock")
;;

let run ~seed ~cycles (coverage : Coverage.t) =
  let rng = Random.State.make [| seed |] in
  let t = Lockstep.create () in
  let count = Coverage.count coverage in
  (* Set-up, through the host like everything else. *)
  for addr = 0 to program_words - 1 do
    Lockstep.write t ~addr:(Host.program ~addr) (instruction rng)
  done;
  for clock = 0 to Params.num_clocks - 1 do
    Lockstep.configure_clock
      t
      ~clock
      ~period:(int rng ~lo:1 ~hi:8)
      ~phase:(int rng ~lo:0 ~hi:3)
      (clock_ctrl rng)
  done;
  for thread = 0 to Params.num_threads - 1 do
    if chance rng 75
    then Lockstep.start_thread t ~thread ~pc:(int rng ~lo:0 ~hi:(program_words - 1))
  done;
  (* How busy the pins and the host are differs from run to run. *)
  let pin_activity = int rng ~lo:1 ~hi:3 in
  let host_activity = of_list rng [ 2; 10; 30 ] in
  let pins = ref 0 in
  for _ = 1 to cycles do
    let flips =
      List.init pin_activity ~f:(fun _ -> word rng) |> List.reduce_exn ~f:( land )
    in
    pins := !pins lxor flips;
    let host = if chance rng host_activity then Some (host_op rng) else None in
    let model = t.model in
    let before = Array.copy model.threads in
    let pin_out = Model.pin_out model
    and pin_oe = Model.pin_oe model in
    if model.ex_valid
    then (
      let th = model.threads.(model.ex_thread) in
      if th.enabled && (not th.halted) && not th.sealed
      then count ("executed: " ^ op_name (Isa.decode model.ex_instr).op));
    ignore (Lockstep.step t ~pins:!pins ~host : int);
    observe coverage ~before model;
    if Model.pin_out model <> pin_out then count "pins: an output changed";
    if Model.pin_oe model <> pin_oe then count "pins: a direction changed"
  done
;;

let%expect_test "random programs: the hardware agrees with the model on every cycle" =
  let coverage = Coverage.create () in
  let runs = 40
  and cycles = 3_000 in
  for seed = 1 to runs do
    run ~seed ~cycles coverage
  done;
  printf "%d runs of %d cycles\n" runs cycles;
  Coverage.print coverage;
  [%expect {|
    40 runs of 3000 cycles
    executed: add                                     164
    executed: and                                     309
    executed: br                                      773
    executed: cfgr                                    435
    executed: cfgw                                    647
    executed: djnz                                    826
    executed: halt                                     99
    executed: illegal                                 129
    executed: in                                      949
    executed: jev                                    1222
    executed: jmp                                     694
    executed: jpin                                    417
    executed: li                                      992
    executed: nop                                    7264
    executed: or                                       90
    executed: out                                     696
    executed: pull                                   4761
    executed: push                                   1527
    executed: rebase                                  287
    executed: set High                                212
    executed: set Low                                 135
    executed: set Release                             378
    executed: set Toggle                              369
    executed: shl                                     104
    executed: shr                                     111
    executed: sub                                     140
    executed: use                                     432
    executed: xor                                     100
    pins: a direction changed                         241
    pins: an output changed                           256
    thread: changed clock                             377
    thread: deadline, on time                        1374
    thread: finished its instant early               1531
    thread: first overrun                             321
    thread: halted                                    227
    thread: illegal instruction                       128
    |}]
;;
