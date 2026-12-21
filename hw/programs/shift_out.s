; Sends the low 8 bits of each word from the host out of one pin, one bit per tick of
; clock BIT, least significant bit first.
;
; The program says nothing about what a tick is. Configure the clock as the system clock
; divided down and this is a fixed-rate serial transmitter. Configure it to tick on
; the edges of an input pin and the other side supplies the clock.

.def DATA uio0
.def BIT  c0

next:   pull  osr                 ; wait for a word from the host
        use   BIT, restart
        rebase                    ; if we had to wait, the first bit goes out at once
        li    x, 8
bit:    out   DATA, 1    for 1
        djnz  x, bit
        jmp   next
