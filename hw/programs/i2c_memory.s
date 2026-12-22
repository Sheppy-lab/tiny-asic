; An I2C memory chip: the chip answers an I2C master the way a small serial EEPROM of
; the 24Cxx family does, with 128 bytes kept in memory cells. The host loads the
; program, makes both pins open drain and starts thread `watch`; after that it has
; nothing to do.
;
;   START, address + write, a byte    sets where in the memory the chip is
;                    ... more bytes   are stored there, one after the other
;   START, address + read             the chip sends bytes from where it is, for as long
;                                     as the master acknowledges them
;
; I2C marks the beginning and the end of a transfer outside the stream of bits: SDA
; changes while SCL is high. Clock COND counts the edges of SDA, and is set up to run
; only while SCL is high, so its ticks are exactly those two events. Clock BIT ticks on
; every edge of SCL: the bits.
;
; Two threads. `watch` waits for a tick of COND. On a START it starts the thread after
; it at `begin`, with everything about that thread reset; on a STOP it stops that
; thread wherever it is. A START in the middle of a transfer, which I2C allows, does
; the same as any other.

.def SDA      uio0
.def SCL      uio1
.def COND     c0                  ; edges of SDA, counted only while SCL is high
.def BIT      c1                  ; both edges of SCL
.def ADDRESS  0x50                ; the seven bits the chip answers to

; ---- Thread: watch -----------------------------------------------------------------
watch:  use   COND
cond:   nop              for 1    ; until SDA changes while SCL is high
        jpin  SDA, ended          ; which way did it go?
        start self+1, begin       ; down: START
        jmp   cond
ended:  stop  self+1              ; up: STOP
        set   SDA, z
        rebase                    ; let go of SDA now, not at the next START
        jmp   cond

; ---- Thread: begin, started by watch -----------------------------------------------
; From here on the thread's deadlines are edges of SCL: `in` reads SDA on a rising
; edge, and SDA is changed on a falling one, as I2C wants.
begin:  use   BIT
        jnpin SCL, low            ; a thread just started looks at the pins as they are
        nop              for 2    ; SCL is still high: its falling edge, then the rising
        jmp   first
low:    nop              for 1    ; SCL is low already: the rising edge
first:  jal   y, byte             ; seven bits of address and the direction
        shr   y, isr, 1
        sub   y, y, ADDRESS
        brnz  y, other            ; for some other chip
        set   SDA, 0     for 2    ; acknowledge: SDA low for the ninth clock
        and   y, isr, 1
        brnz  y, read

; The master writes. The first byte is the place in the memory.
        set   SDA, z     for 1
        jal   y, byte
        set   SDA, 0     for 2    ; acknowledge
        and   osr, isr, 0x7f
write:  li    y, @place
        st    osr, y              ; remembered for the next transfer
        set   SDA, z     for 1
        jal   y, byte             ; a byte to store
        set   SDA, 0     for 2    ; acknowledge
        and   isr, isr, 0xff
        add   y, osr, @mem
        st    isr, y
        add   osr, osr, 1
        and   osr, osr, 0x7f      ; places go round from 127 to 0
        jmp   write

; The master reads.
read:   li    y, @place
        ld    isr, y
send:   add   y, isr, @mem
        ld    osr, y
        shl   osr, 8              ; bits leave from the top of osr
        li    x, 8
shift:  out   SDA, 1, msb for 2   ; a 1 lets the line go: the pin is open drain
        djnz  x, shift
        set   SDA, z     for 1    ; the ninth clock is the master's
        add   isr, isr, 1
        and   isr, isr, 0x7f
        li    y, @place
        st    isr, y
        jpin  SDA, other for 1    ; not acknowledged: the master has had enough
        jmp   send

other:  stop  self                ; until the next START

; Reads a byte into the low end of isr, most significant bit first. Called with a rising
; edge of SCL next; returns with the falling edge after the last bit next. Uses x.
byte:   li    x, 7
more:   in    SDA, 1, msb for 2
        djnz  x, more
        in    SDA, 1, msb for 1
        jr    y

place:  .data 0                   ; where in the memory the chip is
mem:    .data 0
