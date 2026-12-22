; UART receiver that finds the sender's speed by itself, and follows it: 8 data bits, no
; parity, 1 stop bit.
;
; Clock MEASURE counts cycles, and every edge of RX makes it tick, start again, and
; remember the count it had. So at the end of a low pulse on RX that count is the length
; of the pulse. The program takes the first low pulse it sees for a start bit, which is
; right if the first byte's lowest bit is a 1, as in "A" and "a" (so "AT"), or a
; carriage return.
;
; Clock BIT is set by every edge of RX to the value of its phase register. The program
; writes the bit time to BIT's limit register and half of it to the phase: BIT then
; ticks in the middle of every bit, and every edge the sender makes puts it right
; again, so the two clocks may differ by a few per cent.
;
; A byte with a bad stop bit sends the program back to measuring, which it does when the
; line has been quiet for 65536 cycles (1.3 ms at 50 MHz). So a sender that changes its
; speed first holds the line low for longer than a byte took at the old speed (a
; "break"), pauses, and begins again. The host can read the speed found from BIT's limit
; register: a bit is that many cycles, and one more.
;
; A start bit must be shorter than 65536 cycles (763 baud at 50 MHz). How fast the
; sender may be depends on the thread's share of the schedule: 250000 baud with one
; slot in eight, a million with every second slot.
;
; The host sets up MEASURE with a limit of 65535, to tick on both edges of RX; and BIT to
; be set on both edges of RX, with a phase of 0.

.def RX      ui3
.def MEASURE c1
.def BIT     c2

auto:   use   MEASURE
        rebase
quiet:  nop              for 1    ; until an edge, or 65536 cycles with none
        jev   quiet               ; an edge: the line is busy, so this is no place to begin
pulse:  nop              for 1
        jnev  pulse               ; no edge yet
        jnpin RX, pulse           ; a falling edge: the pulse has only begun
        cfgr  osr, MEASURE.capture ; its length, less 1
        shr   y, osr, 1
        cfgw  BIT.limit, y        ; BIT, which that edge set to 0, now ticks half a bit
        rebase                    ; after it: the middle of the first data bit. Time goes
        use   BIT                 ; on from there.
        li    x, 7       for 1
        in    RX, 1      for 1
        cfgw  BIT.limit, osr      ; from here on BIT ticks once in a bit,
        cfgw  BIT.phase, y        ; half a bit after every edge
        jmp   bit

idle:   jpin  RX, idle   for 1    ; look in the middle of every bit time for a start bit
        li    x, 8
bit:    in    RX, 1      for 1
        djnz  x, bit
        jnpin RX, auto            ; the stop bit must be high
        shr   isr, 8              ; the 8 bits arrived at the top of isr
        push  isr
        jmp   idle
