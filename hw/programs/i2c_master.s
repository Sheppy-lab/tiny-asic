; I2C master.
;
; Both pins must be open drain (set bits 0 and 1 of the open-drain register), with
; pull-up resistors on the bus.
;
; Clock c0 ticks every quarter of a bit time. Clock c1 does too, but is set up to count
; only while SCL is high. The program uses c1 for the time it wants SCL to be high, so a
; slave that holds SCL low to ask for more time stops the program's clock: there is no
; code here for clock stretching.
;
; The host sends one word for every nine bits on the bus (a byte and its acknowledge bit):
;
;   bit 0       send a start condition first
;   bit 1       send a stop condition afterwards
;   bits 10-2   the nine bits to send, first bit on the bus in bit 10. Send a 1 to leave
;               the line to the other side: for the acknowledge bit of a byte written,
;               and for all eight data bits of a byte read.
;
; and gets back a word with the nine bits that were on the bus, the last in bit 0.

.def SDA   uio0
.def SCL   uio1
.def LOW   c0                     ; quarter-bit ticks
.def HIGH  c1                     ; quarter-bit ticks, counted only while SCL is high

        use   LOW                 ; a thread starts out on c0, which may be someone else's
next:   pull  y                   ; wait for the host, holding SCL low between bytes
        rebase
        and   x, y, 1
        brz   x, send

        ; Start condition, also when the bus is already ours (a repeated start).
        set   SDA, 1     for 1
        use   HIGH, restart
        set   SCL, 1     for 1
        set   SDA, 0     for 1    ; SDA falls while SCL is high
        use   LOW, restart
        set   SCL, 0     for 1

send:   shl   osr, y, 5           ; the nine bits, at the top of osr
        li    isr, 0
        li    x, 9
bit:    out   SDA, 1, msb for 1   ; the bit, a quarter before SCL rises
        use   HIGH, restart
        set   SCL, 1     for 1    ; release SCL, and count from when it is really high
        in    SDA, 1, msb for 1   ; read the line in the middle of SCL high
        use   LOW, restart
        set   SCL, 0     for 1
        djnz  x, bit

        and   x, y, 2
        brz   x, done

        ; Stop condition.
        set   SDA, 0     for 1
        use   HIGH, restart
        set   SCL, 1     for 1
        use   LOW, restart
        set   SDA, 1     for 2    ; SDA rises while SCL is high; then the bus is free

done:   push  isr
        jmp   next
