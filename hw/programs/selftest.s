; The chip tests itself, with nothing connected to it.
;
; This is the first program to run on a new chip. The host loads it, starts thread 0 at
; address 0 and reads one word back: 0 if all eight checks passed. If one failed, the
; word is its number, and two more words follow: what the check got and what it wanted.
; The program sets up the clocks it uses itself.
;
;   1 arithmetic   5 the CRC object
;   2 memory       6 a clock driving a pin, timed by a second clock: an exact count
;   3 the pins     7 a tick from an edge told from a tick from a timeout
;   4 shifting     8 a second thread, started by this one
;
; The eight bidirectional pins are driven and read back through their own pads, so
; they must be free. On the Tiny Tapeout demo board the display shows the result: the
; decimal point while the test runs, then P or F. If the point stays lit, the test is
; stuck, and the thread's status says where.

.def LOOP     uio0                ; the first of the eight pins
.def STEP     c0                  ; this thread's time: 32 cycles
.def WAVE     c1                  ; drives LOOP by itself
.def WATCH    c2                  ; a stopwatch that LOOP's edges stop and start again
.def CRC      crc0
.def WAVE_ON  0x10                ; for WAVE.out: on, pin uio0
.def WATCHING 0x39                ; for WATCH.ctrl: counts cycles, any edge of uio0 ticks

        li    x, 0x8000
        cfgw  out_set, x          ; the decimal point: the test is running

; ---- 1: arithmetic ------------------------------------------------------------------

        li    x, 0xA5C3
        li    osr, 0x0F35
        add   isr, x, osr
        sub   osr, x, osr
        xor   isr, isr, osr
        and   osr, osr, x
        or    isr, isr, osr
        shl   isr, isr, 3
        shr   osr, x, 5
        add   isr, isr, osr
        li    osr, 0x3CDE
        li    y, 1
        jal   x, check

; ---- 2: memory: sixteen cells written, then read back --------------------------------

        li    x, @cells
        li    y, 16
        li    osr, 0xC0DE
write:  st    osr, x+
        add   osr, osr, 0x3D5
        djnz  y, write
        sub   x, x, 16            ; back to the first cell
        li    y, 16
        li    isr, 0
read:   ld    osr, x+
        shl   isr, isr, 1         ; so that the order of the cells matters
        add   isr, isr, osr
        djnz  y, read
        li    osr, 0xFDFD
        li    y, 2
        jal   x, check

; ---- 3: the eight pins, driven and read back ------------------------------------------

        li    x, 31
        cfgw  STEP.limit, x
        li    x, 1
        cfgw  STEP.ctrl, x
        li    osr, 0x5AA5
        out   LOOP, 8    for 1    ; A5 on the pins
        in    LOOP, 8    for 1    ; a tick later, what the pins are
        out   LOOP, 8    for 1    ; then 5A
        in    LOOP, 8    for 1
        li    osr, 0x5AA5
        li    y, 3
        jal   x, check

; ---- 4 and 5: sixteen bits out of one pin and back in, the CRC object watching --------

        li    x, 0xFFFF
        cfgw  CRC.value, x
        li    x, 0xA001
        cfgw  CRC.poly, x
        li    x, 1
        cfgw  CRC.ctrl, x         ; it takes every bit that thread 0 reads
        li    osr, 0xC35A
        li    x, 16
        rebase                    ; all that took a while: time starts again here
shift:  out   LOOP, 1    for 1
        in    LOOP, 1    for 1
        djnz  x, shift
        li    osr, 0xC35A
        li    y, 4
        jal   x, check
        cfgr  isr, CRC.value
        li    osr, 0x417B         ; the CRC-16 of those sixteen bits
        li    y, 5
        jal   x, check

; ---- 6: a clock drives the pin; a second clock measures it ----------------------------

        li    x, 99
        cfgw  WAVE.limit, x       ; an edge every 100 cycles
        li    x, 1
        cfgw  WAVE.ctrl, x
        li    x, WAVE_ON
        cfgw  WAVE.out, x
        li    x, 399
        cfgw  WATCH.limit, x      ; with no edge for 400 cycles it ticks by itself
        li    x, WATCHING
        cfgw  WATCH.ctrl, x
        use   WATCH
        rebase
        nop              for 1    ; from here this thread's time is WATCH's ticks
        nop              for 1    ; an edge
        nop              for 1    ; the next edge
        cfgr  isr, WATCH.capture  ; what the stopwatch showed at it
        li    osr, 99
        li    y, 6
        jal   x, check

; ---- 7: an edge, then a timeout -------------------------------------------------------

        li    y, 7
        jnev  fail                ; the third tick was an edge too
        li    x, 0
        cfgw  WAVE.ctrl, x        ; the wave stops, so the stopwatch runs out
        nop              for 1
        jev   fail                ; and the thread can tell

; ---- 8: the next thread is started, writes a cell and stops ---------------------------

        start self+1, helper
        use   STEP
        rebase
        nop              for 4    ; time for it
        nop              for 1
        li    x, @cells
        ld    isr, x
        li    osr, 0x600D
        li    y, 8
        jal   x, check

        li    y, 0                ; all eight passed
        push  y
        li    isr, 0x7300         ; P: segments a, b, e, f, g
        jmp   show

fail:   push  y                   ; which check, what it got, what it wanted
        push  isr
        push  osr
        li    isr, 0x7100         ; F: segments a, e, f, g
show:   li    x, 0
        cfgw  WAVE.out, x
        li    x, 0xFF
        cfgw  drive_clear, x      ; the pins are let go
        li    x, 0x8000
        cfgw  out_clear, x
        cfgw  out_set, isr
        halt

check:  br    ne isr, osr, fail
        jr    x

helper: li    x, 0x600D
        li    y, @cells
        st    x, y
        halt

cells:  .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
