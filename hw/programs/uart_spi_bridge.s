; A UART to SPI bridge, with nothing for the host to do once it is started.
;
; Bytes that arrive on the UART are sent to an SPI slave, and the bytes the slave gives
; back are sent out on the UART. The slave is selected when the first byte arrives and
; deselected when the UART has been quiet for a while, so one burst of bytes from the
; PC is one SPI transaction.
;
; Three threads, started at rx, spi and tx. They hand bytes to each other through two
; rings of 16 memory cells: rx puts into ring A, spi takes from A and puts into B, tx
; takes from B. Each ring has one cell that says where the next byte goes; the thread
; that takes bytes out keeps its own place in y.
;
; Clocks: BIT ticks once per UART bit, EDGE on every falling edge of RX, HALFBIT every
; half UART bit, SCLK every half period of the SPI clock.

.def RX      ui3
.def TX      uo4
.def CS      uio4                 ; active low
.def SCK     uio5
.def MOSI    uio6
.def MISO    uio7
.def BIT     c0
.def EDGE    c1
.def HALFBIT c2
.def SCLK    c3
.def GAP     250                  ; ticks of SCLK with no new byte before the slave is deselected

; ---- UART receiver: as uart_rx.s, but the byte goes into ring A --------------------

rx:     use   EDGE
        rebase
        nop              for 1    ; sleep until the falling edge of the start bit
        use   HALFBIT, restart
        li    x, 8       for 3    ; the middle of data bit 0
rbit:   in    RX, 1      for 2
        djnz  x, rbit
        shr   isr, 8              ; all this is done before the stop bit is looked at,
        li    y, @a_put           ; so that little is left to do after it: the next
        ld    x, y                ; start bit may be a quarter of a bit away
        add   x, x, @a_ring
        st    isr, x+             ; the byte is in the ring, but nobody knows yet
        sub   x, x, @a_ring       ; one on, and round from 15 to 0
        and   x, x, 15
        jnpin RX, rx              ; a bad stop bit: the byte is dropped
        st    x, y                ; a good one: now it is there for the taking
        jmp   rx

; ---- SPI master, mode 0, most significant bit first ---------------------------------

spi:    use   SCLK
        set   SCK, 0
        set   CS, 1      for 1    ; idle levels
idle:   li    x, @a_put
        ld    x, x
        sub   x, x, y
        brz   x, idle             ; ring A is empty
        rebase                    ; nobody knows how long that took: time restarts
        set   CS, 0               ; select the slave, half a period before the first edge
byte:   use   SCLK, restart       ; a whole half period from where this byte starts
        add   x, y, @a_ring
        ld    osr, x              ; take the byte out of ring A
        add   y, y, 1
        and   y, y, 15
        shl   osr, 8              ; bits leave from the top of osr
        li    x, 8
bit:    out   MOSI, 1, msb
        set   SCK, 0     for 1    ; falling edge: the next bit goes out
        set   SCK, 1
        in    MISO, 1, msb for 1  ; rising edge: sample the slave's bit
        djnz  x, bit
        set   SCK, 0
        and   isr, isr, 255       ; the slave's byte goes into ring B
        li    osr, @b_put
        ld    x, osr
        add   x, x, @b_ring
        st    isr, x+
        sub   x, x, @b_ring
        and   x, x, 15
        st    x, osr
        li    osr, GAP
quiet:  rebase                    ; this loop may take longer than a tick
        li    x, @a_put
        ld    x, x
        sub   x, x, y
        brnz  x, byte             ; another byte: the transaction goes on
        nop              for 1
        djnz  osr, quiet
        set   CS, 1      for 1    ; the UART has been quiet: deselect
        jmp   idle

; ---- UART transmitter: as uart_tx.s, but the bytes come out of ring B ---------------

tx:     use   BIT
        set   TX, 1      for 1    ; idle level
tnext:  li    x, @b_put
        ld    x, x
        sub   x, x, y
        brz   x, tnext            ; ring B is empty
        add   x, y, @b_ring
        ld    osr, x
        add   y, y, 1
        and   y, y, 15
        use   BIT, restart
        rebase                    ; if we had to wait, time restarts here
        set   TX, 0      for 1    ; start bit
        li    x, 8
tbit:   out   TX, 1      for 1    ; data bits, least significant first
        djnz  x, tbit
        set   TX, 1      for 1    ; stop bit
        jmp   tnext

a_put:  .data 0
b_put:  .data 0
a_ring: .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
b_ring: .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
