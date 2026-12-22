; A picture on a VGA monitor, 640 by 480 pixels at 60 Hz, from one thread: a line of
; text over colour bars.
;
; Clock BLOCK ticks every 16 cycles of a 50 MHz clock, which is 8 pixels. A line is 100
; ticks: the sync pulse for 12, nothing for 6, the picture for 80, nothing for 2. A frame
; is 525 lines: the sync pulse for 2, nothing for 33, the picture for 480, nothing for 10.
;
; The pins are those of Tiny Tapeout's VGA adapter, plugged into the bidirectional
; port. This uses the higher bit of each colour, so the picture has 8 colours.
;
; Run the thread on every second slot: where a word of the text ends it has four
; instructions to get through in one tick.

.def RGB   uio0                   ; red on uio0, green on uio1, blue on uio2
.def GREEN uio1
.def VS    uio3
.def HS    uio7
.def BLOCK c0

.def TEXT_LINES 16                ; lines that show each row of the text
.def MARGIN     32                ; lines of black above and below the text
.def BAR_LINES  304               ; 480 less the text (7 * 16) and its margins

        jmp   start

; The text, a bit to a block of 8 by 16 pixels: 80 blocks in five cells, the leftmost in
; the lowest bit of the first cell, and a cell to fill the word.
text:
        .data 0x2fa2, 0x1c08, 0x8800, 0x279c, 0x0878, 0    ; .#...#.#####.#.....#......###..............#...#..###..####..#.....####....#
        .data 0x20a2, 0x2208, 0x8800, 0x28a2, 0x0888, 0    ; .#...#.#.....#.....#.....#...#.............#...#.#...#.#...#.#.....#...#...#
        .data 0x20a2, 0x2208, 0x8800, 0x28a2, 0x0888, 0    ; .#...#.#.....#.....#.....#...#.............#...#.#...#.#...#.#.....#...#...#
        .data 0x27be, 0x2208, 0xa800, 0x27a2, 0x0888, 0    ; .#####.####..#.....#.....#...#.............#.#.#.#...#.####..#.....#...#...#
        .data 0x20a2, 0x2208, 0xa806, 0x22a2, 0x0888, 0    ; .#...#.#.....#.....#.....#...#...##........#.#.#.#...#.#.#...#.....#...#...#
        .data 0x20a2, 0x2208, 0xd802, 0x24a2, 0x0088, 0    ; .#...#.#.....#.....#.....#...#...#.........##.##.#...#.#..#..#.....#...#
        .data 0xefa2, 0x1cfb, 0x8801, 0xe89c, 0x087b, 0    ; .#...#.#####.#####.#####..###...#..........#...#..###..#...#.#####.####....#
end:

start:  use   BLOCK
frame:  set   VS, 0               ; the frame's sync pulse: two lines
        li    x, 2
sync:   set   HS, 0      for 12
        set   HS, 1      for 88
        djnz  x, sync
        set   VS, 1
        li    x, 33
        add   x, x, MARGIN        ; nothing for 33 lines, and black above the text
        jal   isr, blank

; The text. Each row of it is shown on TEXT_LINES lines.
        li    y, @text
row:    li    isr, TEXT_LINES
tline:  set   HS, 0      for 12
        set   HS, 1      for 6
        ld    osr, y+
        li    x, 16
w0:     out   GREEN, 1   for 1
        djnz  x, w0
        ld    osr, y+
        li    x, 16
w1:     out   GREEN, 1   for 1
        djnz  x, w1
        ld    osr, y+
        li    x, 16
w2:     out   GREEN, 1   for 1
        djnz  x, w2
        ld    osr, y+
        li    x, 16
w3:     out   GREEN, 1   for 1
        djnz  x, w3
        ld    osr, y+
        li    x, 16
w4:     out   GREEN, 1   for 1
        djnz  x, w4
        set   GREEN, 0   for 2
        djnz  isr, again
        add   y, y, 1             ; the next row: past the cell that fills the word
        li    x, @end
        br    ne y, x, row

        li    x, MARGIN           ; black below the text
        jal   isr, blank

; The bars, each 10 blocks wide: three bits to a colour, the first bar in the lowest.
        li    y, BAR_LINES
bars:   set   HS, 0      for 12
        set   HS, 1      for 6
        li    osr, 0x559f         ; white, yellow, cyan, green, magenta
        li    x, 5
b0:     out   RGB, 3     for 10
        djnz  x, b0
        li    osr, 0x0021         ; red, blue, black
        li    x, 3
b1:     out   RGB, 3     for 10
        djnz  x, b1
        out   RGB, 3     for 2    ; and black to the end of the line
        djnz  y, bars

        li    x, 10               ; nothing for 10 lines, and the frame is over
        jal   isr, blank
        jmp   frame

again:  sub   y, y, 5             ; the same row again
        jmp   tline

; x lines with no picture. Returns to the address in isr.
blank:  set   HS, 0      for 12
        set   HS, 1      for 88
        djnz  x, blank
        jr    isr
