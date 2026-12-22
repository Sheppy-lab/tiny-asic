; An infrared remote control and its receiver, in the code most remotes use (NEC's).
;
; A remote sends bursts of light that flickers at 38 kHz. A frame is a burst of 9 ms,
; nothing for 4.5 ms, then 32 bits and a last short burst. Every bit is a burst of one
; unit (562.5 us) and then nothing for one unit, a 0, or for three, a 1. The 32 bits are
; an address, the address with every bit turned over, a command, and the command with
; every bit turned over, each the lowest bit first.
;
; Sending: a thread started at send. The host sends it command * 256 + address for
; each frame, and gets a word back when the frame is out. Clock CARRIER makes the 38 kHz
; on the LED's pin by itself; the thread switches it on and off, counting in units on
; clock UNIT.
;
; Receiving: a thread started at receive, with the output of an infrared receiver module
; on RX: low while there is light. It does not look at the pin at all. Clock EDGE ticks
; when a burst ends, and by itself 1.64 units after its last tick. From the end of one
; burst to the end of the next is 2 units for a 0, 4 for a 1 and 9 at the start of a
; frame, so the thread only has to count how often the clock ticks by itself before the
; next burst ends: once, twice, five times. It gives the host the 32 bits in two words,
; address first.

.def LED     uo4
.def RX      ui3
.def CARRIER c0                   ; ticks every 13.16 us: half a period of 38 kHz
.def UNIT    c1
.def EDGE    c2
.def ON      0x1C                 ; for CARRIER.out: on, pin uo4

; ---- Sending ---------------------------------------------------------------------------

send:   pull  isr
        use   UNIT, restart
        rebase
        li    y, ON
        cfgw  CARRIER.out, y
        nop              for 16   ; 9 ms of light
        and   osr, isr, 255       ; the address now, the command after it
        shr   isr, isr, 8
        jev   dark                ; when the 9 ms are over
dark:   li    y, 0
        cfgw  CARRIER.out, y
        nop              for 8    ; 4.5 ms of nothing
half:   xor   y, osr, 255         ; a byte, and above it the byte turned over
        shl   y, y, 8
        or    osr, osr, y
        li    x, 16
sbit:   jev   light               ; when the gap before this bit is over
light:  li    y, ON
        cfgw  CARRIER.out, y
        nop              for 1
        jev   gap
gap:    li    y, 0
        cfgw  CARRIER.out, y
        and   y, osr, 1
        shr   osr, osr, 1
        brz   y, short
        nop              for 2    ; a 1: three units of nothing
short:  nop              for 1    ; a 0: one
        djnz  x, sbit
        li    y, 0xFFFF
        br    eq isr, y, last
        mov   osr, isr            ; the command
        mov   isr, y
        jmp   half
last:   jev   end                 ; the burst that ends the last bit
end:    li    y, ON
        cfgw  CARRIER.out, y
        nop              for 1
        jev   done
done:   li    y, 0
        cfgw  CARRIER.out, y
        push  y
        jmp   send

; ---- Receiving -------------------------------------------------------------------------

receive:
        use   EDGE, restart
        rebase
idle:   nop              for 1    ; sleep until a burst ends
        jnev  idle
lead:   li    x, 5                ; a frame: the clock ticks five times by itself,
wait:   nop              for 1
        jev   lead
        djnz  x, wait
        nop              for 1    ;   and then a burst ends
        jnev  idle
        li    y, 0x8000
        li    osr, 2              ; two words
word:   li    x, 16
bit:    nop              for 1
        jev   idle                ; a burst ended before the clock ticked: no bit
        nop              for 1
        jev   zero                ; after one tick: a 0
        nop              for 1
        jnev  idle                ; not after two either: no bit
        shr   isr, isr, 1         ; after two: a 1. Bits come in at the top
        or    isr, isr, y
        jmp   next
zero:   shr   isr, isr, 1
next:   djnz  x, bit
        sub   osr, osr, 1
        brz   osr, both
        li    y, @first           ; the first word waits in a cell for the second,
        st    isr, y              ;   so that the host never gets half a frame
        li    y, 0x8000
        jmp   word
both:   li    y, @first
        ld    y, y
        push  y
        push  isr
        jmp   idle

first:  .data 0
