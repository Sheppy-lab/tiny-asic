; A tune on a loudspeaker: the first line of the Ode to Joy.
;
; Clock NOTE drives the loudspeaker's pin by itself: the pin changes level on every
; tick, so the clock's limit sets the pitch. The thread does nothing but change that
; limit at the right moments, which it counts in ticks of clock BEAT: 1.25 ms, which is
; 62500 cycles of a 50 MHz clock. A program that changes a clock is how this chip
; changes speed.
;
; The tune is in memory cells, two for each note: the limit for its pitch (half its
; period in cycles, less one) and how many ticks it sounds. Every note ends with 20
; ticks of silence, so a length of 380 makes half a second. A length of 0 ends the tune,
; and the thread starts it again.
;
; The host sets both clocks to count cycles, and BEAT's limit. The loudspeaker: a piezo
; on uio7, or Tiny Tapeout's audio Pmod, which listens there.

.def NOTE  c0
.def BEAT  c1
.def ON    0x17                   ; for NOTE.out: on, pin uio7

.def C5  47777                  ; 523.3 Hz
.def D5  42565                  ; 587.3 Hz
.def E5  37921                  ; 659.3 Hz
.def F5  35792                  ; 698.5 Hz
.def G5  31887                  ; 784.0 Hz

play:   use   BEAT
again:  li    x, @tune
next:   ld    y, x+               ; its pitch
        ld    isr, x+             ; its length
        brz   isr, again
        cfgw  NOTE.limit, y
        li    y, ON
        cfgw  NOTE.out, y
        nop              for isr
        jev   quiet               ; when the note is over
quiet:  li    y, 0
        cfgw  NOTE.out, y
        nop              for 20
        jev   next                ; when the silence is over
        jmp   next

tune:
        .data E5, 380, E5, 380, F5, 380, G5, 380
        .data G5, 380, F5, 380, E5, 380, D5, 380
        .data C5, 380, C5, 380, D5, 380, E5, 380
        .data E5, 580, D5, 180, D5, 780
        .data 0, 0
