// Generated from the Hardcaml sources in hw/ by `make verilog`. Do not edit.

module uart_tx (
    clock,
    clear,
    data,
    valid,
    tx,
    ready
);

    input clock;
    input clear;
    input [7:0] data;
    input valid;
    output tx;
    output ready;

    wire [9:0] signal_const;
    wire gnd;
    wire [7:0] signal_wire;
    wire [8:0] signal_cat;
    wire [9:0] signal_cat_1;
    wire [9:0] signal_mux;
    wire [8:0] signal_select;
    wire vdd;
    wire [9:0] signal_cat_2;
    wire [9:0] signal_mux_1;
    wire [3:0] signal_const_1;
    wire [3:0] signal_const_3;
    wire [3:0] signal_mux_2;
    wire [3:0] signal_const_4;
    wire [3:0] signal_sub;
    wire [8:0] signal_const_5;
    wire signal_wire_1;
    wire signal_wire_2;
    wire signal_wire_3;
    wire [8:0] signal_mux_3;
    wire [8:0] signal_const_7;
    wire [8:0] signal_const_8;
    wire [8:0] signal_sub_1;
    wire [8:0] signal_mux_4;
    wire [8:0] signal_mux_5;
    wire [8:0] signal_wire_4;
    reg [8:0] baud_counter;
    wire bit_done;
    wire [3:0] signal_mux_6;
    wire [3:0] signal_mux_7;
    wire [3:0] signal_wire_5;
    reg [3:0] bits_left;
    wire ready_0;
    wire [9:0] signal_mux_8;
    wire [9:0] signal_wire_6;
    reg [9:0] shifter;
    wire signal_select_1;
    assign signal_const = 10'b1111111111;
    assign gnd = 1'b0;
    assign signal_wire = data;
    assign signal_cat = { signal_wire,
                          gnd };
    assign signal_cat_1 = { vdd,
                            signal_cat };
    assign signal_mux = signal_wire_3 ? signal_cat_1 : shifter;
    assign signal_select = shifter[9:1];
    assign vdd = 1'b1;
    assign signal_cat_2 = { vdd,
                            signal_select };
    assign signal_mux_1 = bit_done ? signal_cat_2 : shifter;
    assign signal_const_1 = 4'b0000;
    assign signal_const_3 = 4'b1010;
    assign signal_mux_2 = signal_wire_3 ? signal_const_3 : bits_left;
    assign signal_const_4 = 4'b0001;
    assign signal_sub = bits_left - signal_const_4;
    assign signal_const_5 = 9'b000000000;
    assign signal_wire_1 = clear;
    assign signal_wire_2 = clock;
    assign signal_wire_3 = valid;
    assign signal_mux_3 = signal_wire_3 ? signal_const_7 : baud_counter;
    assign signal_const_7 = 9'b110110001;
    assign signal_const_8 = 9'b000000001;
    assign signal_sub_1 = baud_counter - signal_const_8;
    assign signal_mux_4 = bit_done ? signal_const_7 : signal_sub_1;
    assign signal_mux_5 = ready_0 ? signal_mux_3 : signal_mux_4;
    assign signal_wire_4 = signal_mux_5;
    always @(posedge signal_wire_2) begin
        if (signal_wire_1)
            baud_counter <= signal_const_5;
        else
            baud_counter <= signal_wire_4;
    end
    assign bit_done = baud_counter == signal_const_5;
    assign signal_mux_6 = bit_done ? signal_sub : bits_left;
    assign signal_mux_7 = ready_0 ? signal_mux_2 : signal_mux_6;
    assign signal_wire_5 = signal_mux_7;
    always @(posedge signal_wire_2) begin
        if (signal_wire_1)
            bits_left <= signal_const_1;
        else
            bits_left <= signal_wire_5;
    end
    assign ready_0 = bits_left == signal_const_1;
    assign signal_mux_8 = ready_0 ? signal_mux : signal_mux_1;
    assign signal_wire_6 = signal_mux_8;
    always @(posedge signal_wire_2) begin
        if (signal_wire_1)
            shifter <= signal_const;
        else
            shifter <= signal_wire_6;
    end
    assign signal_select_1 = shifter[0:0];
    assign tx = signal_select_1;
    assign ready = ready_0;

endmodule
module greeter (
    clock,
    clear,
    tx
);

    input clock;
    input clear;
    output tx;

    wire vdd;
    wire [7:0] signal_const;
    wire [7:0] signal_const_1;
    wire [7:0] signal_const_2;
    wire [7:0] signal_const_3;
    wire [7:0] signal_const_4;
    wire [7:0] signal_const_5;
    wire [7:0] signal_const_6;
    wire [7:0] signal_const_7;
    wire [7:0] signal_const_8;
    wire [7:0] signal_const_9;
    wire [7:0] signal_const_10;
    wire [7:0] signal_const_11;
    wire [7:0] signal_const_12;
    wire [7:0] signal_const_13;
    wire [7:0] signal_const_16;
    wire [7:0] signal_const_18;
    wire [7:0] signal_const_21;
    wire signal_select;
    wire signal_wire;
    wire [4:0] signal_const_22;
    wire [4:0] signal_const_24;
    wire [4:0] signal_add;
    wire [4:0] signal_const_25;
    wire signal_eq;
    wire [4:0] signal_mux;
    wire [4:0] signal_wire_1;
    reg [4:0] index;
    reg [7:0] character;
    wire signal_wire_2;
    wire signal_wire_3;
    wire [1:0] signal_inst;
    wire signal_select_1;
    wire signal_wire_4;
    assign vdd = 1'b1;
    assign signal_const = 8'b00001010;
    assign signal_const_1 = 8'b00001101;
    assign signal_const_2 = 8'b00100001;
    assign signal_const_3 = 8'b01110100;
    assign signal_const_4 = 8'b01110101;
    assign signal_const_5 = 8'b01101111;
    assign signal_const_6 = 8'b01100101;
    assign signal_const_7 = 8'b01110000;
    assign signal_const_8 = 8'b01100001;
    assign signal_const_9 = 8'b01010100;
    assign signal_const_10 = 8'b00100000;
    assign signal_const_11 = 8'b01111001;
    assign signal_const_12 = 8'b01101110;
    assign signal_const_13 = 8'b01101001;
    assign signal_const_16 = 8'b00101100;
    assign signal_const_18 = 8'b01101100;
    assign signal_const_21 = 8'b01001000;
    assign signal_select = signal_inst[1:1];
    assign signal_wire = signal_select;
    assign signal_const_22 = 5'b00000;
    assign signal_const_24 = 5'b00001;
    assign signal_add = index + signal_const_24;
    assign signal_const_25 = 5'b10101;
    assign signal_eq = index == signal_const_25;
    assign signal_mux = signal_eq ? signal_const_22 : signal_add;
    assign signal_wire_1 = signal_mux;
    always @(posedge signal_wire_3) begin
        if (signal_wire_2)
            index <= signal_const_22;
        else
            if (signal_wire)
                index <= signal_wire_1;
    end
    always @* begin
        case (index)
        0:
            character <= signal_const_21;
        1:
            character <= signal_const_6;
        2:
            character <= signal_const_18;
        3:
            character <= signal_const_18;
        4:
            character <= signal_const_5;
        5:
            character <= signal_const_16;
        6:
            character <= signal_const_10;
        7:
            character <= signal_const_9;
        8:
            character <= signal_const_13;
        9:
            character <= signal_const_12;
        10:
            character <= signal_const_11;
        11:
            character <= signal_const_10;
        12:
            character <= signal_const_9;
        13:
            character <= signal_const_8;
        14:
            character <= signal_const_7;
        15:
            character <= signal_const_6;
        16:
            character <= signal_const_5;
        17:
            character <= signal_const_4;
        18:
            character <= signal_const_3;
        19:
            character <= signal_const_2;
        20:
            character <= signal_const_1;
        default:
            character <= signal_const;
        endcase
    end
    assign signal_wire_2 = clear;
    assign signal_wire_3 = clock;
    uart_tx
        uart_tx
        ( .clock(signal_wire_3),
          .clear(signal_wire_2),
          .data(character),
          .valid(vdd),
          .tx(signal_inst[0:0]),
          .ready(signal_inst[1:1]) );
    assign signal_select_1 = signal_inst[0:0];
    assign signal_wire_4 = signal_select_1;
    assign tx = signal_wire_4;

endmodule
module tt_um_sheppylab_protocol_emulator (
    clk,
    rst_n,
    ena,
    ui_in,
    uio_in,
    uo_out,
    uio_out,
    uio_oe
);

    input clk;
    input rst_n;
    input ena;
    input [7:0] ui_in;
    input [7:0] uio_in;
    output [7:0] uo_out;
    output [7:0] uio_out;
    output [7:0] uio_oe;

    wire [7:0] signal_const;
    wire [3:0] signal_const_2;
    wire signal_wire;
    wire signal_not;
    reg signal_reg;
    reg clear;
    wire signal_wire_1;
    wire signal_inst;
    wire signal_wire_2;
    wire [2:0] signal_const_3;
    wire [7:0] signal_cat;
    assign signal_const = 8'b00000000;
    assign signal_const_2 = 4'b0000;
    assign signal_wire = rst_n;
    assign signal_not = ~ signal_wire;
    always @(posedge signal_wire_1) begin
        signal_reg <= signal_not;
    end
    always @(posedge signal_wire_1) begin
        clear <= signal_reg;
    end
    assign signal_wire_1 = clk;
    greeter
        greeter
        ( .clock(signal_wire_1),
          .clear(clear),
          .tx(signal_inst) );
    assign signal_wire_2 = signal_inst;
    assign signal_const_3 = 3'b000;
    assign signal_cat = { signal_const_3,
                          signal_wire_2,
                          signal_const_2 };
    assign uo_out = signal_cat;
    assign uio_out = signal_const;
    assign uio_oe = signal_const;

endmodule
