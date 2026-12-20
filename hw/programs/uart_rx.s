; UART receiver: 8 data bits, no parity, 1 stop bit.
;
; Clock c1 ticks on every falling edge of RX. Clock c2 ticks every half bit time.
; Received bytes are pushed to the host. A byte with a bad stop bit is dropped.

.def RX    ui3
.def EDGE  c1
.def HALF  c2

idle:   use   EDGE
        rebase                    ; time restarts while the line is idle
        nop              for 1    ; sleep until the falling edge of the start bit
        use   HALF, restart       ; the half-bit clock starts counting at that edge
        li    x, 8       for 3    ; 1.5 bit times later is the middle of data bit 0
bit:    in    RX, 1      for 2    ; sample a bit, then move on one bit time
        djnz  x, bit
        jnpin RX, idle            ; middle of the stop bit: it must be high
        shr   isr, 8              ; the 8 bits arrived at the top of isr
        push  isr
        jmp   idle
