; An SPI memory chip: the chip answers an SPI master the way a small serial EEPROM of
; the 25xx family does, with 128 bytes kept in memory cells. The host loads the program
; and starts thread `select`; after that it has nothing to do.
;
;   0x03 READ   address, then the chip sends bytes for as long as it is selected
;   0x02 WRITE  address, then the bytes to store; only after WREN
;   0x06 WREN   allow one WRITE        0x04 WRDI   take that back
;   0x05 RDSR   the chip sends its status: bit 1 says a WRITE is allowed
;
; SPI mode 0: the master changes MOSI and the chip MISO when SCK falls, and both read
; when it rises. Clock EDGE ticks on every edge of SCK, so the edges of SCK are this
; program's time. Clock SEL ticks on every edge of chip select.
;
; Two threads. `select` waits for chip select. When it falls, `select` starts the thread
; after it at `frame` with everything about it reset; when it rises, `select` stops
; that thread wherever it is. So a transaction the master gives up half way through a
; byte leaves nothing behind.

.def CS    uio4                   ; active low
.def SCK   uio5
.def MOSI  uio6
.def MISO  uio7
.def EDGE  c0                     ; counts both edges of SCK
.def SEL   c1                     ; counts both edges of CS

; ---- Thread: select ----------------------------------------------------------------
select: use   SEL
edge:   nop              for 1    ; until the next edge of chip select
        jpin  CS, off             ; which way did it go?
        start self+1, frame       ; down: a transaction begins
        jmp   edge
off:    stop  self+1              ; up: it is over
        set   MISO, z
        rebase                    ; let go of MISO now, not at the next edge
        jmp   edge

; ---- Thread: frame, started by select ----------------------------------------------
; In `byte` and after it, the thread's deadlines are edges of SCK: `in` reads on a
; rising edge, `out` changes MISO on a falling one.
frame:  use   EDGE
        nop              for 1    ; the first rising edge of SCK
        jal   y, byte             ; the command
        sub   y, isr, 5
        brz   y, rdsr             ; the one command that is answered at once
        shr   y, isr, 3
        brnz  y, ignore
        add   y, isr, @table
        ld    y, y
        jr    y
ignore: stop  self                ; until the master selects the chip again

; Reads a byte into the low end of isr, most significant bit first. Called with a rising
; edge next; returns with the falling edge after the last bit next. Uses x.
byte:   li    x, 7
bit:    in    MOSI, 1, msb for 2
        djnz  x, bit
        in    MOSI, 1, msb for 1
        jr    y

read:   nop              for 1    ; from the falling edge to the next rising edge
        jal   y, byte             ; the address
next:   and   isr, isr, 0x7f      ; addresses go round from 127 to 0
        add   y, isr, @mem
        ld    osr, y
        shl   osr, 8              ; bits leave from the top of osr
        li    x, 8
send:   out   MISO, 1, msb for 2
        djnz  x, send
        add   isr, isr, 1
        jmp   next

write:  li    y, @wel
        ld    x, y
        brz   x, ignore           ; not allowed
        li    x, 0
        st    x, y                ; allowed once
        nop              for 1
        jal   y, byte             ; the address
        and   osr, isr, 0x7f
store:  nop              for 1
        jal   y, byte             ; a byte to store
        and   isr, isr, 0xff
        add   y, osr, @mem
        st    isr, y
        add   osr, osr, 1
        and   osr, osr, 0x7f
        jmp   store

rdsr:   li    y, @wel
        ld    osr, y
        shl   osr, 8
        li    x, 8
status: out   MISO, 1, msb for 2
        djnz  x, status
        jmp   rdsr                ; again, for as long as the master asks

wren:   li    x, 2
allow:  li    y, @wel
        st    x, y
        stop  self
wrdi:   li    x, 0
        jmp   allow

; Where each command from 0 to 7 goes.
table:  .data ignore, ignore, write, read, wrdi, rdsr, wren, ignore
wel:    .data 0                   ; 2 while a WRITE is allowed: the status register
mem:    .data 0
