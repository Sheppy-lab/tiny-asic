(* One thread's registers and its deadline hardware.

   The deadline hardware runs every cycle, whether or not the thread executes an
   instruction: it counts ticks of the thread's clock, and on the exact cycle of the
   deadline it applies what the thread has staged and samples the input pins. Mirrors
   [Thread.deadline_step] in the reference model. *)
open! Core
open! Hardcaml
open! Signal
open State

module I = struct
  type 'a t =
    { clocking : 'a Clocking.t
    ; ticks : 'a [@bits Spec.Params.num_clocks] (** which clock objects tick in this cycle *)
    ; ticks_from_edge : 'a [@bits Spec.Params.num_clocks]
    ; pin_in : 'a [@bits pin_bits]
    ; execute : 'a (** the thread executes an instruction in this cycle ... *)
    ; executed : 'a Thread.t (** ... which leaves it in this state *)
    ; host_write : 'a (** the host writes the thread's control register *)
    ; host_run : 'a (** to restart the thread at [host_pc]; otherwise, to stop it *)
    ; host_pc : 'a [@bits pc_bits]
    }
  [@@deriving hardcaml]
end

module O = struct
  type 'a t =
    { state : 'a Thread.t (** the registers *)
    ; after_deadline : 'a Thread.t
    (** the state after this cycle's deadline step, which is what an instruction
        executing in this cycle sees *)
    ; commit : 'a (** the changes in [state.staged] are applied in this cycle *)
    ; deadline_now : 'a
    (** the deadline is this cycle and the thread has not finished its instant: an
        instruction that finishes it in this cycle is still on time *)
    }
  [@@deriving hardcaml]
end

let create
  scope
  ({ clocking; ticks; ticks_from_edge; pin_in; execute; executed; host_write; host_run; host_pc } :
    _ I.t)
  : _ O.t
  =
  let spec = Clocking.to_spec clocking in
  let q = Thread.Of_signal.wires () in
  (* The thread counts time in ticks of the clock object it is bound to. *)
  let%hw tick = q.enabled &: mux q.clock (bits_lsb ticks) in
  let tick_from_edge = mux q.clock (bits_lsb ticks_from_edge) in
  let elapsed_plus_1 = q.elapsed +:. 1 in
  let%hw deadline = q.armed &: tick &: (elapsed_plus_1 ==: q.target) in
  let%hw commit = deadline &: q.sealed in
  (* While no deadline is pending, [elapsed] is how late the thread is, so it must not
     wrap. *)
  let saturated = q.elapsed ==: ones word_bits in
  let after_deadline =
    { q with
      elapsed =
        mux2 deadline (zero word_bits)
        @@ mux2 (tick &: (q.armed |: ~:saturated)) elapsed_plus_1 q.elapsed
    ; snapshot = mux2 deadline pin_in q.snapshot
    ; ev = mux2 deadline tick_from_edge q.ev
    ; armed = mux2 deadline (q.sealed &: q.next_valid) q.armed
    ; sealed = q.sealed &: ~:deadline
    ; fresh = q.fresh |: (deadline &: ~:(q.sealed) &: q.relaxed)
    ; relaxed = q.relaxed &: ~:deadline
    ; target = mux2 (commit &: q.next_valid) q.next_dur q.target
    ; next_valid = q.next_valid &: ~:commit
    ; clock = mux2 (commit &: q.staged.clock_valid) q.staged.clock q.clock
    ; staged = Staged.Of_signal.mux2 commit (Staged.Of_signal.zero ()) q.staged
    }
  in
  let stepped = Thread.Of_signal.mux2 execute executed after_deadline in
  let started = { (Thread.reset ()) with enabled = vdd; pc = host_pc } in
  let stopped = { stepped with enabled = gnd } in
  let next =
    Thread.Of_signal.mux2 host_write (Thread.Of_signal.mux2 host_run started stopped) stepped
  in
  Thread.Of_signal.assign q (Thread.Of_signal.reg spec ~reset_to:Thread.reset_value next);
  { state = q; after_deadline; commit; deadline_now = deadline &: ~:(q.sealed) }
;;

let hierarchical ?instance scope =
  let module H = Hierarchy.In_scope (I) (O) in
  H.hierarchical ?instance ~scope ~name:"thread_unit" create
;;
