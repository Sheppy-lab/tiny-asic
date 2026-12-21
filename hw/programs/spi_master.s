; SPI master, mode 0: exchanges bytes with a slave, most significant bit first.
;
; Clock HALF ticks every half period of the SPI clock. For each byte the host pushes, the
; program selects the slave, clocks the byte out while clocking one in, deselects the
; slave and pushes the byte it received.

.def SCK   uo5
.def MOSI  uo6
.def CS    uo7                    ; active low
.def MISO  ui4
.def HALF  c0

        use   HALF
        set   SCK, 0
        set   CS, 1      for 1    ; idle levels
next:   pull  osr                 ; wait for a byte from the host
        shl   osr, 8              ; bits leave from the top of osr
        li    x, 8
        use   HALF, restart
        rebase                    ; time restarts when the byte arrives
        set   CS, 0
bit:    out   MOSI, 1, msb
        set   SCK, 0     for 1    ; falling edge: the next bit goes out
        set   SCK, 1
        in    MISO, 1, msb for 1  ; rising edge: sample the slave's bit
        djnz  x, bit
        set   SCK, 0
        set   CS, 1      for 1    ; deselect half a period after the last rising edge
        push  isr
        jmp   next
