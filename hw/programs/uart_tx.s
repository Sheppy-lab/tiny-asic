; UART transmitter: 8 data bits, no parity, 1 stop bit.
;
; Clock c0 ticks once per bit time. The host pushes the bytes to send.

.def TX   uo4
.def BIT  c0

        use   BIT
        set   TX, 1      for 1    ; idle level, for at least one bit time
next:   pull  osr                 ; wait for a byte from the host
        use   BIT, restart        ; the bit clock starts counting at the start bit
        rebase                    ; if we had to wait for the host, time restarts here
        set   TX, 0      for 1    ; start bit
        li    x, 8
bit:    out   TX, 1      for 1    ; data bits, least significant first
        djnz  x, bit
        set   TX, 1      for 1    ; stop bit
        jmp   next
