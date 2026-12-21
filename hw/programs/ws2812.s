; Driver for WS2812 addressable LEDs ("NeoPixels").
;
; Clock THIRD ticks every third of a bit time: 21 cycles of a 50 MHz clock is 0.42 us. A
; bit is the line high for one tick, at the bit's value for one tick, low for one tick.
;
; The host pushes the bytes: green, red, blue for each LED, first LED first. The LEDs
; show the colours once the host has sent nothing for a while (50 us or more, depending
; on the LED type).

.def LED    uo0
.def THIRD  c0

next:   pull  osr                 ; wait for a byte; meanwhile the line stays low
        shl   osr, 8              ; bits leave from the top of osr
        li    x, 8
        use   THIRD, restart
        rebase                    ; bytes sent back to back keep the bit time exactly
bit:    set   LED, 1     for 1
        out   LED, 1, msb for 1
        set   LED, 0     for 1
        djnz  x, bit
        jmp   next
