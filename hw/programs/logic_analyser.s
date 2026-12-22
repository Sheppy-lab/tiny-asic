; A logic analyser: eight pins sampled at a steady rate, with a trigger, and what the
; pins did before the trigger as well as after it.
;
; Two threads. The host starts one at watch; it starts the next at sample. That one
; samples the eight uio pins on every tick of clock RATE into a ring of 256 samples,
; two to a cell, round and round, and keeps the place it has got to in the cell `place`.
; The first thread sleeps until clock TRIG ticks, which the host sets up to be the edge
; it wants on the pin it wants. Then it lets the sampler go on until it has stored at
; least as many samples as the host asked for, stops it, and tells the host that the
; ring is ready.
;
; The host reads `place` and the ring: the cell before `place` holds the two newest
; samples and the cell at `place` the two oldest. The one exception: if the sampler was
; stopped at the instruction `mark`, which the host sees in the thread's status, it had
; stored two samples and not yet moved `place` on, so the cell at `place` is the newest.
;
; Sampling the pins is `in`, so every sample is taken on the tick of RATE exactly,
; whenever the thread's turn comes.

.def PINS  uio0
.def RATE  c0
.def TRIG  c1

watch:  pull  x                   ; how many samples to take after the trigger
        start self+1, sample
        use   TRIG
        rebase
        nop              for 1    ; sleep until the trigger
        use   RATE
        nop              for x
        nop              for 2    ; two more: the sampler stores them in pairs
        jev   done                ; when those samples are taken
done:   stop  self+1
        push  x
        halt

sample: use   RATE
        li    osr, @place
round:  li    y, @ring
        li    x, 128
pair:   in    PINS, 8    for 1
        in    PINS, 8    for 1
        st    isr, y+             ; the earlier of the two is in the low half
mark:   st    y, osr
        djnz  x, pair
        jmp   round

place:  .data 0
ring:
