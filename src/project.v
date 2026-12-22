// Generated from the Hardcaml sources in hw/ by `make verilog`. Do not edit.

module clock_unit (
    clock,
    reset,
    pin_in,
    rise,
    fall,
    restart,
    write,
    write_reg,
    write_out,
    write_data,
    tick,
    tick_from_edge,
    state$limit,
    state$ctrl,
    state$phase,
    state$count,
    state$capture,
    state$out,
    state$level
);

    input clock;
    input reset;
    input [15:0] pin_in;
    input [15:0] rise;
    input [15:0] fall;
    input restart;
    input write;
    input [1:0] write_reg;
    input write_out;
    input [15:0] write_data;
    output tick;
    output tick_from_edge;
    output [15:0] state$limit;
    output [15:0] state$ctrl;
    output [15:0] state$phase;
    output [15:0] state$count;
    output [15:0] state$capture;
    output [4:0] state$out;
    output state$level;

    wire signal_const;
    wire signal_and;
    wire signal_xor;
    wire signal_select;
    wire signal_select_1;
    wire signal_mux;
    wire signal_and_1;
    wire signal_wire;
    reg level;
    wire signal_wire_1;
    wire [4:0] signal_const_1;
    wire [4:0] signal_select_2;
    reg [4:0] out;
    wire signal_or;
    wire [15:0] signal_const_2;
    reg [15:0] capture;
    wire signal_not;
    wire [1:0] signal_const_3;
    wire signal_eq;
    wire signal_and_2;
    reg [15:0] limit;
    wire [1:0] signal_const_7;
    wire signal_eq_1;
    wire signal_and_3;
    reg [15:0] phase;
    wire [15:0] signal_const_10;
    wire [15:0] signal_add;
    wire [15:0] signal_mux_1;
    wire [15:0] signal_mux_2;
    wire [1:0] signal_const_11;
    wire [1:0] signal_select_3;
    wire signal_eq_2;
    wire signal_and_4;
    wire signal_and_5;
    wire resync;
    wire [15:0] signal_mux_3;
    wire [1:0] signal_select_4;
    wire signal_eq_3;
    wire signal_and_6;
    wire signal_and_7;
    wire edge_tick;
    wire signal_wire_2;
    wire signal_or_1;
    wire [15:0] signal_mux_4;
    reg [15:0] signal_reg;
    wire [15:0] count;
    wire signal_lt;
    wire signal_not_1;
    wire signal_select_5;
    wire signal_select_6;
    wire signal_select_7;
    wire signal_select_8;
    wire signal_select_9;
    wire signal_select_10;
    wire signal_select_11;
    wire signal_select_12;
    wire signal_select_13;
    wire signal_select_14;
    wire signal_select_15;
    wire signal_select_16;
    wire signal_select_17;
    wire signal_select_18;
    wire signal_select_19;
    wire [15:0] signal_wire_3;
    wire signal_select_20;
    reg signal_mux_5;
    wire signal_select_21;
    wire signal_and_8;
    wire signal_select_22;
    wire signal_select_23;
    wire signal_select_24;
    wire signal_select_25;
    wire signal_select_26;
    wire signal_select_27;
    wire signal_select_28;
    wire signal_select_29;
    wire signal_select_30;
    wire signal_select_31;
    wire signal_select_32;
    wire signal_select_33;
    wire signal_select_34;
    wire signal_select_35;
    wire signal_select_36;
    wire [15:0] signal_wire_4;
    wire signal_select_37;
    wire [3:0] signal_select_38;
    reg signal_mux_6;
    wire [1:0] signal_select_39;
    wire signal_select_40;
    wire signal_and_9;
    wire \edge ;
    wire signal_select_41;
    wire signal_eq_4;
    wire signal_or_2;
    wire signal_select_42;
    wire signal_select_43;
    wire signal_select_44;
    wire signal_select_45;
    wire signal_select_46;
    wire signal_select_47;
    wire signal_select_48;
    wire signal_select_49;
    wire signal_select_50;
    wire signal_select_51;
    wire signal_select_52;
    wire signal_select_53;
    wire signal_select_54;
    wire signal_select_55;
    wire signal_select_56;
    wire signal_select_57;
    wire [15:0] signal_wire_5;
    wire signal_select_58;
    wire [3:0] signal_select_59;
    reg signal_mux_7;
    wire signal_eq_5;
    wire signal_select_60;
    wire signal_not_2;
    wire signal_or_3;
    wire [1:0] signal_wire_6;
    wire signal_eq_6;
    wire signal_wire_7;
    wire signal_and_10;
    wire signal_wire_8;
    wire signal_wire_9;
    wire [15:0] signal_wire_10;
    reg [15:0] ctrl;
    wire signal_select_61;
    wire run;
    wire advance;
    wire wrap;
    wire signal_and_11;
    wire signal_or_4;
    assign signal_const = 1'b0;
    assign signal_and = signal_or_4 & signal_select_1;
    assign signal_xor = level ^ signal_and;
    assign signal_select = signal_wire_10[4:4];
    assign signal_select_1 = out[4:4];
    assign signal_mux = signal_wire_1 ? signal_select : signal_select_1;
    assign signal_and_1 = signal_mux & signal_xor;
    assign signal_wire = signal_and_1;
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            level <= signal_const;
        else
            level <= signal_wire;
    end
    assign signal_wire_1 = write_out;
    assign signal_const_1 = 5'b00000;
    assign signal_select_2 = signal_wire_10[4:0];
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            out <= signal_const_1;
        else
            if (signal_wire_1)
                out <= signal_select_2;
    end
    assign signal_or = edge_tick | resync;
    assign signal_const_2 = 16'b0000000000000000;
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            capture <= signal_const_2;
        else
            if (signal_or)
                capture <= count;
    end
    assign signal_not = ~ resync;
    assign signal_const_3 = 2'b00;
    assign signal_eq = signal_wire_6 == signal_const_3;
    assign signal_and_2 = signal_wire_7 & signal_eq;
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            limit <= signal_const_2;
        else
            if (signal_and_2)
                limit <= signal_wire_10;
    end
    assign signal_const_7 = 2'b10;
    assign signal_eq_1 = signal_wire_6 == signal_const_7;
    assign signal_and_3 = signal_wire_7 & signal_eq_1;
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            phase <= signal_const_2;
        else
            if (signal_and_3)
                phase <= signal_wire_10;
    end
    assign signal_const_10 = 16'b0000000000000001;
    assign signal_add = count + signal_const_10;
    assign signal_mux_1 = advance ? signal_add : count;
    assign signal_mux_2 = wrap ? signal_const_2 : signal_mux_1;
    assign signal_const_11 = 2'b01;
    assign signal_select_3 = ctrl[3:2];
    assign signal_eq_2 = signal_select_3 == signal_const_11;
    assign signal_and_4 = run & signal_eq_4;
    assign signal_and_5 = signal_and_4 & \edge ;
    assign resync = signal_and_5 & signal_eq_2;
    assign signal_mux_3 = resync ? phase : signal_mux_2;
    assign signal_select_4 = ctrl[3:2];
    assign signal_eq_3 = signal_select_4 == signal_const_7;
    assign signal_and_6 = run & signal_eq_4;
    assign signal_and_7 = signal_and_6 & \edge ;
    assign edge_tick = signal_and_7 & signal_eq_3;
    assign signal_wire_2 = restart;
    assign signal_or_1 = signal_wire_2 | edge_tick;
    assign signal_mux_4 = signal_or_1 ? signal_const_2 : signal_mux_3;
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            signal_reg <= signal_const_2;
        else
            signal_reg <= signal_mux_4;
    end
    assign count = signal_reg;
    assign signal_lt = count < limit;
    assign signal_not_1 = ~ signal_lt;
    assign signal_select_5 = signal_wire_3[15:15];
    assign signal_select_6 = signal_wire_3[14:14];
    assign signal_select_7 = signal_wire_3[13:13];
    assign signal_select_8 = signal_wire_3[12:12];
    assign signal_select_9 = signal_wire_3[11:11];
    assign signal_select_10 = signal_wire_3[10:10];
    assign signal_select_11 = signal_wire_3[9:9];
    assign signal_select_12 = signal_wire_3[8:8];
    assign signal_select_13 = signal_wire_3[7:7];
    assign signal_select_14 = signal_wire_3[6:6];
    assign signal_select_15 = signal_wire_3[5:5];
    assign signal_select_16 = signal_wire_3[4:4];
    assign signal_select_17 = signal_wire_3[3:3];
    assign signal_select_18 = signal_wire_3[2:2];
    assign signal_select_19 = signal_wire_3[1:1];
    assign signal_wire_3 = fall;
    assign signal_select_20 = signal_wire_3[0:0];
    always @* begin
        case (signal_select_38)
        0:
            signal_mux_5 <= signal_select_20;
        1:
            signal_mux_5 <= signal_select_19;
        2:
            signal_mux_5 <= signal_select_18;
        3:
            signal_mux_5 <= signal_select_17;
        4:
            signal_mux_5 <= signal_select_16;
        5:
            signal_mux_5 <= signal_select_15;
        6:
            signal_mux_5 <= signal_select_14;
        7:
            signal_mux_5 <= signal_select_13;
        8:
            signal_mux_5 <= signal_select_12;
        9:
            signal_mux_5 <= signal_select_11;
        10:
            signal_mux_5 <= signal_select_10;
        11:
            signal_mux_5 <= signal_select_9;
        12:
            signal_mux_5 <= signal_select_8;
        13:
            signal_mux_5 <= signal_select_7;
        14:
            signal_mux_5 <= signal_select_6;
        default:
            signal_mux_5 <= signal_select_5;
        endcase
    end
    assign signal_select_21 = signal_select_39[1:1];
    assign signal_and_8 = signal_select_21 & signal_mux_5;
    assign signal_select_22 = signal_wire_4[15:15];
    assign signal_select_23 = signal_wire_4[14:14];
    assign signal_select_24 = signal_wire_4[13:13];
    assign signal_select_25 = signal_wire_4[12:12];
    assign signal_select_26 = signal_wire_4[11:11];
    assign signal_select_27 = signal_wire_4[10:10];
    assign signal_select_28 = signal_wire_4[9:9];
    assign signal_select_29 = signal_wire_4[8:8];
    assign signal_select_30 = signal_wire_4[7:7];
    assign signal_select_31 = signal_wire_4[6:6];
    assign signal_select_32 = signal_wire_4[5:5];
    assign signal_select_33 = signal_wire_4[4:4];
    assign signal_select_34 = signal_wire_4[3:3];
    assign signal_select_35 = signal_wire_4[2:2];
    assign signal_select_36 = signal_wire_4[1:1];
    assign signal_wire_4 = rise;
    assign signal_select_37 = signal_wire_4[0:0];
    assign signal_select_38 = ctrl[9:6];
    always @* begin
        case (signal_select_38)
        0:
            signal_mux_6 <= signal_select_37;
        1:
            signal_mux_6 <= signal_select_36;
        2:
            signal_mux_6 <= signal_select_35;
        3:
            signal_mux_6 <= signal_select_34;
        4:
            signal_mux_6 <= signal_select_33;
        5:
            signal_mux_6 <= signal_select_32;
        6:
            signal_mux_6 <= signal_select_31;
        7:
            signal_mux_6 <= signal_select_30;
        8:
            signal_mux_6 <= signal_select_29;
        9:
            signal_mux_6 <= signal_select_28;
        10:
            signal_mux_6 <= signal_select_27;
        11:
            signal_mux_6 <= signal_select_26;
        12:
            signal_mux_6 <= signal_select_25;
        13:
            signal_mux_6 <= signal_select_24;
        14:
            signal_mux_6 <= signal_select_23;
        default:
            signal_mux_6 <= signal_select_22;
        endcase
    end
    assign signal_select_39 = ctrl[5:4];
    assign signal_select_40 = signal_select_39[0:0];
    assign signal_and_9 = signal_select_40 & signal_mux_6;
    assign \edge  = signal_and_9 | signal_and_8;
    assign signal_select_41 = ctrl[1:1];
    assign signal_eq_4 = signal_select_41 == signal_const;
    assign signal_or_2 = signal_eq_4 | \edge ;
    assign signal_select_42 = ctrl[11:11];
    assign signal_select_43 = signal_wire_5[15:15];
    assign signal_select_44 = signal_wire_5[14:14];
    assign signal_select_45 = signal_wire_5[13:13];
    assign signal_select_46 = signal_wire_5[12:12];
    assign signal_select_47 = signal_wire_5[11:11];
    assign signal_select_48 = signal_wire_5[10:10];
    assign signal_select_49 = signal_wire_5[9:9];
    assign signal_select_50 = signal_wire_5[8:8];
    assign signal_select_51 = signal_wire_5[7:7];
    assign signal_select_52 = signal_wire_5[6:6];
    assign signal_select_53 = signal_wire_5[5:5];
    assign signal_select_54 = signal_wire_5[4:4];
    assign signal_select_55 = signal_wire_5[3:3];
    assign signal_select_56 = signal_wire_5[2:2];
    assign signal_select_57 = signal_wire_5[1:1];
    assign signal_wire_5 = pin_in;
    assign signal_select_58 = signal_wire_5[0:0];
    assign signal_select_59 = ctrl[15:12];
    always @* begin
        case (signal_select_59)
        0:
            signal_mux_7 <= signal_select_58;
        1:
            signal_mux_7 <= signal_select_57;
        2:
            signal_mux_7 <= signal_select_56;
        3:
            signal_mux_7 <= signal_select_55;
        4:
            signal_mux_7 <= signal_select_54;
        5:
            signal_mux_7 <= signal_select_53;
        6:
            signal_mux_7 <= signal_select_52;
        7:
            signal_mux_7 <= signal_select_51;
        8:
            signal_mux_7 <= signal_select_50;
        9:
            signal_mux_7 <= signal_select_49;
        10:
            signal_mux_7 <= signal_select_48;
        11:
            signal_mux_7 <= signal_select_47;
        12:
            signal_mux_7 <= signal_select_46;
        13:
            signal_mux_7 <= signal_select_45;
        14:
            signal_mux_7 <= signal_select_44;
        default:
            signal_mux_7 <= signal_select_43;
        endcase
    end
    assign signal_eq_5 = signal_mux_7 == signal_select_42;
    assign signal_select_60 = ctrl[10:10];
    assign signal_not_2 = ~ signal_select_60;
    assign signal_or_3 = signal_not_2 | signal_eq_5;
    assign signal_wire_6 = write_reg;
    assign signal_eq_6 = signal_wire_6 == signal_const_11;
    assign signal_wire_7 = write;
    assign signal_and_10 = signal_wire_7 & signal_eq_6;
    assign signal_wire_8 = reset;
    assign signal_wire_9 = clock;
    assign signal_wire_10 = write_data;
    always @(posedge signal_wire_9 or posedge signal_wire_8) begin
        if (signal_wire_8)
            ctrl <= signal_const_2;
        else
            if (signal_and_10)
                ctrl <= signal_wire_10;
    end
    assign signal_select_61 = ctrl[0:0];
    assign run = signal_select_61 & signal_or_3;
    assign advance = run & signal_or_2;
    assign wrap = advance & signal_not_1;
    assign signal_and_11 = wrap & signal_not;
    assign signal_or_4 = signal_and_11 | edge_tick;
    assign tick = signal_or_4;
    assign tick_from_edge = edge_tick;
    assign state$limit = limit;
    assign state$ctrl = ctrl;
    assign state$phase = phase;
    assign state$count = count;
    assign state$capture = capture;
    assign state$out = out;
    assign state$level = level;

endmodule
module thread_unit (
    clock,
    reset,
    ticks,
    ticks_from_edge,
    pin_in,
    execute,
    executed$enabled,
    executed$halted,
    executed$fault,
    executed$pc,
    executed$regs_0,
    executed$regs_1,
    executed$regs_2,
    executed$regs_3,
    executed$clock,
    executed$elapsed,
    executed$target,
    executed$armed,
    executed$sealed,
    executed$next_valid,
    executed$next_dur,
    executed$fresh,
    executed$relaxed,
    executed$overrun,
    executed$ev,
    executed$snapshot,
    executed$staged$value,
    executed$staged$mask,
    executed$staged$oe,
    executed$staged$oe_mask,
    executed$staged$clock_valid,
    executed$staged$clock,
    executed$staged$restart,
    ctrl_write,
    ctrl_run,
    ctrl_pc,
    clock_base,
    load,
    load_reg,
    load_data,
    state$enabled,
    state$halted,
    state$fault,
    state$pc,
    state$regs_0,
    state$regs_1,
    state$regs_2,
    state$regs_3,
    state$clock,
    state$elapsed,
    state$target,
    state$armed,
    state$sealed,
    state$next_valid,
    state$next_dur,
    state$fresh,
    state$relaxed,
    state$overrun,
    state$ev,
    state$snapshot,
    state$staged$value,
    state$staged$mask,
    state$staged$oe,
    state$staged$oe_mask,
    state$staged$clock_valid,
    state$staged$clock,
    state$staged$restart,
    after_deadline$enabled,
    after_deadline$halted,
    after_deadline$fault,
    after_deadline$pc,
    after_deadline$regs_0,
    after_deadline$regs_1,
    after_deadline$regs_2,
    after_deadline$regs_3,
    after_deadline$clock,
    after_deadline$elapsed,
    after_deadline$target,
    after_deadline$armed,
    after_deadline$sealed,
    after_deadline$next_valid,
    after_deadline$next_dur,
    after_deadline$fresh,
    after_deadline$relaxed,
    after_deadline$overrun,
    after_deadline$ev,
    after_deadline$snapshot,
    after_deadline$staged$value,
    after_deadline$staged$mask,
    after_deadline$staged$oe,
    after_deadline$staged$oe_mask,
    after_deadline$staged$clock_valid,
    after_deadline$staged$clock,
    after_deadline$staged$restart,
    commit,
    deadline_now
);

    input clock;
    input reset;
    input [7:0] ticks;
    input [7:0] ticks_from_edge;
    input [15:0] pin_in;
    input execute;
    input executed$enabled;
    input executed$halted;
    input executed$fault;
    input [9:0] executed$pc;
    input [15:0] executed$regs_0;
    input [15:0] executed$regs_1;
    input [15:0] executed$regs_2;
    input [15:0] executed$regs_3;
    input [2:0] executed$clock;
    input [15:0] executed$elapsed;
    input [15:0] executed$target;
    input executed$armed;
    input executed$sealed;
    input executed$next_valid;
    input [15:0] executed$next_dur;
    input executed$fresh;
    input executed$relaxed;
    input executed$overrun;
    input executed$ev;
    input [15:0] executed$snapshot;
    input [15:0] executed$staged$value;
    input [15:0] executed$staged$mask;
    input [7:0] executed$staged$oe;
    input [7:0] executed$staged$oe_mask;
    input executed$staged$clock_valid;
    input [2:0] executed$staged$clock;
    input executed$staged$restart;
    input ctrl_write;
    input ctrl_run;
    input [9:0] ctrl_pc;
    input [2:0] clock_base;
    input load;
    input [1:0] load_reg;
    input [15:0] load_data;
    output state$enabled;
    output state$halted;
    output state$fault;
    output [9:0] state$pc;
    output [15:0] state$regs_0;
    output [15:0] state$regs_1;
    output [15:0] state$regs_2;
    output [15:0] state$regs_3;
    output [2:0] state$clock;
    output [15:0] state$elapsed;
    output [15:0] state$target;
    output state$armed;
    output state$sealed;
    output state$next_valid;
    output [15:0] state$next_dur;
    output state$fresh;
    output state$relaxed;
    output state$overrun;
    output state$ev;
    output [15:0] state$snapshot;
    output [15:0] state$staged$value;
    output [15:0] state$staged$mask;
    output [7:0] state$staged$oe;
    output [7:0] state$staged$oe_mask;
    output state$staged$clock_valid;
    output [2:0] state$staged$clock;
    output state$staged$restart;
    output after_deadline$enabled;
    output after_deadline$halted;
    output after_deadline$fault;
    output [9:0] after_deadline$pc;
    output [15:0] after_deadline$regs_0;
    output [15:0] after_deadline$regs_1;
    output [15:0] after_deadline$regs_2;
    output [15:0] after_deadline$regs_3;
    output [2:0] after_deadline$clock;
    output [15:0] after_deadline$elapsed;
    output [15:0] after_deadline$target;
    output after_deadline$armed;
    output after_deadline$sealed;
    output after_deadline$next_valid;
    output [15:0] after_deadline$next_dur;
    output after_deadline$fresh;
    output after_deadline$relaxed;
    output after_deadline$overrun;
    output after_deadline$ev;
    output [15:0] after_deadline$snapshot;
    output [15:0] after_deadline$staged$value;
    output [15:0] after_deadline$staged$mask;
    output [7:0] after_deadline$staged$oe;
    output [7:0] after_deadline$staged$oe_mask;
    output after_deadline$staged$clock_valid;
    output [2:0] after_deadline$staged$clock;
    output after_deadline$staged$restart;
    output commit;
    output deadline_now;

    wire signal_not;
    wire signal_and;
    wire signal_const;
    wire signal_mux;
    wire signal_wire;
    wire signal_mux_1;
    wire signal_mux_2;
    wire signal_mux_3;
    reg signal_reg;
    wire signal_wire_1;
    wire [7:0] signal_const_3;
    wire [7:0] signal_mux_4;
    wire [7:0] signal_wire_2;
    wire [7:0] signal_mux_5;
    wire [7:0] signal_mux_6;
    wire [7:0] signal_mux_7;
    reg [7:0] signal_reg_1;
    wire [7:0] signal_wire_3;
    wire [7:0] signal_mux_8;
    wire [7:0] signal_wire_4;
    wire [7:0] signal_mux_9;
    wire [7:0] signal_mux_10;
    wire [7:0] signal_mux_11;
    reg [7:0] signal_reg_2;
    wire [7:0] signal_wire_5;
    wire [15:0] signal_const_9;
    wire [15:0] signal_mux_12;
    wire [15:0] signal_wire_6;
    wire [15:0] signal_mux_13;
    wire [15:0] signal_mux_14;
    wire [15:0] signal_mux_15;
    reg [15:0] signal_reg_3;
    wire [15:0] signal_wire_7;
    wire [15:0] signal_mux_16;
    wire [15:0] signal_wire_8;
    wire [15:0] signal_mux_17;
    wire [15:0] signal_mux_18;
    wire [15:0] signal_mux_19;
    reg [15:0] signal_reg_4;
    wire [15:0] signal_wire_9;
    wire [15:0] signal_mux_20;
    wire [15:0] signal_wire_10;
    wire [15:0] signal_wire_11;
    wire [15:0] signal_mux_21;
    wire [15:0] signal_mux_22;
    wire [15:0] signal_mux_23;
    reg [15:0] signal_reg_5;
    wire [15:0] signal_wire_12;
    wire signal_mux_24;
    wire signal_wire_13;
    wire signal_select;
    wire signal_select_1;
    wire signal_select_2;
    wire signal_select_3;
    wire signal_select_4;
    wire signal_select_5;
    wire signal_select_6;
    wire [7:0] signal_wire_14;
    wire signal_select_7;
    reg signal_mux_25;
    wire signal_mux_26;
    wire signal_mux_27;
    wire signal_mux_28;
    reg signal_reg_6;
    wire signal_wire_15;
    wire signal_mux_29;
    wire signal_wire_16;
    wire signal_mux_30;
    wire signal_mux_31;
    reg signal_reg_7;
    wire signal_wire_17;
    wire signal_const_21;
    wire signal_mux_32;
    wire signal_wire_18;
    wire signal_mux_33;
    wire signal_wire_19;
    wire signal_not_1;
    wire signal_and_1;
    wire signal_mux_34;
    wire signal_mux_35;
    reg signal_reg_8;
    wire signal_wire_20;
    wire signal_not_2;
    wire signal_and_2;
    wire signal_and_3;
    wire signal_or;
    wire signal_mux_36;
    wire signal_mux_37;
    reg signal_reg_9;
    wire signal_wire_21;
    wire [2:0] signal_const_24;
    wire [2:0] signal_wire_22;
    wire [2:0] signal_mux_38;
    wire [2:0] signal_wire_23;
    wire [2:0] signal_mux_39;
    wire [2:0] signal_wire_24;
    wire [2:0] signal_mux_40;
    wire [2:0] signal_mux_41;
    wire [2:0] signal_mux_42;
    reg [2:0] signal_reg_10;
    wire [2:0] signal_wire_25;
    wire signal_mux_43;
    wire signal_wire_26;
    wire signal_mux_44;
    wire signal_mux_45;
    wire signal_mux_46;
    reg signal_reg_11;
    wire signal_wire_27;
    wire [15:0] signal_mux_47;
    wire [15:0] signal_wire_28;
    wire [15:0] signal_mux_48;
    wire [15:0] signal_wire_29;
    wire [15:0] signal_mux_49;
    wire [15:0] signal_mux_50;
    reg [15:0] signal_reg_12;
    wire [15:0] signal_wire_30;
    wire signal_and_4;
    wire [15:0] signal_mux_51;
    wire [15:0] signal_mux_52;
    wire [15:0] signal_mux_53;
    reg [15:0] signal_reg_13;
    wire [15:0] signal_wire_31;
    wire [15:0] signal_const_35;
    wire [15:0] signal_mux_54;
    wire [15:0] signal_wire_32;
    wire [15:0] signal_const_39;
    wire signal_eq;
    wire signal_not_3;
    wire signal_or_1;
    wire signal_and_5;
    wire [15:0] signal_mux_55;
    wire [15:0] signal_mux_56;
    wire [15:0] signal_mux_57;
    wire [15:0] signal_mux_58;
    reg [15:0] signal_reg_14;
    wire [15:0] signal_wire_33;
    wire [15:0] signal_add;
    wire signal_eq_1;
    wire signal_select_8;
    wire signal_select_9;
    wire signal_select_10;
    wire signal_select_11;
    wire signal_select_12;
    wire signal_select_13;
    wire signal_select_14;
    wire [7:0] signal_wire_34;
    wire signal_select_15;
    reg signal_mux_59;
    wire tick;
    wire signal_mux_60;
    wire signal_wire_35;
    wire signal_mux_61;
    wire signal_wire_36;
    wire signal_not_4;
    wire signal_and_6;
    wire signal_mux_62;
    wire signal_mux_63;
    reg signal_reg_15;
    wire signal_wire_37;
    wire signal_mux_64;
    wire signal_wire_38;
    wire signal_not_5;
    wire signal_and_7;
    wire signal_mux_65;
    wire signal_mux_66;
    reg signal_reg_16;
    wire signal_wire_39;
    wire signal_and_8;
    wire signal_mux_67;
    wire signal_mux_68;
    wire signal_mux_69;
    reg signal_reg_17;
    wire signal_wire_40;
    wire signal_and_9;
    wire deadline;
    wire commit_0;
    wire signal_and_10;
    wire [2:0] signal_mux_70;
    wire [2:0] signal_mux_71;
    wire [2:0] signal_mux_72;
    reg [2:0] signal_reg_18;
    wire [2:0] signal_wire_41;
    wire [15:0] signal_mux_73;
    wire [15:0] signal_wire_42;
    wire [15:0] signal_mux_74;
    wire [1:0] signal_const_48;
    wire signal_eq_2;
    wire signal_and_11;
    wire [15:0] signal_mux_75;
    wire [15:0] signal_mux_76;
    reg [15:0] signal_reg_19;
    wire [15:0] signal_wire_43;
    wire [15:0] signal_mux_77;
    wire [15:0] signal_wire_44;
    wire [15:0] signal_mux_78;
    wire [1:0] signal_const_51;
    wire signal_eq_3;
    wire signal_and_12;
    wire [15:0] signal_mux_79;
    wire [15:0] signal_mux_80;
    reg [15:0] signal_reg_20;
    wire [15:0] signal_wire_45;
    wire [15:0] signal_mux_81;
    wire [15:0] signal_wire_46;
    wire [15:0] signal_mux_82;
    wire [1:0] signal_const_54;
    wire signal_eq_4;
    wire signal_and_13;
    wire [15:0] signal_mux_83;
    wire [15:0] signal_mux_84;
    reg [15:0] signal_reg_21;
    wire [15:0] signal_wire_47;
    wire [15:0] signal_mux_85;
    wire [15:0] signal_wire_48;
    wire [15:0] signal_wire_49;
    wire [15:0] signal_mux_86;
    wire [1:0] signal_const_57;
    wire [1:0] signal_wire_50;
    wire signal_eq_5;
    wire signal_wire_51;
    wire signal_and_14;
    wire [15:0] signal_mux_87;
    wire [15:0] signal_mux_88;
    reg [15:0] signal_reg_22;
    wire [15:0] signal_wire_52;
    wire [9:0] signal_const_58;
    wire [9:0] signal_wire_53;
    wire [9:0] signal_mux_89;
    wire [9:0] signal_wire_54;
    wire [9:0] signal_mux_90;
    wire [9:0] signal_mux_91;
    reg [9:0] signal_reg_23;
    wire [9:0] signal_wire_55;
    wire signal_mux_92;
    wire signal_wire_56;
    wire signal_mux_93;
    wire signal_mux_94;
    reg signal_reg_24;
    wire signal_wire_57;
    wire signal_mux_95;
    wire signal_wire_58;
    wire signal_mux_96;
    wire signal_mux_97;
    reg signal_reg_25;
    wire signal_wire_59;
    wire signal_wire_60;
    wire signal_wire_61;
    wire vdd;
    wire gnd;
    wire signal_wire_62;
    wire signal_mux_98;
    wire signal_wire_63;
    wire signal_wire_64;
    wire signal_mux_99;
    wire signal_wire_65;
    wire signal_mux_100;
    reg signal_reg_26;
    wire signal_wire_66;
    assign signal_not = ~ signal_wire_39;
    assign signal_and = deadline & signal_not;
    assign signal_const = 1'b0;
    assign signal_mux = signal_wire_62 ? signal_const : signal_mux_2;
    assign signal_wire = executed$staged$restart;
    assign signal_mux_1 = commit_0 ? signal_const : signal_wire_1;
    assign signal_mux_2 = signal_wire_64 ? signal_wire : signal_mux_1;
    assign signal_mux_3 = signal_wire_65 ? signal_mux : signal_mux_2;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg <= signal_const;
        else
            signal_reg <= signal_mux_3;
    end
    assign signal_wire_1 = signal_reg;
    assign signal_const_3 = 8'b00000000;
    assign signal_mux_4 = signal_wire_62 ? signal_const_3 : signal_mux_6;
    assign signal_wire_2 = executed$staged$oe_mask;
    assign signal_mux_5 = commit_0 ? signal_const_3 : signal_wire_3;
    assign signal_mux_6 = signal_wire_64 ? signal_wire_2 : signal_mux_5;
    assign signal_mux_7 = signal_wire_65 ? signal_mux_4 : signal_mux_6;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_1 <= signal_const_3;
        else
            signal_reg_1 <= signal_mux_7;
    end
    assign signal_wire_3 = signal_reg_1;
    assign signal_mux_8 = signal_wire_62 ? signal_const_3 : signal_mux_10;
    assign signal_wire_4 = executed$staged$oe;
    assign signal_mux_9 = commit_0 ? signal_const_3 : signal_wire_5;
    assign signal_mux_10 = signal_wire_64 ? signal_wire_4 : signal_mux_9;
    assign signal_mux_11 = signal_wire_65 ? signal_mux_8 : signal_mux_10;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_2 <= signal_const_3;
        else
            signal_reg_2 <= signal_mux_11;
    end
    assign signal_wire_5 = signal_reg_2;
    assign signal_const_9 = 16'b0000000000000000;
    assign signal_mux_12 = signal_wire_62 ? signal_const_9 : signal_mux_14;
    assign signal_wire_6 = executed$staged$mask;
    assign signal_mux_13 = commit_0 ? signal_const_9 : signal_wire_7;
    assign signal_mux_14 = signal_wire_64 ? signal_wire_6 : signal_mux_13;
    assign signal_mux_15 = signal_wire_65 ? signal_mux_12 : signal_mux_14;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_3 <= signal_const_9;
        else
            signal_reg_3 <= signal_mux_15;
    end
    assign signal_wire_7 = signal_reg_3;
    assign signal_mux_16 = signal_wire_62 ? signal_const_9 : signal_mux_18;
    assign signal_wire_8 = executed$staged$value;
    assign signal_mux_17 = commit_0 ? signal_const_9 : signal_wire_9;
    assign signal_mux_18 = signal_wire_64 ? signal_wire_8 : signal_mux_17;
    assign signal_mux_19 = signal_wire_65 ? signal_mux_16 : signal_mux_18;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_4 <= signal_const_9;
        else
            signal_reg_4 <= signal_mux_19;
    end
    assign signal_wire_9 = signal_reg_4;
    assign signal_mux_20 = signal_wire_62 ? signal_const_9 : signal_mux_22;
    assign signal_wire_10 = executed$snapshot;
    assign signal_wire_11 = pin_in;
    assign signal_mux_21 = deadline ? signal_wire_11 : signal_wire_12;
    assign signal_mux_22 = signal_wire_64 ? signal_wire_10 : signal_mux_21;
    assign signal_mux_23 = signal_wire_65 ? signal_mux_20 : signal_mux_22;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_5 <= signal_const_9;
        else
            signal_reg_5 <= signal_mux_23;
    end
    assign signal_wire_12 = signal_reg_5;
    assign signal_mux_24 = signal_wire_62 ? signal_const : signal_mux_27;
    assign signal_wire_13 = executed$ev;
    assign signal_select = signal_wire_14[7:7];
    assign signal_select_1 = signal_wire_14[6:6];
    assign signal_select_2 = signal_wire_14[5:5];
    assign signal_select_3 = signal_wire_14[4:4];
    assign signal_select_4 = signal_wire_14[3:3];
    assign signal_select_5 = signal_wire_14[2:2];
    assign signal_select_6 = signal_wire_14[1:1];
    assign signal_wire_14 = ticks_from_edge;
    assign signal_select_7 = signal_wire_14[0:0];
    always @* begin
        case (signal_wire_41)
        0:
            signal_mux_25 <= signal_select_7;
        1:
            signal_mux_25 <= signal_select_6;
        2:
            signal_mux_25 <= signal_select_5;
        3:
            signal_mux_25 <= signal_select_4;
        4:
            signal_mux_25 <= signal_select_3;
        5:
            signal_mux_25 <= signal_select_2;
        6:
            signal_mux_25 <= signal_select_1;
        default:
            signal_mux_25 <= signal_select;
        endcase
    end
    assign signal_mux_26 = deadline ? signal_mux_25 : signal_wire_15;
    assign signal_mux_27 = signal_wire_64 ? signal_wire_13 : signal_mux_26;
    assign signal_mux_28 = signal_wire_65 ? signal_mux_24 : signal_mux_27;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_6 <= signal_const;
        else
            signal_reg_6 <= signal_mux_28;
    end
    assign signal_wire_15 = signal_reg_6;
    assign signal_mux_29 = signal_wire_62 ? signal_const : signal_mux_30;
    assign signal_wire_16 = executed$overrun;
    assign signal_mux_30 = signal_wire_64 ? signal_wire_16 : signal_wire_17;
    assign signal_mux_31 = signal_wire_65 ? signal_mux_29 : signal_mux_30;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_7 <= signal_const;
        else
            signal_reg_7 <= signal_mux_31;
    end
    assign signal_wire_17 = signal_reg_7;
    assign signal_const_21 = 1'b1;
    assign signal_mux_32 = signal_wire_62 ? vdd : signal_mux_36;
    assign signal_wire_18 = executed$fresh;
    assign signal_mux_33 = signal_wire_62 ? signal_const : signal_mux_34;
    assign signal_wire_19 = executed$relaxed;
    assign signal_not_1 = ~ deadline;
    assign signal_and_1 = signal_wire_20 & signal_not_1;
    assign signal_mux_34 = signal_wire_64 ? signal_wire_19 : signal_and_1;
    assign signal_mux_35 = signal_wire_65 ? signal_mux_33 : signal_mux_34;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_8 <= signal_const;
        else
            signal_reg_8 <= signal_mux_35;
    end
    assign signal_wire_20 = signal_reg_8;
    assign signal_not_2 = ~ signal_wire_39;
    assign signal_and_2 = deadline & signal_not_2;
    assign signal_and_3 = signal_and_2 & signal_wire_20;
    assign signal_or = signal_wire_21 | signal_and_3;
    assign signal_mux_36 = signal_wire_64 ? signal_wire_18 : signal_or;
    assign signal_mux_37 = signal_wire_65 ? signal_mux_32 : signal_mux_36;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_9 <= signal_const_21;
        else
            signal_reg_9 <= signal_mux_37;
    end
    assign signal_wire_21 = signal_reg_9;
    assign signal_const_24 = 3'b000;
    assign signal_wire_22 = clock_base;
    assign signal_mux_38 = signal_wire_62 ? signal_wire_22 : signal_mux_71;
    assign signal_wire_23 = executed$clock;
    assign signal_mux_39 = signal_wire_62 ? signal_const_24 : signal_mux_41;
    assign signal_wire_24 = executed$staged$clock;
    assign signal_mux_40 = commit_0 ? signal_const_24 : signal_wire_25;
    assign signal_mux_41 = signal_wire_64 ? signal_wire_24 : signal_mux_40;
    assign signal_mux_42 = signal_wire_65 ? signal_mux_39 : signal_mux_41;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_10 <= signal_const_24;
        else
            signal_reg_10 <= signal_mux_42;
    end
    assign signal_wire_25 = signal_reg_10;
    assign signal_mux_43 = signal_wire_62 ? signal_const : signal_mux_45;
    assign signal_wire_26 = executed$staged$clock_valid;
    assign signal_mux_44 = commit_0 ? signal_const : signal_wire_27;
    assign signal_mux_45 = signal_wire_64 ? signal_wire_26 : signal_mux_44;
    assign signal_mux_46 = signal_wire_65 ? signal_mux_43 : signal_mux_45;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_11 <= signal_const;
        else
            signal_reg_11 <= signal_mux_46;
    end
    assign signal_wire_27 = signal_reg_11;
    assign signal_mux_47 = signal_wire_62 ? signal_const_9 : signal_mux_52;
    assign signal_wire_28 = executed$target;
    assign signal_mux_48 = signal_wire_62 ? signal_const_9 : signal_mux_49;
    assign signal_wire_29 = executed$next_dur;
    assign signal_mux_49 = signal_wire_64 ? signal_wire_29 : signal_wire_30;
    assign signal_mux_50 = signal_wire_65 ? signal_mux_48 : signal_mux_49;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_12 <= signal_const_9;
        else
            signal_reg_12 <= signal_mux_50;
    end
    assign signal_wire_30 = signal_reg_12;
    assign signal_and_4 = commit_0 & signal_wire_37;
    assign signal_mux_51 = signal_and_4 ? signal_wire_30 : signal_wire_31;
    assign signal_mux_52 = signal_wire_64 ? signal_wire_28 : signal_mux_51;
    assign signal_mux_53 = signal_wire_65 ? signal_mux_47 : signal_mux_52;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_13 <= signal_const_9;
        else
            signal_reg_13 <= signal_mux_53;
    end
    assign signal_wire_31 = signal_reg_13;
    assign signal_const_35 = 16'b0000000000000001;
    assign signal_mux_54 = signal_wire_62 ? signal_const_9 : signal_mux_57;
    assign signal_wire_32 = executed$elapsed;
    assign signal_const_39 = 16'b1111111111111111;
    assign signal_eq = signal_wire_33 == signal_const_39;
    assign signal_not_3 = ~ signal_eq;
    assign signal_or_1 = signal_wire_40 | signal_not_3;
    assign signal_and_5 = tick & signal_or_1;
    assign signal_mux_55 = signal_and_5 ? signal_add : signal_wire_33;
    assign signal_mux_56 = deadline ? signal_const_9 : signal_mux_55;
    assign signal_mux_57 = signal_wire_64 ? signal_wire_32 : signal_mux_56;
    assign signal_mux_58 = signal_wire_65 ? signal_mux_54 : signal_mux_57;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_14 <= signal_const_9;
        else
            signal_reg_14 <= signal_mux_58;
    end
    assign signal_wire_33 = signal_reg_14;
    assign signal_add = signal_wire_33 + signal_const_35;
    assign signal_eq_1 = signal_add == signal_wire_31;
    assign signal_select_8 = signal_wire_34[7:7];
    assign signal_select_9 = signal_wire_34[6:6];
    assign signal_select_10 = signal_wire_34[5:5];
    assign signal_select_11 = signal_wire_34[4:4];
    assign signal_select_12 = signal_wire_34[3:3];
    assign signal_select_13 = signal_wire_34[2:2];
    assign signal_select_14 = signal_wire_34[1:1];
    assign signal_wire_34 = ticks;
    assign signal_select_15 = signal_wire_34[0:0];
    always @* begin
        case (signal_wire_41)
        0:
            signal_mux_59 <= signal_select_15;
        1:
            signal_mux_59 <= signal_select_14;
        2:
            signal_mux_59 <= signal_select_13;
        3:
            signal_mux_59 <= signal_select_12;
        4:
            signal_mux_59 <= signal_select_11;
        5:
            signal_mux_59 <= signal_select_10;
        6:
            signal_mux_59 <= signal_select_9;
        default:
            signal_mux_59 <= signal_select_8;
        endcase
    end
    assign tick = signal_wire_66 & signal_mux_59;
    assign signal_mux_60 = signal_wire_62 ? signal_const : signal_mux_68;
    assign signal_wire_35 = executed$armed;
    assign signal_mux_61 = signal_wire_62 ? signal_const : signal_mux_62;
    assign signal_wire_36 = executed$next_valid;
    assign signal_not_4 = ~ commit_0;
    assign signal_and_6 = signal_wire_37 & signal_not_4;
    assign signal_mux_62 = signal_wire_64 ? signal_wire_36 : signal_and_6;
    assign signal_mux_63 = signal_wire_65 ? signal_mux_61 : signal_mux_62;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_15 <= signal_const;
        else
            signal_reg_15 <= signal_mux_63;
    end
    assign signal_wire_37 = signal_reg_15;
    assign signal_mux_64 = signal_wire_62 ? signal_const : signal_mux_65;
    assign signal_wire_38 = executed$sealed;
    assign signal_not_5 = ~ deadline;
    assign signal_and_7 = signal_wire_39 & signal_not_5;
    assign signal_mux_65 = signal_wire_64 ? signal_wire_38 : signal_and_7;
    assign signal_mux_66 = signal_wire_65 ? signal_mux_64 : signal_mux_65;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_16 <= signal_const;
        else
            signal_reg_16 <= signal_mux_66;
    end
    assign signal_wire_39 = signal_reg_16;
    assign signal_and_8 = signal_wire_39 & signal_wire_37;
    assign signal_mux_67 = deadline ? signal_and_8 : signal_wire_40;
    assign signal_mux_68 = signal_wire_64 ? signal_wire_35 : signal_mux_67;
    assign signal_mux_69 = signal_wire_65 ? signal_mux_60 : signal_mux_68;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_17 <= signal_const;
        else
            signal_reg_17 <= signal_mux_69;
    end
    assign signal_wire_40 = signal_reg_17;
    assign signal_and_9 = signal_wire_40 & tick;
    assign deadline = signal_and_9 & signal_eq_1;
    assign commit_0 = deadline & signal_wire_39;
    assign signal_and_10 = commit_0 & signal_wire_27;
    assign signal_mux_70 = signal_and_10 ? signal_wire_25 : signal_wire_41;
    assign signal_mux_71 = signal_wire_64 ? signal_wire_23 : signal_mux_70;
    assign signal_mux_72 = signal_wire_65 ? signal_mux_38 : signal_mux_71;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_18 <= signal_const_24;
        else
            signal_reg_18 <= signal_mux_72;
    end
    assign signal_wire_41 = signal_reg_18;
    assign signal_mux_73 = signal_wire_62 ? signal_const_9 : signal_mux_75;
    assign signal_wire_42 = executed$regs_3;
    assign signal_mux_74 = signal_wire_64 ? signal_wire_42 : signal_wire_43;
    assign signal_const_48 = 2'b11;
    assign signal_eq_2 = signal_wire_50 == signal_const_48;
    assign signal_and_11 = signal_wire_51 & signal_eq_2;
    assign signal_mux_75 = signal_and_11 ? signal_wire_48 : signal_mux_74;
    assign signal_mux_76 = signal_wire_65 ? signal_mux_73 : signal_mux_75;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_19 <= signal_const_9;
        else
            signal_reg_19 <= signal_mux_76;
    end
    assign signal_wire_43 = signal_reg_19;
    assign signal_mux_77 = signal_wire_62 ? signal_const_9 : signal_mux_79;
    assign signal_wire_44 = executed$regs_2;
    assign signal_mux_78 = signal_wire_64 ? signal_wire_44 : signal_wire_45;
    assign signal_const_51 = 2'b10;
    assign signal_eq_3 = signal_wire_50 == signal_const_51;
    assign signal_and_12 = signal_wire_51 & signal_eq_3;
    assign signal_mux_79 = signal_and_12 ? signal_wire_48 : signal_mux_78;
    assign signal_mux_80 = signal_wire_65 ? signal_mux_77 : signal_mux_79;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_20 <= signal_const_9;
        else
            signal_reg_20 <= signal_mux_80;
    end
    assign signal_wire_45 = signal_reg_20;
    assign signal_mux_81 = signal_wire_62 ? signal_const_9 : signal_mux_83;
    assign signal_wire_46 = executed$regs_1;
    assign signal_mux_82 = signal_wire_64 ? signal_wire_46 : signal_wire_47;
    assign signal_const_54 = 2'b01;
    assign signal_eq_4 = signal_wire_50 == signal_const_54;
    assign signal_and_13 = signal_wire_51 & signal_eq_4;
    assign signal_mux_83 = signal_and_13 ? signal_wire_48 : signal_mux_82;
    assign signal_mux_84 = signal_wire_65 ? signal_mux_81 : signal_mux_83;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_21 <= signal_const_9;
        else
            signal_reg_21 <= signal_mux_84;
    end
    assign signal_wire_47 = signal_reg_21;
    assign signal_mux_85 = signal_wire_62 ? signal_const_9 : signal_mux_87;
    assign signal_wire_48 = load_data;
    assign signal_wire_49 = executed$regs_0;
    assign signal_mux_86 = signal_wire_64 ? signal_wire_49 : signal_wire_52;
    assign signal_const_57 = 2'b00;
    assign signal_wire_50 = load_reg;
    assign signal_eq_5 = signal_wire_50 == signal_const_57;
    assign signal_wire_51 = load;
    assign signal_and_14 = signal_wire_51 & signal_eq_5;
    assign signal_mux_87 = signal_and_14 ? signal_wire_48 : signal_mux_86;
    assign signal_mux_88 = signal_wire_65 ? signal_mux_85 : signal_mux_87;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_22 <= signal_const_9;
        else
            signal_reg_22 <= signal_mux_88;
    end
    assign signal_wire_52 = signal_reg_22;
    assign signal_const_58 = 10'b0000000000;
    assign signal_wire_53 = ctrl_pc;
    assign signal_mux_89 = signal_wire_62 ? signal_wire_53 : signal_mux_90;
    assign signal_wire_54 = executed$pc;
    assign signal_mux_90 = signal_wire_64 ? signal_wire_54 : signal_wire_55;
    assign signal_mux_91 = signal_wire_65 ? signal_mux_89 : signal_mux_90;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_23 <= signal_const_58;
        else
            signal_reg_23 <= signal_mux_91;
    end
    assign signal_wire_55 = signal_reg_23;
    assign signal_mux_92 = signal_wire_62 ? signal_const : signal_mux_93;
    assign signal_wire_56 = executed$fault;
    assign signal_mux_93 = signal_wire_64 ? signal_wire_56 : signal_wire_57;
    assign signal_mux_94 = signal_wire_65 ? signal_mux_92 : signal_mux_93;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_24 <= signal_const;
        else
            signal_reg_24 <= signal_mux_94;
    end
    assign signal_wire_57 = signal_reg_24;
    assign signal_mux_95 = signal_wire_62 ? signal_const : signal_mux_96;
    assign signal_wire_58 = executed$halted;
    assign signal_mux_96 = signal_wire_64 ? signal_wire_58 : signal_wire_59;
    assign signal_mux_97 = signal_wire_65 ? signal_mux_95 : signal_mux_96;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_25 <= signal_const;
        else
            signal_reg_25 <= signal_mux_97;
    end
    assign signal_wire_59 = signal_reg_25;
    assign signal_wire_60 = reset;
    assign signal_wire_61 = clock;
    assign vdd = 1'b1;
    assign gnd = 1'b0;
    assign signal_wire_62 = ctrl_run;
    assign signal_mux_98 = signal_wire_62 ? vdd : gnd;
    assign signal_wire_63 = executed$enabled;
    assign signal_wire_64 = execute;
    assign signal_mux_99 = signal_wire_64 ? signal_wire_63 : signal_wire_66;
    assign signal_wire_65 = ctrl_write;
    assign signal_mux_100 = signal_wire_65 ? signal_mux_98 : signal_mux_99;
    always @(posedge signal_wire_61 or posedge signal_wire_60) begin
        if (signal_wire_60)
            signal_reg_26 <= signal_const;
        else
            signal_reg_26 <= signal_mux_100;
    end
    assign signal_wire_66 = signal_reg_26;
    assign state$enabled = signal_wire_66;
    assign state$halted = signal_wire_59;
    assign state$fault = signal_wire_57;
    assign state$pc = signal_wire_55;
    assign state$regs_0 = signal_wire_52;
    assign state$regs_1 = signal_wire_47;
    assign state$regs_2 = signal_wire_45;
    assign state$regs_3 = signal_wire_43;
    assign state$clock = signal_wire_41;
    assign state$elapsed = signal_wire_33;
    assign state$target = signal_wire_31;
    assign state$armed = signal_wire_40;
    assign state$sealed = signal_wire_39;
    assign state$next_valid = signal_wire_37;
    assign state$next_dur = signal_wire_30;
    assign state$fresh = signal_wire_21;
    assign state$relaxed = signal_wire_20;
    assign state$overrun = signal_wire_17;
    assign state$ev = signal_wire_15;
    assign state$snapshot = signal_wire_12;
    assign state$staged$value = signal_wire_9;
    assign state$staged$mask = signal_wire_7;
    assign state$staged$oe = signal_wire_5;
    assign state$staged$oe_mask = signal_wire_3;
    assign state$staged$clock_valid = signal_wire_27;
    assign state$staged$clock = signal_wire_25;
    assign state$staged$restart = signal_wire_1;
    assign after_deadline$enabled = signal_wire_66;
    assign after_deadline$halted = signal_wire_59;
    assign after_deadline$fault = signal_wire_57;
    assign after_deadline$pc = signal_wire_55;
    assign after_deadline$regs_0 = signal_wire_52;
    assign after_deadline$regs_1 = signal_wire_47;
    assign after_deadline$regs_2 = signal_wire_45;
    assign after_deadline$regs_3 = signal_wire_43;
    assign after_deadline$clock = signal_mux_70;
    assign after_deadline$elapsed = signal_mux_56;
    assign after_deadline$target = signal_mux_51;
    assign after_deadline$armed = signal_mux_67;
    assign after_deadline$sealed = signal_and_7;
    assign after_deadline$next_valid = signal_and_6;
    assign after_deadline$next_dur = signal_wire_30;
    assign after_deadline$fresh = signal_or;
    assign after_deadline$relaxed = signal_and_1;
    assign after_deadline$overrun = signal_wire_17;
    assign after_deadline$ev = signal_mux_26;
    assign after_deadline$snapshot = signal_mux_21;
    assign after_deadline$staged$value = signal_mux_17;
    assign after_deadline$staged$mask = signal_mux_13;
    assign after_deadline$staged$oe = signal_mux_9;
    assign after_deadline$staged$oe_mask = signal_mux_5;
    assign after_deadline$staged$clock_valid = signal_mux_44;
    assign after_deadline$staged$clock = signal_mux_40;
    assign after_deadline$staged$restart = signal_mux_1;
    assign commit = commit_0;
    assign deadline_now = signal_and;

endmodule
module execute (
    th$enabled,
    th$halted,
    th$fault,
    th$pc,
    th$regs_0,
    th$regs_1,
    th$regs_2,
    th$regs_3,
    th$clock,
    th$elapsed,
    th$target,
    th$armed,
    th$sealed,
    th$next_valid,
    th$next_dur,
    th$fresh,
    th$relaxed,
    th$overrun,
    th$ev,
    th$snapshot,
    th$staged$value,
    th$staged$mask,
    th$staged$oe,
    th$staged$oe_mask,
    th$staged$clock_valid,
    th$staged$clock,
    th$staged$restart,
    instr,
    pin_in,
    pin_out,
    pin_oe,
    open_drain,
    cfg_rdata,
    cfg_busy,
    program_busy,
    deadline_now,
    pin_base,
    clock_base,
    pull_data,
    pull_empty,
    push_full,
    next$enabled,
    next$halted,
    next$fault,
    next$pc,
    next$regs_0,
    next$regs_1,
    next$regs_2,
    next$regs_3,
    next$clock,
    next$elapsed,
    next$target,
    next$armed,
    next$sealed,
    next$next_valid,
    next$next_dur,
    next$fresh,
    next$relaxed,
    next$overrun,
    next$ev,
    next$snapshot,
    next$staged$value,
    next$staged$mask,
    next$staged$oe,
    next$staged$oe_mask,
    next$staged$clock_valid,
    next$staged$clock,
    next$staged$restart,
    commit,
    committed$value,
    committed$mask,
    committed$oe,
    committed$oe_mask,
    committed$clock_valid,
    committed$clock,
    committed$restart,
    cfg_addr,
    cfg_write,
    cfg_wdata,
    push,
    push_data,
    pull,
    uses_memory,
    memory_store,
    memory_cell,
    memory_reg,
    thread_ctrl,
    thread_offset,
    thread_run,
    thread_pc,
    serial,
    serial_from_out,
    serial_bit
);

    input th$enabled;
    input th$halted;
    input th$fault;
    input [9:0] th$pc;
    input [15:0] th$regs_0;
    input [15:0] th$regs_1;
    input [15:0] th$regs_2;
    input [15:0] th$regs_3;
    input [2:0] th$clock;
    input [15:0] th$elapsed;
    input [15:0] th$target;
    input th$armed;
    input th$sealed;
    input th$next_valid;
    input [15:0] th$next_dur;
    input th$fresh;
    input th$relaxed;
    input th$overrun;
    input th$ev;
    input [15:0] th$snapshot;
    input [15:0] th$staged$value;
    input [15:0] th$staged$mask;
    input [7:0] th$staged$oe;
    input [7:0] th$staged$oe_mask;
    input th$staged$clock_valid;
    input [2:0] th$staged$clock;
    input th$staged$restart;
    input [31:0] instr;
    input [15:0] pin_in;
    input [15:0] pin_out;
    input [7:0] pin_oe;
    input [7:0] open_drain;
    input [15:0] cfg_rdata;
    input cfg_busy;
    input program_busy;
    input deadline_now;
    input [3:0] pin_base;
    input [2:0] clock_base;
    input [15:0] pull_data;
    input pull_empty;
    input push_full;
    output next$enabled;
    output next$halted;
    output next$fault;
    output [9:0] next$pc;
    output [15:0] next$regs_0;
    output [15:0] next$regs_1;
    output [15:0] next$regs_2;
    output [15:0] next$regs_3;
    output [2:0] next$clock;
    output [15:0] next$elapsed;
    output [15:0] next$target;
    output next$armed;
    output next$sealed;
    output next$next_valid;
    output [15:0] next$next_dur;
    output next$fresh;
    output next$relaxed;
    output next$overrun;
    output next$ev;
    output [15:0] next$snapshot;
    output [15:0] next$staged$value;
    output [15:0] next$staged$mask;
    output [7:0] next$staged$oe;
    output [7:0] next$staged$oe_mask;
    output next$staged$clock_valid;
    output [2:0] next$staged$clock;
    output next$staged$restart;
    output commit;
    output [15:0] committed$value;
    output [15:0] committed$mask;
    output [7:0] committed$oe;
    output [7:0] committed$oe_mask;
    output committed$clock_valid;
    output [2:0] committed$clock;
    output committed$restart;
    output [7:0] cfg_addr;
    output cfg_write;
    output [15:0] cfg_wdata;
    output push;
    output [15:0] push_data;
    output pull;
    output uses_memory;
    output memory_store;
    output [8:0] memory_cell;
    output [1:0] memory_reg;
    output thread_ctrl;
    output [2:0] thread_offset;
    output thread_run;
    output [9:0] thread_pc;
    output serial;
    output serial_from_out;
    output serial_bit;

    wire signal_select;
    wire signal_select_1;
    wire signal_mux;
    wire signal_or;
    wire signal_and;
    wire [9:0] signal_select_2;
    wire signal_select_3;
    wire [2:0] signal_select_4;
    wire signal_and_1;
    wire [8:0] signal_select_5;
    wire signal_and_2;
    wire signal_and_3;
    wire signal_and_4;
    wire [1:0] signal_select_6;
    wire [2:0] signal_select_7;
    wire [2:0] signal_add;
    wire [2:0] signal_select_8;
    wire [7:0] signal_cat;
    wire [2:0] signal_select_9;
    wire [2:0] signal_add_1;
    wire [4:0] signal_select_10;
    wire [7:0] signal_cat_1;
    wire [4:0] signal_const;
    wire [4:0] signal_select_11;
    wire signal_eq;
    wire [7:0] signal_mux_1;
    wire [2:0] signal_const_1;
    wire [7:0] signal_select_12;
    wire [2:0] signal_select_13;
    wire signal_eq_1;
    wire [7:0] cfg_addr_0;
    wire signal_mux_2;
    wire [2:0] signal_mux_3;
    wire signal_mux_4;
    wire [7:0] signal_mux_5;
    wire [7:0] signal_mux_6;
    wire [15:0] signal_mux_7;
    wire [15:0] signal_mux_8;
    wire signal_or_1;
    wire signal_not;
    wire signal_not_1;
    wire signal_and_5;
    wire signal_and_6;
    wire signal_const_2;
    wire signal_select_14;
    wire signal_wire;
    wire signal_mux_9;
    wire signal_mux_10;
    wire signal_mux_11;
    wire signal_mux_12;
    wire signal_mux_13;
    wire [2:0] signal_mux_14;
    wire [2:0] signal_mux_15;
    wire [2:0] signal_mux_16;
    wire signal_mux_17;
    wire signal_mux_18;
    wire signal_mux_19;
    wire [7:0] signal_const_6;
    wire [7:0] signal_mux_20;
    wire [7:0] signal_mux_21;
    wire [7:0] signal_mux_22;
    wire signal_not_2;
    wire signal_select_15;
    wire signal_and_7;
    wire signal_or_2;
    wire signal_not_3;
    wire signal_select_16;
    wire signal_and_8;
    wire signal_or_3;
    wire signal_not_4;
    wire signal_select_17;
    wire signal_and_9;
    wire signal_or_4;
    wire signal_not_5;
    wire signal_select_18;
    wire signal_and_10;
    wire signal_or_5;
    wire signal_not_6;
    wire signal_select_19;
    wire signal_and_11;
    wire signal_or_6;
    wire signal_not_7;
    wire signal_select_20;
    wire signal_and_12;
    wire signal_or_7;
    wire signal_not_8;
    wire signal_select_21;
    wire signal_and_13;
    wire signal_or_8;
    wire signal_not_9;
    wire signal_select_22;
    wire signal_and_14;
    wire signal_or_9;
    wire [7:0] signal_cat_2;
    wire [7:0] signal_mux_23;
    wire [7:0] signal_mux_24;
    wire [7:0] signal_mux_25;
    wire [7:0] signal_mux_26;
    wire [15:0] signal_const_9;
    wire [15:0] signal_mux_27;
    wire [15:0] signal_mux_28;
    wire [15:0] signal_mux_29;
    wire signal_not_10;
    wire signal_select_23;
    wire signal_and_15;
    wire signal_or_10;
    wire signal_not_11;
    wire signal_select_24;
    wire signal_and_16;
    wire signal_or_11;
    wire signal_not_12;
    wire signal_select_25;
    wire signal_and_17;
    wire signal_or_12;
    wire signal_not_13;
    wire signal_select_26;
    wire signal_and_18;
    wire signal_or_13;
    wire signal_not_14;
    wire signal_select_27;
    wire signal_and_19;
    wire signal_or_14;
    wire signal_not_15;
    wire signal_select_28;
    wire signal_and_20;
    wire signal_or_15;
    wire signal_not_16;
    wire signal_select_29;
    wire signal_and_21;
    wire signal_or_16;
    wire signal_not_17;
    wire signal_select_30;
    wire signal_and_22;
    wire signal_or_17;
    wire signal_not_18;
    wire signal_select_31;
    wire signal_and_23;
    wire signal_or_18;
    wire signal_not_19;
    wire signal_select_32;
    wire signal_and_24;
    wire signal_or_19;
    wire signal_not_20;
    wire signal_select_33;
    wire signal_and_25;
    wire signal_or_20;
    wire signal_not_21;
    wire signal_select_34;
    wire signal_and_26;
    wire signal_or_21;
    wire signal_not_22;
    wire signal_select_35;
    wire signal_and_27;
    wire signal_or_22;
    wire signal_not_23;
    wire signal_select_36;
    wire signal_and_28;
    wire signal_or_23;
    wire signal_not_24;
    wire signal_select_37;
    wire signal_and_29;
    wire signal_or_24;
    wire signal_not_25;
    wire signal_select_38;
    wire signal_and_30;
    wire signal_or_25;
    wire [15:0] signal_cat_3;
    wire [15:0] signal_mux_30;
    wire [15:0] signal_mux_31;
    wire [15:0] signal_mux_32;
    wire [15:0] signal_mux_33;
    wire signal_and_31;
    wire [15:0] signal_mux_34;
    wire [15:0] signal_mux_35;
    wire [15:0] signal_mux_36;
    wire signal_and_32;
    wire signal_not_26;
    wire signal_and_33;
    wire signal_mux_37;
    wire signal_mux_38;
    wire signal_not_27;
    wire signal_and_34;
    wire signal_select_39;
    wire signal_or_26;
    wire signal_select_40;
    wire signal_or_27;
    wire signal_or_28;
    wire signal_and_35;
    wire signal_select_41;
    wire signal_or_29;
    wire signal_select_42;
    wire signal_or_30;
    wire signal_or_31;
    wire signal_and_36;
    wire signal_select_43;
    wire signal_or_32;
    wire signal_select_44;
    wire signal_or_33;
    wire signal_or_34;
    wire signal_and_37;
    wire signal_select_45;
    wire signal_or_35;
    wire signal_select_46;
    wire signal_or_36;
    wire signal_or_37;
    wire signal_and_38;
    wire signal_select_47;
    wire signal_or_38;
    wire signal_select_48;
    wire signal_or_39;
    wire signal_or_40;
    wire signal_and_39;
    wire signal_select_49;
    wire signal_or_41;
    wire signal_select_50;
    wire signal_or_42;
    wire signal_or_43;
    wire signal_and_40;
    wire signal_select_51;
    wire signal_or_44;
    wire signal_select_52;
    wire signal_or_45;
    wire signal_or_46;
    wire signal_and_41;
    wire [1:0] signal_const_15;
    wire signal_eq_2;
    wire signal_and_42;
    wire [15:0] signal_mux_39;
    wire signal_select_53;
    wire signal_or_47;
    wire signal_select_54;
    wire signal_or_48;
    wire signal_or_49;
    wire [7:0] signal_cat_4;
    wire [7:0] signal_mux_40;
    wire signal_eq_3;
    wire signal_not_28;
    wire signal_not_29;
    wire signal_select_55;
    wire signal_and_43;
    wire signal_select_56;
    wire signal_or_50;
    wire signal_and_44;
    wire signal_select_57;
    wire signal_select_58;
    wire signal_select_59;
    wire signal_mux_41;
    wire signal_not_30;
    wire signal_select_60;
    wire signal_select_61;
    wire signal_select_62;
    wire signal_mux_42;
    wire signal_select_63;
    wire signal_mux_43;
    wire signal_select_64;
    wire signal_and_45;
    wire signal_select_65;
    wire signal_or_51;
    wire signal_or_52;
    wire signal_select_66;
    wire signal_or_53;
    wire signal_not_31;
    wire signal_not_32;
    wire signal_select_67;
    wire signal_and_46;
    wire signal_select_68;
    wire signal_or_54;
    wire signal_and_47;
    wire signal_select_69;
    wire signal_select_70;
    wire signal_select_71;
    wire signal_mux_44;
    wire signal_not_33;
    wire signal_select_72;
    wire signal_select_73;
    wire signal_select_74;
    wire signal_mux_45;
    wire signal_select_75;
    wire signal_mux_46;
    wire signal_select_76;
    wire signal_and_48;
    wire signal_select_77;
    wire signal_or_55;
    wire signal_or_56;
    wire signal_select_78;
    wire signal_or_57;
    wire signal_not_34;
    wire signal_not_35;
    wire signal_select_79;
    wire signal_and_49;
    wire signal_select_80;
    wire signal_or_58;
    wire signal_and_50;
    wire signal_select_81;
    wire signal_select_82;
    wire signal_select_83;
    wire signal_mux_47;
    wire signal_not_36;
    wire signal_select_84;
    wire signal_select_85;
    wire signal_select_86;
    wire signal_mux_48;
    wire signal_select_87;
    wire signal_mux_49;
    wire signal_select_88;
    wire signal_and_51;
    wire signal_select_89;
    wire signal_or_59;
    wire signal_or_60;
    wire signal_select_90;
    wire signal_or_61;
    wire signal_not_37;
    wire signal_not_38;
    wire signal_select_91;
    wire signal_and_52;
    wire signal_select_92;
    wire signal_or_62;
    wire signal_and_53;
    wire signal_select_93;
    wire signal_select_94;
    wire signal_select_95;
    wire signal_mux_50;
    wire signal_not_39;
    wire signal_select_96;
    wire signal_select_97;
    wire signal_select_98;
    wire signal_mux_51;
    wire signal_select_99;
    wire signal_mux_52;
    wire signal_select_100;
    wire signal_and_54;
    wire signal_select_101;
    wire signal_or_63;
    wire signal_or_64;
    wire signal_select_102;
    wire signal_or_65;
    wire signal_not_40;
    wire signal_not_41;
    wire signal_select_103;
    wire signal_and_55;
    wire signal_select_104;
    wire signal_or_66;
    wire signal_and_56;
    wire signal_select_105;
    wire signal_select_106;
    wire signal_select_107;
    wire signal_mux_53;
    wire signal_not_42;
    wire signal_select_108;
    wire signal_select_109;
    wire signal_select_110;
    wire signal_mux_54;
    wire signal_select_111;
    wire signal_mux_55;
    wire signal_select_112;
    wire signal_and_57;
    wire signal_select_113;
    wire signal_or_67;
    wire signal_or_68;
    wire signal_select_114;
    wire signal_or_69;
    wire signal_not_43;
    wire signal_not_44;
    wire signal_select_115;
    wire signal_and_58;
    wire signal_select_116;
    wire signal_or_70;
    wire signal_and_59;
    wire signal_select_117;
    wire signal_select_118;
    wire signal_select_119;
    wire signal_mux_56;
    wire signal_not_45;
    wire signal_select_120;
    wire signal_select_121;
    wire signal_select_122;
    wire signal_mux_57;
    wire signal_select_123;
    wire signal_mux_58;
    wire signal_select_124;
    wire signal_and_60;
    wire signal_select_125;
    wire signal_or_71;
    wire signal_or_72;
    wire signal_select_126;
    wire signal_or_73;
    wire signal_not_46;
    wire signal_not_47;
    wire signal_select_127;
    wire signal_and_61;
    wire signal_select_128;
    wire signal_or_74;
    wire signal_and_62;
    wire signal_select_129;
    wire signal_select_130;
    wire signal_select_131;
    wire signal_mux_59;
    wire signal_not_48;
    wire signal_select_132;
    wire signal_select_133;
    wire signal_select_134;
    wire signal_mux_60;
    wire signal_select_135;
    wire signal_mux_61;
    wire signal_select_136;
    wire signal_and_63;
    wire signal_select_137;
    wire signal_or_75;
    wire signal_or_76;
    wire signal_select_138;
    wire signal_or_77;
    wire signal_not_49;
    wire signal_not_50;
    wire signal_select_139;
    wire signal_and_64;
    wire signal_select_140;
    wire signal_or_78;
    wire signal_and_65;
    wire [7:0] signal_wire_1;
    wire signal_select_141;
    wire [7:0] signal_wire_2;
    wire signal_select_142;
    wire [7:0] signal_wire_3;
    wire signal_select_143;
    wire signal_mux_62;
    wire signal_not_51;
    wire signal_select_144;
    wire signal_select_145;
    wire signal_select_146;
    wire signal_mux_63;
    wire [7:0] signal_wire_4;
    wire signal_select_147;
    wire signal_mux_64;
    wire signal_select_148;
    wire signal_and_66;
    wire signal_select_149;
    wire signal_or_79;
    wire signal_or_80;
    wire signal_select_150;
    wire signal_or_81;
    wire signal_not_52;
    wire signal_select_151;
    wire signal_and_67;
    wire signal_select_152;
    wire signal_or_82;
    wire signal_select_153;
    wire signal_select_154;
    wire signal_select_155;
    wire signal_mux_65;
    wire signal_select_156;
    wire signal_and_68;
    wire signal_select_157;
    wire signal_or_83;
    wire signal_or_84;
    wire signal_select_158;
    wire signal_or_85;
    wire signal_not_53;
    wire signal_select_159;
    wire signal_and_69;
    wire signal_select_160;
    wire signal_or_86;
    wire signal_select_161;
    wire signal_select_162;
    wire signal_select_163;
    wire signal_mux_66;
    wire signal_select_164;
    wire signal_and_70;
    wire signal_select_165;
    wire signal_or_87;
    wire signal_or_88;
    wire signal_select_166;
    wire signal_or_89;
    wire signal_not_54;
    wire signal_select_167;
    wire signal_and_71;
    wire signal_select_168;
    wire signal_or_90;
    wire signal_select_169;
    wire signal_select_170;
    wire signal_select_171;
    wire signal_mux_67;
    wire signal_select_172;
    wire signal_and_72;
    wire signal_select_173;
    wire signal_or_91;
    wire signal_or_92;
    wire signal_select_174;
    wire signal_or_93;
    wire signal_not_55;
    wire signal_select_175;
    wire signal_and_73;
    wire signal_select_176;
    wire signal_or_94;
    wire signal_select_177;
    wire signal_select_178;
    wire signal_select_179;
    wire signal_mux_68;
    wire signal_select_180;
    wire signal_and_74;
    wire signal_select_181;
    wire signal_or_95;
    wire signal_or_96;
    wire signal_select_182;
    wire signal_or_97;
    wire signal_not_56;
    wire signal_select_183;
    wire signal_and_75;
    wire signal_select_184;
    wire signal_or_98;
    wire signal_select_185;
    wire signal_select_186;
    wire signal_select_187;
    wire signal_mux_69;
    wire signal_select_188;
    wire signal_and_76;
    wire signal_select_189;
    wire signal_or_99;
    wire signal_or_100;
    wire signal_select_190;
    wire signal_or_101;
    wire signal_not_57;
    wire signal_select_191;
    wire signal_and_77;
    wire signal_select_192;
    wire signal_or_102;
    wire signal_select_193;
    wire signal_select_194;
    wire signal_select_195;
    wire signal_mux_70;
    wire signal_select_196;
    wire signal_and_78;
    wire signal_select_197;
    wire signal_or_103;
    wire signal_or_104;
    wire signal_select_198;
    wire signal_or_105;
    wire signal_not_58;
    wire signal_select_199;
    wire signal_and_79;
    wire signal_select_200;
    wire signal_or_106;
    wire signal_select_201;
    wire signal_select_202;
    wire signal_select_203;
    wire signal_mux_71;
    wire signal_select_204;
    wire signal_and_80;
    wire signal_select_205;
    wire signal_or_107;
    wire signal_or_108;
    wire signal_select_206;
    wire signal_or_109;
    wire signal_not_59;
    wire signal_select_207;
    wire signal_and_81;
    wire [15:0] signal_and_82;
    wire [1:0] signal_const_19;
    wire signal_eq_4;
    wire signal_and_83;
    wire [15:0] signal_mux_72;
    wire [15:0] signal_or_110;
    wire signal_select_208;
    wire signal_or_111;
    wire [15:0] signal_wire_5;
    wire signal_select_209;
    wire [15:0] signal_wire_6;
    wire signal_select_210;
    wire signal_select_211;
    wire signal_mux_73;
    wire [1:0] signal_const_21;
    wire signal_eq_5;
    wire signal_and_84;
    wire [15:0] signal_mux_74;
    wire signal_select_212;
    wire signal_and_85;
    wire [7:0] signal_select_213;
    wire [7:0] signal_select_214;
    wire [15:0] signal_cat_5;
    wire [3:0] signal_select_215;
    wire [11:0] signal_select_216;
    wire [15:0] signal_cat_6;
    wire [1:0] signal_select_217;
    wire [13:0] signal_select_218;
    wire [15:0] signal_cat_7;
    wire signal_select_219;
    wire [14:0] signal_select_220;
    wire [15:0] signal_cat_8;
    wire [7:0] signal_select_221;
    wire [15:0] signal_cat_9;
    wire [11:0] signal_select_222;
    wire [3:0] signal_const_23;
    wire [15:0] signal_cat_10;
    wire [13:0] signal_select_223;
    wire [1:0] signal_const_24;
    wire [15:0] signal_cat_11;
    wire [14:0] signal_select_224;
    wire [15:0] signal_cat_12;
    wire signal_select_225;
    wire [15:0] signal_mux_75;
    wire signal_select_226;
    wire [15:0] signal_mux_76;
    wire signal_select_227;
    wire [15:0] signal_mux_77;
    wire signal_select_228;
    wire [15:0] signal_mux_78;
    wire [15:0] signal_and_86;
    wire [15:0] out_bits;
    wire signal_select_229;
    wire [15:0] signal_mux_79;
    wire signal_select_230;
    wire [15:0] signal_mux_80;
    wire signal_select_231;
    wire [15:0] signal_mux_81;
    wire signal_select_232;
    wire [15:0] signal_mux_82;
    wire [15:0] signal_not_60;
    wire [7:0] signal_select_233;
    wire [7:0] signal_select_234;
    wire [15:0] signal_cat_13;
    wire [3:0] signal_select_235;
    wire [11:0] signal_select_236;
    wire [15:0] signal_cat_14;
    wire [1:0] signal_select_237;
    wire [13:0] signal_select_238;
    wire [15:0] signal_cat_15;
    wire signal_select_239;
    wire [14:0] signal_select_240;
    wire [15:0] signal_cat_16;
    wire signal_select_241;
    wire [15:0] signal_mux_83;
    wire signal_select_242;
    wire [15:0] signal_mux_84;
    wire signal_select_243;
    wire [15:0] signal_mux_85;
    wire signal_select_244;
    wire [15:0] signal_mux_86;
    wire [15:0] signal_mux_87;
    wire [15:0] signal_and_87;
    wire signal_and_88;
    wire signal_and_89;
    wire signal_and_90;
    wire signal_and_91;
    wire signal_and_92;
    wire signal_and_93;
    wire signal_and_94;
    wire signal_not_61;
    wire signal_and_95;
    wire signal_and_96;
    wire signal_and_97;
    wire signal_and_98;
    wire signal_and_99;
    wire signal_and_100;
    wire signal_and_101;
    wire signal_not_62;
    wire signal_and_102;
    wire signal_and_103;
    wire signal_and_104;
    wire signal_and_105;
    wire signal_and_106;
    wire signal_not_63;
    wire signal_and_107;
    wire signal_and_108;
    wire signal_and_109;
    wire signal_not_64;
    wire signal_and_110;
    wire signal_and_111;
    wire signal_and_112;
    wire signal_select_245;
    wire signal_select_246;
    wire signal_and_113;
    wire signal_select_247;
    wire signal_and_114;
    wire signal_select_248;
    wire signal_and_115;
    wire [15:0] signal_cat_17;
    wire [1:0] signal_select_249;
    wire signal_eq_6;
    wire signal_and_116;
    wire [15:0] signal_mux_88;
    wire [15:0] signal_or_112;
    wire signal_select_250;
    wire signal_or_113;
    wire signal_or_114;
    wire [15:0] signal_wire_7;
    wire signal_select_251;
    wire signal_or_115;
    wire [15:0] signal_cat_18;
    wire [15:0] signal_mux_89;
    wire signal_eq_7;
    wire signal_and_117;
    wire signal_and_118;
    wire signal_not_65;
    wire signal_wire_8;
    wire signal_not_66;
    wire signal_not_67;
    wire signal_and_119;
    wire signal_and_120;
    wire signal_or_116;
    wire signal_and_121;
    wire signal_wire_9;
    wire signal_or_117;
    wire signal_mux_90;
    wire signal_mux_91;
    wire signal_and_122;
    wire signal_wire_10;
    wire signal_or_118;
    wire signal_mux_92;
    wire signal_mux_93;
    wire signal_not_68;
    wire signal_and_123;
    wire signal_mux_94;
    wire signal_mux_95;
    wire [15:0] signal_wire_11;
    wire [15:0] signal_mux_96;
    wire [15:0] signal_mux_97;
    wire [15:0] signal_mux_98;
    wire gnd;
    wire signal_wire_12;
    wire signal_or_119;
    wire signal_mux_99;
    wire signal_mux_100;
    wire vdd;
    wire seal;
    wire signal_wire_13;
    wire signal_or_120;
    wire signal_mux_101;
    wire signal_mux_102;
    wire signal_or_121;
    wire signal_mux_103;
    wire signal_mux_104;
    wire [15:0] signal_wire_14;
    wire [15:0] signal_mux_105;
    wire [15:0] signal_mux_106;
    wire [15:0] signal_mux_107;
    wire [15:0] signal_wire_15;
    wire [15:0] signal_mux_108;
    wire signal_lt;
    wire signal_not_69;
    wire [15:0] signal_select_252;
    wire [1:0] signal_select_253;
    reg [15:0] signal_mux_109;
    wire [15:0] signal_cat_19;
    wire [7:0] signal_const_33;
    wire signal_lt_1;
    wire signal_not_70;
    wire [15:0] signal_mux_110;
    wire [15:0] duration;
    wire signal_eq_8;
    wire signal_not_71;
    wire signal_not_72;
    wire signal_and_124;
    wire signal_and_125;
    wire signal_not_73;
    wire signal_and_126;
    wire signal_not_74;
    wire signal_and_127;
    wire signal_or_122;
    wire signal_or_123;
    wire signal_and_128;
    wire [15:0] signal_mux_111;
    wire [15:0] signal_mux_112;
    wire [15:0] signal_mux_113;
    wire [2:0] signal_wire_16;
    wire [2:0] signal_select_254;
    wire [2:0] signal_add_2;
    wire [2:0] signal_mux_114;
    wire [2:0] signal_mux_115;
    wire [2:0] signal_wire_17;
    wire [2:0] signal_wire_18;
    wire signal_and_129;
    wire [2:0] signal_mux_116;
    wire signal_wire_19;
    wire signal_or_124;
    wire signal_mux_117;
    wire signal_not_75;
    wire [7:0] signal_select_255;
    wire signal_eq_9;
    wire signal_not_76;
    wire signal_or_125;
    wire signal_not_77;
    wire has_duration;
    wire commit_now;
    wire signal_and_130;
    wire [2:0] signal_mux_118;
    wire [2:0] signal_mux_119;
    wire [2:0] signal_mux_120;
    wire signal_eq_10;
    wire signal_and_131;
    wire [15:0] signal_mux_121;
    wire [15:0] signal_mux_122;
    wire [15:0] signal_mux_123;
    wire signal_eq_11;
    wire signal_and_132;
    wire [15:0] signal_mux_124;
    wire [15:0] signal_mux_125;
    wire [15:0] signal_mux_126;
    wire signal_eq_12;
    wire signal_and_133;
    wire [15:0] signal_mux_127;
    wire [15:0] signal_mux_128;
    wire [15:0] signal_mux_129;
    wire [15:0] signal_select_256;
    wire [7:0] signal_select_257;
    wire [15:0] signal_cat_20;
    wire [11:0] signal_select_258;
    wire [15:0] signal_cat_21;
    wire [13:0] signal_select_259;
    wire [15:0] signal_cat_22;
    wire [14:0] signal_select_260;
    wire [15:0] signal_cat_23;
    wire signal_select_261;
    wire [15:0] signal_mux_130;
    wire signal_select_262;
    wire [15:0] signal_mux_131;
    wire signal_select_263;
    wire [15:0] signal_mux_132;
    wire signal_select_264;
    wire [15:0] signal_mux_133;
    wire [7:0] signal_select_265;
    wire [15:0] signal_cat_24;
    wire [11:0] signal_select_266;
    wire [15:0] signal_cat_25;
    wire [13:0] signal_select_267;
    wire [15:0] signal_cat_26;
    wire [14:0] signal_select_268;
    wire [15:0] signal_cat_27;
    wire signal_select_269;
    wire [15:0] signal_mux_134;
    wire signal_select_270;
    wire [15:0] signal_mux_135;
    wire signal_select_271;
    wire [15:0] signal_mux_136;
    wire [3:0] signal_select_272;
    wire signal_select_273;
    wire [15:0] signal_mux_137;
    wire [15:0] signal_xor;
    wire [15:0] signal_or_126;
    wire [15:0] signal_and_134;
    wire [15:0] signal_sub;
    wire [9:0] signal_select_274;
    wire [5:0] signal_const_48;
    wire [15:0] signal_cat_28;
    wire [1:0] signal_select_275;
    reg [15:0] signal_mux_138;
    wire signal_select_276;
    wire [15:0] signal_mux_139;
    wire [1:0] signal_select_277;
    reg [15:0] signal_mux_140;
    wire [15:0] signal_add_3;
    reg [15:0] alu_result;
    wire [15:0] signal_mux_141;
    wire [7:0] signal_select_278;
    wire [15:0] signal_cat_29;
    wire [11:0] signal_select_279;
    wire [15:0] signal_cat_30;
    wire [13:0] signal_select_280;
    wire [15:0] signal_cat_31;
    wire [14:0] signal_select_281;
    wire [15:0] signal_cat_32;
    wire signal_select_282;
    wire [15:0] signal_mux_142;
    wire signal_select_283;
    wire [15:0] signal_mux_143;
    wire signal_select_284;
    wire [15:0] signal_mux_144;
    wire signal_select_285;
    wire [15:0] signal_mux_145;
    wire [14:0] signal_select_286;
    wire [15:0] signal_cat_33;
    wire [7:0] signal_select_287;
    wire [15:0] signal_cat_34;
    wire [11:0] signal_select_288;
    wire [15:0] signal_cat_35;
    wire [13:0] signal_select_289;
    wire [15:0] signal_cat_36;
    wire [14:0] signal_select_290;
    wire [15:0] signal_cat_37;
    wire signal_select_291;
    wire [15:0] signal_mux_146;
    wire signal_select_292;
    wire [15:0] signal_mux_147;
    wire signal_select_293;
    wire [15:0] signal_mux_148;
    wire signal_select_294;
    wire [15:0] signal_mux_149;
    wire [14:0] signal_select_295;
    wire [15:0] signal_cat_38;
    wire [15:0] signal_mux_150;
    wire [7:0] signal_select_296;
    wire [15:0] signal_cat_39;
    wire [11:0] signal_select_297;
    wire [15:0] signal_cat_40;
    wire [13:0] signal_select_298;
    wire [15:0] signal_cat_41;
    wire [14:0] signal_select_299;
    wire [15:0] signal_cat_42;
    wire signal_select_300;
    wire [15:0] signal_mux_151;
    wire signal_select_301;
    wire [15:0] signal_mux_152;
    wire signal_select_302;
    wire [15:0] signal_mux_153;
    wire signal_select_303;
    wire [15:0] signal_mux_154;
    wire [14:0] signal_select_304;
    wire [15:0] signal_cat_43;
    wire [15:0] signal_or_127;
    wire [7:0] signal_select_305;
    wire [15:0] signal_cat_44;
    wire [11:0] signal_select_306;
    wire [15:0] signal_cat_45;
    wire [13:0] signal_select_307;
    wire [15:0] signal_cat_46;
    wire [14:0] signal_select_308;
    wire [15:0] signal_cat_47;
    wire signal_lt_2;
    wire signal_not_78;
    wire [3:0] signal_const_69;
    wire signal_lt_3;
    wire signal_not_79;
    wire [3:0] signal_const_70;
    wire signal_lt_4;
    wire signal_not_80;
    wire [3:0] signal_const_71;
    wire signal_lt_5;
    wire signal_not_81;
    wire [3:0] signal_const_72;
    wire signal_lt_6;
    wire signal_not_82;
    wire [3:0] signal_const_73;
    wire signal_lt_7;
    wire signal_not_83;
    wire [3:0] signal_const_74;
    wire signal_lt_8;
    wire signal_not_84;
    wire [3:0] signal_const_75;
    wire signal_lt_9;
    wire signal_not_85;
    wire [3:0] signal_const_76;
    wire signal_lt_10;
    wire signal_not_86;
    wire [3:0] signal_const_77;
    wire signal_lt_11;
    wire signal_not_87;
    wire [3:0] signal_const_78;
    wire signal_lt_12;
    wire signal_not_88;
    wire [3:0] signal_const_79;
    wire signal_lt_13;
    wire signal_not_89;
    wire [3:0] signal_const_80;
    wire signal_lt_14;
    wire signal_not_90;
    wire [3:0] signal_const_81;
    wire signal_lt_15;
    wire signal_not_91;
    wire [3:0] signal_const_82;
    wire signal_lt_16;
    wire signal_not_92;
    wire [3:0] signal_const_83;
    wire signal_lt_17;
    wire signal_not_93;
    wire [15:0] signal_cat_48;
    wire [7:0] signal_select_309;
    wire [7:0] signal_select_310;
    wire [15:0] signal_cat_49;
    wire [11:0] signal_select_311;
    wire [3:0] signal_select_312;
    wire [15:0] signal_cat_50;
    wire [13:0] signal_select_313;
    wire [1:0] signal_select_314;
    wire [15:0] signal_cat_51;
    wire [14:0] signal_select_315;
    wire signal_select_316;
    wire [15:0] signal_cat_52;
    wire signal_select_317;
    wire [15:0] signal_mux_155;
    wire signal_select_318;
    wire [15:0] signal_mux_156;
    wire signal_select_319;
    wire [15:0] signal_mux_157;
    wire signal_select_320;
    wire [15:0] signal_mux_158;
    wire [15:0] in_bits;
    wire signal_select_321;
    wire [15:0] signal_mux_159;
    wire signal_select_322;
    wire [15:0] signal_mux_160;
    wire signal_select_323;
    wire [15:0] signal_mux_161;
    wire [3:0] signal_not_94;
    wire signal_select_324;
    wire [15:0] signal_mux_162;
    wire [7:0] signal_select_325;
    wire [15:0] signal_cat_53;
    wire [11:0] signal_select_326;
    wire [15:0] signal_cat_54;
    wire [13:0] signal_select_327;
    wire [15:0] signal_cat_55;
    wire [14:0] signal_select_328;
    wire [15:0] signal_cat_56;
    wire signal_select_329;
    wire [15:0] signal_mux_163;
    wire signal_select_330;
    wire [15:0] signal_mux_164;
    wire signal_select_331;
    wire [15:0] signal_mux_165;
    wire [3:0] signal_select_332;
    wire signal_select_333;
    wire [15:0] signal_mux_166;
    wire [14:0] signal_select_334;
    wire [15:0] signal_cat_57;
    wire [15:0] signal_or_128;
    wire signal_select_335;
    wire [15:0] signal_mux_167;
    wire [15:0] signal_mux_168;
    wire [15:0] signal_mux_169;
    wire [15:0] signal_wire_20;
    wire [15:0] signal_mux_170;
    wire [15:0] signal_wire_21;
    wire [9:0] signal_const_89;
    wire [9:0] signal_add_4;
    wire [15:0] signal_cat_58;
    wire [15:0] signal_mux_171;
    wire [15:0] signal_mux_172;
    wire [15:0] signal_mux_173;
    wire [15:0] signal_const_91;
    wire [15:0] signal_add_5;
    wire [15:0] signal_mux_174;
    wire signal_or_129;
    wire signal_or_130;
    wire signal_or_131;
    wire signal_or_132;
    wire signal_or_133;
    wire signal_or_134;
    wire signal_or_135;
    wire signal_or_136;
    wire [15:0] signal_mux_175;
    wire [1:0] signal_select_336;
    wire [1:0] signal_select_337;
    wire [1:0] signal_mux_176;
    wire [1:0] signal_mux_177;
    wire [1:0] signal_mux_178;
    wire [1:0] signal_mux_179;
    wire [1:0] signal_mux_180;
    wire signal_or_137;
    wire signal_or_138;
    wire signal_or_139;
    wire signal_or_140;
    wire signal_or_141;
    wire signal_or_142;
    wire signal_or_143;
    wire signal_or_144;
    wire [1:0] signal_mux_181;
    wire signal_eq_13;
    wire signal_select_338;
    wire signal_and_135;
    wire signal_or_145;
    wire signal_or_146;
    wire signal_or_147;
    wire signal_or_148;
    wire signal_or_149;
    wire signal_or_150;
    wire signal_or_151;
    wire signal_or_152;
    wire signal_and_136;
    wire [15:0] signal_mux_182;
    wire [15:0] signal_mux_183;
    wire [15:0] signal_mux_184;
    wire [9:0] signal_select_339;
    wire [9:0] signal_select_340;
    wire [9:0] signal_mux_185;
    wire [9:0] signal_wire_22;
    wire [9:0] signal_add_6;
    wire signal_not_95;
    wire signal_not_96;
    wire signal_select_341;
    wire signal_mux_186;
    wire signal_eq_14;
    wire signal_and_137;
    wire signal_not_97;
    wire signal_wire_23;
    wire signal_and_138;
    wire signal_eq_15;
    wire signal_and_139;
    wire signal_select_342;
    wire signal_select_343;
    wire signal_select_344;
    wire signal_select_345;
    wire signal_select_346;
    wire signal_select_347;
    wire signal_select_348;
    wire signal_select_349;
    wire signal_select_350;
    wire signal_select_351;
    wire signal_select_352;
    wire signal_select_353;
    wire signal_select_354;
    wire signal_select_355;
    wire signal_select_356;
    wire signal_select_357;
    wire [15:0] signal_wire_24;
    wire [15:0] signal_wire_25;
    wire signal_wire_26;
    wire signal_not_98;
    wire signal_and_140;
    wire fresh_snapshot;
    wire [15:0] signal_mux_187;
    wire signal_select_358;
    wire [3:0] signal_wire_27;
    wire [3:0] signal_select_359;
    wire [3:0] pin;
    reg signal_mux_188;
    wire signal_eq_16;
    wire signal_and_141;
    wire [15:0] signal_sub_1;
    wire signal_eq_17;
    wire signal_not_99;
    wire signal_and_142;
    wire signal_eq_18;
    wire signal_not_100;
    wire signal_eq_19;
    wire signal_lt_18;
    wire signal_not_101;
    wire signal_lt_19;
    wire signal_eq_20;
    wire signal_not_102;
    wire [1:0] signal_select_360;
    reg [15:0] signal_mux_189;
    wire [15:0] signal_wire_28;
    wire [15:0] signal_wire_29;
    wire [15:0] signal_wire_30;
    wire [15:0] signal_wire_31;
    wire [1:0] signal_select_361;
    reg [15:0] signal_mux_190;
    wire signal_eq_21;
    reg signal_mux_191;
    wire signal_and_143;
    wire signal_or_153;
    wire signal_or_154;
    wire signal_or_155;
    wire signal_or_156;
    wire signal_or_157;
    wire signal_or_158;
    wire taken;
    wire [9:0] signal_mux_192;
    wire [9:0] signal_mux_193;
    wire [9:0] signal_mux_194;
    wire [9:0] signal_mux_195;
    wire signal_wire_32;
    wire signal_or_159;
    wire signal_mux_196;
    wire signal_mux_197;
    wire signal_wire_33;
    wire [4:0] signal_const_102;
    wire signal_eq_22;
    wire [4:0] signal_const_103;
    wire signal_eq_23;
    wire [4:0] signal_const_104;
    wire signal_eq_24;
    wire [4:0] signal_const_105;
    wire signal_eq_25;
    wire [4:0] signal_const_106;
    wire signal_eq_26;
    wire [4:0] signal_const_107;
    wire signal_eq_27;
    wire [4:0] signal_const_108;
    wire signal_eq_28;
    wire [2:0] signal_const_109;
    wire [2:0] signal_select_362;
    wire signal_lt_20;
    wire [4:0] signal_const_110;
    wire signal_eq_29;
    wire signal_and_144;
    wire [4:0] signal_const_111;
    wire signal_eq_30;
    wire [4:0] signal_const_112;
    wire signal_eq_31;
    wire [4:0] signal_const_113;
    wire signal_eq_32;
    wire [3:0] signal_select_363;
    wire signal_lt_21;
    wire [4:0] signal_const_115;
    wire signal_eq_33;
    wire signal_and_145;
    wire [4:0] signal_const_116;
    wire signal_eq_34;
    wire [4:0] signal_const_117;
    wire signal_eq_35;
    wire [4:0] signal_const_118;
    wire signal_eq_36;
    wire signal_or_160;
    wire signal_or_161;
    wire signal_or_162;
    wire signal_or_163;
    wire signal_or_164;
    wire signal_or_165;
    wire signal_or_166;
    wire signal_or_167;
    wire signal_or_168;
    wire signal_or_169;
    wire signal_or_170;
    wire signal_or_171;
    wire signal_or_172;
    wire signal_or_173;
    wire signal_or_174;
    wire signal_or_175;
    wire signal_or_176;
    wire signal_or_177;
    wire signal_or_178;
    wire signal_or_179;
    wire signal_or_180;
    wire signal_or_181;
    wire signal_or_182;
    wire signal_or_183;
    wire op_illegal;
    wire [4:0] signal_const_119;
    wire signal_eq_37;
    wire signal_or_184;
    wire signal_mux_198;
    wire signal_mux_199;
    wire signal_wire_34;
    wire signal_wire_35;
    wire [4:0] signal_const_120;
    wire signal_eq_38;
    wire [4:0] signal_const_121;
    wire signal_eq_39;
    wire signal_or_185;
    wire signal_and_146;
    wire signal_wire_36;
    wire [4:0] signal_const_122;
    wire signal_eq_40;
    wire signal_and_147;
    wire signal_wire_37;
    wire [4:0] signal_const_123;
    wire signal_eq_41;
    wire signal_and_148;
    wire signal_wire_38;
    wire [4:0] signal_const_124;
    wire signal_eq_42;
    wire [4:0] signal_const_125;
    wire signal_eq_43;
    wire signal_or_186;
    wire signal_and_149;
    wire signal_or_187;
    wire signal_or_188;
    wire stall;
    wire signal_mux_200;
    wire signal_wire_39;
    wire [4:0] signal_const_126;
    wire signal_eq_44;
    wire [4:0] signal_const_127;
    wire signal_eq_45;
    wire [31:0] signal_wire_40;
    wire [4:0] opcode;
    wire signal_eq_46;
    wire signal_or_189;
    wire signal_or_190;
    wire wait_for_deadline;
    wire signal_mux_201;
    assign signal_select = out_bits[0:0];
    assign signal_select_1 = in_bits[0:0];
    assign signal_mux = signal_eq_31 ? signal_select : signal_select_1;
    assign signal_or = signal_eq_46 | signal_eq_31;
    assign signal_and = signal_and_5 & signal_or;
    assign signal_select_2 = signal_wire_40[17:8];
    assign signal_select_3 = signal_wire_40[23:23];
    assign signal_select_4 = signal_wire_40[26:24];
    assign signal_and_1 = signal_and_5 & signal_eq_23;
    assign signal_select_5 = signal_mux_189[8:0];
    assign signal_and_2 = signal_and_5 & signal_eq_40;
    assign signal_and_3 = signal_and_5 & signal_eq_41;
    assign signal_and_4 = signal_and_5 & signal_eq_43;
    assign signal_select_6 = signal_select_12[1:0];
    assign signal_select_7 = signal_select_12[4:2];
    assign signal_add = signal_select_7 + signal_wire_16;
    assign signal_select_8 = signal_select_12[7:5];
    assign signal_cat = { signal_select_8,
                          signal_add,
                          signal_select_6 };
    assign signal_select_9 = signal_select_12[2:0];
    assign signal_add_1 = signal_select_9 + signal_wire_16;
    assign signal_select_10 = signal_select_12[7:3];
    assign signal_cat_1 = { signal_select_10,
                            signal_add_1 };
    assign signal_const = 5'b00110;
    assign signal_select_11 = signal_select_12[7:3];
    assign signal_eq = signal_select_11 == signal_const;
    assign signal_mux_1 = signal_eq ? signal_cat_1 : signal_select_12;
    assign signal_const_1 = 3'b000;
    assign signal_select_12 = signal_wire_40[15:8];
    assign signal_select_13 = signal_select_12[7:5];
    assign signal_eq_1 = signal_select_13 == signal_const_1;
    assign cfg_addr_0 = signal_eq_1 ? signal_cat : signal_mux_1;
    assign signal_mux_2 = fresh_snapshot ? signal_wire : signal_mux_10;
    assign signal_mux_3 = fresh_snapshot ? signal_wire_17 : signal_mux_115;
    assign signal_mux_4 = fresh_snapshot ? signal_wire_19 : signal_mux_117;
    assign signal_mux_5 = fresh_snapshot ? signal_wire_3 : signal_mux_40;
    assign signal_mux_6 = fresh_snapshot ? signal_wire_1 : signal_mux_23;
    assign signal_mux_7 = fresh_snapshot ? signal_wire_7 : signal_mux_89;
    assign signal_mux_8 = fresh_snapshot ? signal_wire_5 : signal_mux_30;
    assign signal_or_1 = fresh_snapshot | commit_now;
    assign signal_not = ~ stall;
    assign signal_not_1 = ~ wait_for_deadline;
    assign signal_and_5 = signal_not_1 & signal_not;
    assign signal_and_6 = signal_and_5 & signal_or_1;
    assign signal_const_2 = 1'b0;
    assign signal_select_14 = signal_wire_40[23:23];
    assign signal_wire = th$staged$restart;
    assign signal_mux_9 = signal_eq_24 ? signal_select_14 : signal_wire;
    assign signal_mux_10 = fresh_snapshot ? signal_const_2 : signal_mux_9;
    assign signal_mux_11 = commit_now ? signal_const_2 : signal_mux_10;
    assign signal_mux_12 = stall ? signal_wire : signal_mux_11;
    assign signal_mux_13 = wait_for_deadline ? signal_wire : signal_mux_12;
    assign signal_mux_14 = commit_now ? signal_const_1 : signal_mux_115;
    assign signal_mux_15 = stall ? signal_wire_17 : signal_mux_14;
    assign signal_mux_16 = wait_for_deadline ? signal_wire_17 : signal_mux_15;
    assign signal_mux_17 = commit_now ? signal_const_2 : signal_mux_117;
    assign signal_mux_18 = stall ? signal_wire_19 : signal_mux_17;
    assign signal_mux_19 = wait_for_deadline ? signal_wire_19 : signal_mux_18;
    assign signal_const_6 = 8'b00000000;
    assign signal_mux_20 = commit_now ? signal_const_6 : signal_mux_40;
    assign signal_mux_21 = stall ? signal_wire_3 : signal_mux_20;
    assign signal_mux_22 = wait_for_deadline ? signal_wire_3 : signal_mux_21;
    assign signal_not_2 = ~ signal_or_26;
    assign signal_select_15 = signal_wire_1[0:0];
    assign signal_and_7 = signal_select_15 & signal_not_2;
    assign signal_or_2 = signal_or_52 | signal_and_7;
    assign signal_not_3 = ~ signal_or_29;
    assign signal_select_16 = signal_wire_1[1:1];
    assign signal_and_8 = signal_select_16 & signal_not_3;
    assign signal_or_3 = signal_or_56 | signal_and_8;
    assign signal_not_4 = ~ signal_or_32;
    assign signal_select_17 = signal_wire_1[2:2];
    assign signal_and_9 = signal_select_17 & signal_not_4;
    assign signal_or_4 = signal_or_60 | signal_and_9;
    assign signal_not_5 = ~ signal_or_35;
    assign signal_select_18 = signal_wire_1[3:3];
    assign signal_and_10 = signal_select_18 & signal_not_5;
    assign signal_or_5 = signal_or_64 | signal_and_10;
    assign signal_not_6 = ~ signal_or_38;
    assign signal_select_19 = signal_wire_1[4:4];
    assign signal_and_11 = signal_select_19 & signal_not_6;
    assign signal_or_6 = signal_or_68 | signal_and_11;
    assign signal_not_7 = ~ signal_or_41;
    assign signal_select_20 = signal_wire_1[5:5];
    assign signal_and_12 = signal_select_20 & signal_not_7;
    assign signal_or_7 = signal_or_72 | signal_and_12;
    assign signal_not_8 = ~ signal_or_44;
    assign signal_select_21 = signal_wire_1[6:6];
    assign signal_and_13 = signal_select_21 & signal_not_8;
    assign signal_or_8 = signal_or_76 | signal_and_13;
    assign signal_not_9 = ~ signal_or_47;
    assign signal_select_22 = signal_wire_1[7:7];
    assign signal_and_14 = signal_select_22 & signal_not_9;
    assign signal_or_9 = signal_or_80 | signal_and_14;
    assign signal_cat_2 = { signal_or_9,
                            signal_or_8,
                            signal_or_7,
                            signal_or_6,
                            signal_or_5,
                            signal_or_4,
                            signal_or_3,
                            signal_or_2 };
    assign signal_mux_23 = fresh_snapshot ? signal_const_6 : signal_cat_2;
    assign signal_mux_24 = commit_now ? signal_const_6 : signal_mux_23;
    assign signal_mux_25 = stall ? signal_wire_1 : signal_mux_24;
    assign signal_mux_26 = wait_for_deadline ? signal_wire_1 : signal_mux_25;
    assign signal_const_9 = 16'b0000000000000000;
    assign signal_mux_27 = commit_now ? signal_const_9 : signal_mux_89;
    assign signal_mux_28 = stall ? signal_wire_7 : signal_mux_27;
    assign signal_mux_29 = wait_for_deadline ? signal_wire_7 : signal_mux_28;
    assign signal_not_10 = ~ signal_or_51;
    assign signal_select_23 = signal_wire_5[0:0];
    assign signal_and_15 = signal_select_23 & signal_not_10;
    assign signal_or_10 = signal_and_44 | signal_and_15;
    assign signal_not_11 = ~ signal_or_55;
    assign signal_select_24 = signal_wire_5[1:1];
    assign signal_and_16 = signal_select_24 & signal_not_11;
    assign signal_or_11 = signal_and_47 | signal_and_16;
    assign signal_not_12 = ~ signal_or_59;
    assign signal_select_25 = signal_wire_5[2:2];
    assign signal_and_17 = signal_select_25 & signal_not_12;
    assign signal_or_12 = signal_and_50 | signal_and_17;
    assign signal_not_13 = ~ signal_or_63;
    assign signal_select_26 = signal_wire_5[3:3];
    assign signal_and_18 = signal_select_26 & signal_not_13;
    assign signal_or_13 = signal_and_53 | signal_and_18;
    assign signal_not_14 = ~ signal_or_67;
    assign signal_select_27 = signal_wire_5[4:4];
    assign signal_and_19 = signal_select_27 & signal_not_14;
    assign signal_or_14 = signal_and_56 | signal_and_19;
    assign signal_not_15 = ~ signal_or_71;
    assign signal_select_28 = signal_wire_5[5:5];
    assign signal_and_20 = signal_select_28 & signal_not_15;
    assign signal_or_15 = signal_and_59 | signal_and_20;
    assign signal_not_16 = ~ signal_or_75;
    assign signal_select_29 = signal_wire_5[6:6];
    assign signal_and_21 = signal_select_29 & signal_not_16;
    assign signal_or_16 = signal_and_62 | signal_and_21;
    assign signal_not_17 = ~ signal_or_79;
    assign signal_select_30 = signal_wire_5[7:7];
    assign signal_and_22 = signal_select_30 & signal_not_17;
    assign signal_or_17 = signal_and_65 | signal_and_22;
    assign signal_not_18 = ~ signal_or_83;
    assign signal_select_31 = signal_wire_5[8:8];
    assign signal_and_23 = signal_select_31 & signal_not_18;
    assign signal_or_18 = signal_or_82 | signal_and_23;
    assign signal_not_19 = ~ signal_or_87;
    assign signal_select_32 = signal_wire_5[9:9];
    assign signal_and_24 = signal_select_32 & signal_not_19;
    assign signal_or_19 = signal_or_86 | signal_and_24;
    assign signal_not_20 = ~ signal_or_91;
    assign signal_select_33 = signal_wire_5[10:10];
    assign signal_and_25 = signal_select_33 & signal_not_20;
    assign signal_or_20 = signal_or_90 | signal_and_25;
    assign signal_not_21 = ~ signal_or_95;
    assign signal_select_34 = signal_wire_5[11:11];
    assign signal_and_26 = signal_select_34 & signal_not_21;
    assign signal_or_21 = signal_or_94 | signal_and_26;
    assign signal_not_22 = ~ signal_or_99;
    assign signal_select_35 = signal_wire_5[12:12];
    assign signal_and_27 = signal_select_35 & signal_not_22;
    assign signal_or_22 = signal_or_98 | signal_and_27;
    assign signal_not_23 = ~ signal_or_103;
    assign signal_select_36 = signal_wire_5[13:13];
    assign signal_and_28 = signal_select_36 & signal_not_23;
    assign signal_or_23 = signal_or_102 | signal_and_28;
    assign signal_not_24 = ~ signal_or_107;
    assign signal_select_37 = signal_wire_5[14:14];
    assign signal_and_29 = signal_select_37 & signal_not_24;
    assign signal_or_24 = signal_or_106 | signal_and_29;
    assign signal_not_25 = ~ signal_or_113;
    assign signal_select_38 = signal_wire_5[15:15];
    assign signal_and_30 = signal_select_38 & signal_not_25;
    assign signal_or_25 = signal_or_111 | signal_and_30;
    assign signal_cat_3 = { signal_or_25,
                            signal_or_24,
                            signal_or_23,
                            signal_or_22,
                            signal_or_21,
                            signal_or_20,
                            signal_or_19,
                            signal_or_18,
                            signal_or_17,
                            signal_or_16,
                            signal_or_15,
                            signal_or_14,
                            signal_or_13,
                            signal_or_12,
                            signal_or_11,
                            signal_or_10 };
    assign signal_mux_30 = fresh_snapshot ? signal_const_9 : signal_cat_3;
    assign signal_mux_31 = commit_now ? signal_const_9 : signal_mux_30;
    assign signal_mux_32 = stall ? signal_wire_5 : signal_mux_31;
    assign signal_mux_33 = wait_for_deadline ? signal_wire_5 : signal_mux_32;
    assign signal_and_31 = commit_now & signal_or_122;
    assign signal_mux_34 = signal_and_31 ? signal_wire_24 : signal_mux_187;
    assign signal_mux_35 = stall ? signal_wire_25 : signal_mux_34;
    assign signal_mux_36 = wait_for_deadline ? signal_wire_25 : signal_mux_35;
    assign signal_and_32 = commit_now & signal_or_122;
    assign signal_not_26 = ~ signal_and_32;
    assign signal_and_33 = signal_and_138 & signal_not_26;
    assign signal_mux_37 = stall ? signal_wire_23 : signal_and_33;
    assign signal_mux_38 = wait_for_deadline ? signal_wire_23 : signal_mux_37;
    assign signal_not_27 = ~ signal_mux_117;
    assign signal_and_34 = signal_or_50 & signal_select_63;
    assign signal_select_39 = signal_mux_39[0:0];
    assign signal_or_26 = signal_select_39 | signal_and_34;
    assign signal_select_40 = signal_wire_3[0:0];
    assign signal_or_27 = signal_select_40 | signal_or_52;
    assign signal_or_28 = signal_or_27 | signal_or_26;
    assign signal_and_35 = signal_or_54 & signal_select_75;
    assign signal_select_41 = signal_mux_39[1:1];
    assign signal_or_29 = signal_select_41 | signal_and_35;
    assign signal_select_42 = signal_wire_3[1:1];
    assign signal_or_30 = signal_select_42 | signal_or_56;
    assign signal_or_31 = signal_or_30 | signal_or_29;
    assign signal_and_36 = signal_or_58 & signal_select_87;
    assign signal_select_43 = signal_mux_39[2:2];
    assign signal_or_32 = signal_select_43 | signal_and_36;
    assign signal_select_44 = signal_wire_3[2:2];
    assign signal_or_33 = signal_select_44 | signal_or_60;
    assign signal_or_34 = signal_or_33 | signal_or_32;
    assign signal_and_37 = signal_or_62 & signal_select_99;
    assign signal_select_45 = signal_mux_39[3:3];
    assign signal_or_35 = signal_select_45 | signal_and_37;
    assign signal_select_46 = signal_wire_3[3:3];
    assign signal_or_36 = signal_select_46 | signal_or_64;
    assign signal_or_37 = signal_or_36 | signal_or_35;
    assign signal_and_38 = signal_or_66 & signal_select_111;
    assign signal_select_47 = signal_mux_39[4:4];
    assign signal_or_38 = signal_select_47 | signal_and_38;
    assign signal_select_48 = signal_wire_3[4:4];
    assign signal_or_39 = signal_select_48 | signal_or_68;
    assign signal_or_40 = signal_or_39 | signal_or_38;
    assign signal_and_39 = signal_or_70 & signal_select_123;
    assign signal_select_49 = signal_mux_39[5:5];
    assign signal_or_41 = signal_select_49 | signal_and_39;
    assign signal_select_50 = signal_wire_3[5:5];
    assign signal_or_42 = signal_select_50 | signal_or_72;
    assign signal_or_43 = signal_or_42 | signal_or_41;
    assign signal_and_40 = signal_or_74 & signal_select_135;
    assign signal_select_51 = signal_mux_39[6:6];
    assign signal_or_44 = signal_select_51 | signal_and_40;
    assign signal_select_52 = signal_wire_3[6:6];
    assign signal_or_45 = signal_select_52 | signal_or_76;
    assign signal_or_46 = signal_or_45 | signal_or_44;
    assign signal_and_41 = signal_or_78 & signal_select_147;
    assign signal_const_15 = 2'b10;
    assign signal_eq_2 = signal_select_249 == signal_const_15;
    assign signal_and_42 = signal_eq_32 & signal_eq_2;
    assign signal_mux_39 = signal_and_42 ? signal_cat_17 : signal_const_9;
    assign signal_select_53 = signal_mux_39[7:7];
    assign signal_or_47 = signal_select_53 | signal_and_41;
    assign signal_select_54 = signal_wire_3[7:7];
    assign signal_or_48 = signal_select_54 | signal_or_80;
    assign signal_or_49 = signal_or_48 | signal_or_47;
    assign signal_cat_4 = { signal_or_49,
                            signal_or_46,
                            signal_or_43,
                            signal_or_40,
                            signal_or_37,
                            signal_or_34,
                            signal_or_31,
                            signal_or_28 };
    assign signal_mux_40 = fresh_snapshot ? signal_const_6 : signal_cat_4;
    assign signal_eq_3 = signal_mux_40 == signal_const_6;
    assign signal_not_28 = ~ signal_select_63;
    assign signal_not_29 = ~ signal_mux_43;
    assign signal_select_55 = signal_mux_74[0:0];
    assign signal_and_43 = signal_select_55 & signal_not_29;
    assign signal_select_56 = signal_or_110[0:0];
    assign signal_or_50 = signal_select_56 | signal_and_43;
    assign signal_and_44 = signal_or_50 & signal_not_28;
    assign signal_select_57 = signal_wire_1[0:0];
    assign signal_select_58 = signal_wire_2[0:0];
    assign signal_select_59 = signal_wire_3[0:0];
    assign signal_mux_41 = signal_select_59 ? signal_select_57 : signal_select_58;
    assign signal_not_30 = ~ signal_mux_41;
    assign signal_select_60 = signal_wire_5[0:0];
    assign signal_select_61 = signal_wire_6[0:0];
    assign signal_select_62 = signal_wire_7[0:0];
    assign signal_mux_42 = signal_select_62 ? signal_select_60 : signal_select_61;
    assign signal_select_63 = signal_wire_4[0:0];
    assign signal_mux_43 = signal_select_63 ? signal_not_30 : signal_mux_42;
    assign signal_select_64 = signal_mux_74[0:0];
    assign signal_and_45 = signal_select_64 & signal_mux_43;
    assign signal_select_65 = signal_or_112[0:0];
    assign signal_or_51 = signal_select_65 | signal_and_45;
    assign signal_or_52 = signal_or_51 | signal_and_44;
    assign signal_select_66 = signal_wire_7[0:0];
    assign signal_or_53 = signal_select_66 | signal_or_52;
    assign signal_not_31 = ~ signal_select_75;
    assign signal_not_32 = ~ signal_mux_46;
    assign signal_select_67 = signal_mux_74[1:1];
    assign signal_and_46 = signal_select_67 & signal_not_32;
    assign signal_select_68 = signal_or_110[1:1];
    assign signal_or_54 = signal_select_68 | signal_and_46;
    assign signal_and_47 = signal_or_54 & signal_not_31;
    assign signal_select_69 = signal_wire_1[1:1];
    assign signal_select_70 = signal_wire_2[1:1];
    assign signal_select_71 = signal_wire_3[1:1];
    assign signal_mux_44 = signal_select_71 ? signal_select_69 : signal_select_70;
    assign signal_not_33 = ~ signal_mux_44;
    assign signal_select_72 = signal_wire_5[1:1];
    assign signal_select_73 = signal_wire_6[1:1];
    assign signal_select_74 = signal_wire_7[1:1];
    assign signal_mux_45 = signal_select_74 ? signal_select_72 : signal_select_73;
    assign signal_select_75 = signal_wire_4[1:1];
    assign signal_mux_46 = signal_select_75 ? signal_not_33 : signal_mux_45;
    assign signal_select_76 = signal_mux_74[1:1];
    assign signal_and_48 = signal_select_76 & signal_mux_46;
    assign signal_select_77 = signal_or_112[1:1];
    assign signal_or_55 = signal_select_77 | signal_and_48;
    assign signal_or_56 = signal_or_55 | signal_and_47;
    assign signal_select_78 = signal_wire_7[1:1];
    assign signal_or_57 = signal_select_78 | signal_or_56;
    assign signal_not_34 = ~ signal_select_87;
    assign signal_not_35 = ~ signal_mux_49;
    assign signal_select_79 = signal_mux_74[2:2];
    assign signal_and_49 = signal_select_79 & signal_not_35;
    assign signal_select_80 = signal_or_110[2:2];
    assign signal_or_58 = signal_select_80 | signal_and_49;
    assign signal_and_50 = signal_or_58 & signal_not_34;
    assign signal_select_81 = signal_wire_1[2:2];
    assign signal_select_82 = signal_wire_2[2:2];
    assign signal_select_83 = signal_wire_3[2:2];
    assign signal_mux_47 = signal_select_83 ? signal_select_81 : signal_select_82;
    assign signal_not_36 = ~ signal_mux_47;
    assign signal_select_84 = signal_wire_5[2:2];
    assign signal_select_85 = signal_wire_6[2:2];
    assign signal_select_86 = signal_wire_7[2:2];
    assign signal_mux_48 = signal_select_86 ? signal_select_84 : signal_select_85;
    assign signal_select_87 = signal_wire_4[2:2];
    assign signal_mux_49 = signal_select_87 ? signal_not_36 : signal_mux_48;
    assign signal_select_88 = signal_mux_74[2:2];
    assign signal_and_51 = signal_select_88 & signal_mux_49;
    assign signal_select_89 = signal_or_112[2:2];
    assign signal_or_59 = signal_select_89 | signal_and_51;
    assign signal_or_60 = signal_or_59 | signal_and_50;
    assign signal_select_90 = signal_wire_7[2:2];
    assign signal_or_61 = signal_select_90 | signal_or_60;
    assign signal_not_37 = ~ signal_select_99;
    assign signal_not_38 = ~ signal_mux_52;
    assign signal_select_91 = signal_mux_74[3:3];
    assign signal_and_52 = signal_select_91 & signal_not_38;
    assign signal_select_92 = signal_or_110[3:3];
    assign signal_or_62 = signal_select_92 | signal_and_52;
    assign signal_and_53 = signal_or_62 & signal_not_37;
    assign signal_select_93 = signal_wire_1[3:3];
    assign signal_select_94 = signal_wire_2[3:3];
    assign signal_select_95 = signal_wire_3[3:3];
    assign signal_mux_50 = signal_select_95 ? signal_select_93 : signal_select_94;
    assign signal_not_39 = ~ signal_mux_50;
    assign signal_select_96 = signal_wire_5[3:3];
    assign signal_select_97 = signal_wire_6[3:3];
    assign signal_select_98 = signal_wire_7[3:3];
    assign signal_mux_51 = signal_select_98 ? signal_select_96 : signal_select_97;
    assign signal_select_99 = signal_wire_4[3:3];
    assign signal_mux_52 = signal_select_99 ? signal_not_39 : signal_mux_51;
    assign signal_select_100 = signal_mux_74[3:3];
    assign signal_and_54 = signal_select_100 & signal_mux_52;
    assign signal_select_101 = signal_or_112[3:3];
    assign signal_or_63 = signal_select_101 | signal_and_54;
    assign signal_or_64 = signal_or_63 | signal_and_53;
    assign signal_select_102 = signal_wire_7[3:3];
    assign signal_or_65 = signal_select_102 | signal_or_64;
    assign signal_not_40 = ~ signal_select_111;
    assign signal_not_41 = ~ signal_mux_55;
    assign signal_select_103 = signal_mux_74[4:4];
    assign signal_and_55 = signal_select_103 & signal_not_41;
    assign signal_select_104 = signal_or_110[4:4];
    assign signal_or_66 = signal_select_104 | signal_and_55;
    assign signal_and_56 = signal_or_66 & signal_not_40;
    assign signal_select_105 = signal_wire_1[4:4];
    assign signal_select_106 = signal_wire_2[4:4];
    assign signal_select_107 = signal_wire_3[4:4];
    assign signal_mux_53 = signal_select_107 ? signal_select_105 : signal_select_106;
    assign signal_not_42 = ~ signal_mux_53;
    assign signal_select_108 = signal_wire_5[4:4];
    assign signal_select_109 = signal_wire_6[4:4];
    assign signal_select_110 = signal_wire_7[4:4];
    assign signal_mux_54 = signal_select_110 ? signal_select_108 : signal_select_109;
    assign signal_select_111 = signal_wire_4[4:4];
    assign signal_mux_55 = signal_select_111 ? signal_not_42 : signal_mux_54;
    assign signal_select_112 = signal_mux_74[4:4];
    assign signal_and_57 = signal_select_112 & signal_mux_55;
    assign signal_select_113 = signal_or_112[4:4];
    assign signal_or_67 = signal_select_113 | signal_and_57;
    assign signal_or_68 = signal_or_67 | signal_and_56;
    assign signal_select_114 = signal_wire_7[4:4];
    assign signal_or_69 = signal_select_114 | signal_or_68;
    assign signal_not_43 = ~ signal_select_123;
    assign signal_not_44 = ~ signal_mux_58;
    assign signal_select_115 = signal_mux_74[5:5];
    assign signal_and_58 = signal_select_115 & signal_not_44;
    assign signal_select_116 = signal_or_110[5:5];
    assign signal_or_70 = signal_select_116 | signal_and_58;
    assign signal_and_59 = signal_or_70 & signal_not_43;
    assign signal_select_117 = signal_wire_1[5:5];
    assign signal_select_118 = signal_wire_2[5:5];
    assign signal_select_119 = signal_wire_3[5:5];
    assign signal_mux_56 = signal_select_119 ? signal_select_117 : signal_select_118;
    assign signal_not_45 = ~ signal_mux_56;
    assign signal_select_120 = signal_wire_5[5:5];
    assign signal_select_121 = signal_wire_6[5:5];
    assign signal_select_122 = signal_wire_7[5:5];
    assign signal_mux_57 = signal_select_122 ? signal_select_120 : signal_select_121;
    assign signal_select_123 = signal_wire_4[5:5];
    assign signal_mux_58 = signal_select_123 ? signal_not_45 : signal_mux_57;
    assign signal_select_124 = signal_mux_74[5:5];
    assign signal_and_60 = signal_select_124 & signal_mux_58;
    assign signal_select_125 = signal_or_112[5:5];
    assign signal_or_71 = signal_select_125 | signal_and_60;
    assign signal_or_72 = signal_or_71 | signal_and_59;
    assign signal_select_126 = signal_wire_7[5:5];
    assign signal_or_73 = signal_select_126 | signal_or_72;
    assign signal_not_46 = ~ signal_select_135;
    assign signal_not_47 = ~ signal_mux_61;
    assign signal_select_127 = signal_mux_74[6:6];
    assign signal_and_61 = signal_select_127 & signal_not_47;
    assign signal_select_128 = signal_or_110[6:6];
    assign signal_or_74 = signal_select_128 | signal_and_61;
    assign signal_and_62 = signal_or_74 & signal_not_46;
    assign signal_select_129 = signal_wire_1[6:6];
    assign signal_select_130 = signal_wire_2[6:6];
    assign signal_select_131 = signal_wire_3[6:6];
    assign signal_mux_59 = signal_select_131 ? signal_select_129 : signal_select_130;
    assign signal_not_48 = ~ signal_mux_59;
    assign signal_select_132 = signal_wire_5[6:6];
    assign signal_select_133 = signal_wire_6[6:6];
    assign signal_select_134 = signal_wire_7[6:6];
    assign signal_mux_60 = signal_select_134 ? signal_select_132 : signal_select_133;
    assign signal_select_135 = signal_wire_4[6:6];
    assign signal_mux_61 = signal_select_135 ? signal_not_48 : signal_mux_60;
    assign signal_select_136 = signal_mux_74[6:6];
    assign signal_and_63 = signal_select_136 & signal_mux_61;
    assign signal_select_137 = signal_or_112[6:6];
    assign signal_or_75 = signal_select_137 | signal_and_63;
    assign signal_or_76 = signal_or_75 | signal_and_62;
    assign signal_select_138 = signal_wire_7[6:6];
    assign signal_or_77 = signal_select_138 | signal_or_76;
    assign signal_not_49 = ~ signal_select_147;
    assign signal_not_50 = ~ signal_mux_64;
    assign signal_select_139 = signal_mux_74[7:7];
    assign signal_and_64 = signal_select_139 & signal_not_50;
    assign signal_select_140 = signal_or_110[7:7];
    assign signal_or_78 = signal_select_140 | signal_and_64;
    assign signal_and_65 = signal_or_78 & signal_not_49;
    assign signal_wire_1 = th$staged$oe;
    assign signal_select_141 = signal_wire_1[7:7];
    assign signal_wire_2 = pin_oe;
    assign signal_select_142 = signal_wire_2[7:7];
    assign signal_wire_3 = th$staged$oe_mask;
    assign signal_select_143 = signal_wire_3[7:7];
    assign signal_mux_62 = signal_select_143 ? signal_select_141 : signal_select_142;
    assign signal_not_51 = ~ signal_mux_62;
    assign signal_select_144 = signal_wire_5[7:7];
    assign signal_select_145 = signal_wire_6[7:7];
    assign signal_select_146 = signal_wire_7[7:7];
    assign signal_mux_63 = signal_select_146 ? signal_select_144 : signal_select_145;
    assign signal_wire_4 = open_drain;
    assign signal_select_147 = signal_wire_4[7:7];
    assign signal_mux_64 = signal_select_147 ? signal_not_51 : signal_mux_63;
    assign signal_select_148 = signal_mux_74[7:7];
    assign signal_and_66 = signal_select_148 & signal_mux_64;
    assign signal_select_149 = signal_or_112[7:7];
    assign signal_or_79 = signal_select_149 | signal_and_66;
    assign signal_or_80 = signal_or_79 | signal_and_65;
    assign signal_select_150 = signal_wire_7[7:7];
    assign signal_or_81 = signal_select_150 | signal_or_80;
    assign signal_not_52 = ~ signal_mux_65;
    assign signal_select_151 = signal_mux_74[8:8];
    assign signal_and_67 = signal_select_151 & signal_not_52;
    assign signal_select_152 = signal_or_110[8:8];
    assign signal_or_82 = signal_select_152 | signal_and_67;
    assign signal_select_153 = signal_wire_5[8:8];
    assign signal_select_154 = signal_wire_6[8:8];
    assign signal_select_155 = signal_wire_7[8:8];
    assign signal_mux_65 = signal_select_155 ? signal_select_153 : signal_select_154;
    assign signal_select_156 = signal_mux_74[8:8];
    assign signal_and_68 = signal_select_156 & signal_mux_65;
    assign signal_select_157 = signal_or_112[8:8];
    assign signal_or_83 = signal_select_157 | signal_and_68;
    assign signal_or_84 = signal_or_83 | signal_or_82;
    assign signal_select_158 = signal_wire_7[8:8];
    assign signal_or_85 = signal_select_158 | signal_or_84;
    assign signal_not_53 = ~ signal_mux_66;
    assign signal_select_159 = signal_mux_74[9:9];
    assign signal_and_69 = signal_select_159 & signal_not_53;
    assign signal_select_160 = signal_or_110[9:9];
    assign signal_or_86 = signal_select_160 | signal_and_69;
    assign signal_select_161 = signal_wire_5[9:9];
    assign signal_select_162 = signal_wire_6[9:9];
    assign signal_select_163 = signal_wire_7[9:9];
    assign signal_mux_66 = signal_select_163 ? signal_select_161 : signal_select_162;
    assign signal_select_164 = signal_mux_74[9:9];
    assign signal_and_70 = signal_select_164 & signal_mux_66;
    assign signal_select_165 = signal_or_112[9:9];
    assign signal_or_87 = signal_select_165 | signal_and_70;
    assign signal_or_88 = signal_or_87 | signal_or_86;
    assign signal_select_166 = signal_wire_7[9:9];
    assign signal_or_89 = signal_select_166 | signal_or_88;
    assign signal_not_54 = ~ signal_mux_67;
    assign signal_select_167 = signal_mux_74[10:10];
    assign signal_and_71 = signal_select_167 & signal_not_54;
    assign signal_select_168 = signal_or_110[10:10];
    assign signal_or_90 = signal_select_168 | signal_and_71;
    assign signal_select_169 = signal_wire_5[10:10];
    assign signal_select_170 = signal_wire_6[10:10];
    assign signal_select_171 = signal_wire_7[10:10];
    assign signal_mux_67 = signal_select_171 ? signal_select_169 : signal_select_170;
    assign signal_select_172 = signal_mux_74[10:10];
    assign signal_and_72 = signal_select_172 & signal_mux_67;
    assign signal_select_173 = signal_or_112[10:10];
    assign signal_or_91 = signal_select_173 | signal_and_72;
    assign signal_or_92 = signal_or_91 | signal_or_90;
    assign signal_select_174 = signal_wire_7[10:10];
    assign signal_or_93 = signal_select_174 | signal_or_92;
    assign signal_not_55 = ~ signal_mux_68;
    assign signal_select_175 = signal_mux_74[11:11];
    assign signal_and_73 = signal_select_175 & signal_not_55;
    assign signal_select_176 = signal_or_110[11:11];
    assign signal_or_94 = signal_select_176 | signal_and_73;
    assign signal_select_177 = signal_wire_5[11:11];
    assign signal_select_178 = signal_wire_6[11:11];
    assign signal_select_179 = signal_wire_7[11:11];
    assign signal_mux_68 = signal_select_179 ? signal_select_177 : signal_select_178;
    assign signal_select_180 = signal_mux_74[11:11];
    assign signal_and_74 = signal_select_180 & signal_mux_68;
    assign signal_select_181 = signal_or_112[11:11];
    assign signal_or_95 = signal_select_181 | signal_and_74;
    assign signal_or_96 = signal_or_95 | signal_or_94;
    assign signal_select_182 = signal_wire_7[11:11];
    assign signal_or_97 = signal_select_182 | signal_or_96;
    assign signal_not_56 = ~ signal_mux_69;
    assign signal_select_183 = signal_mux_74[12:12];
    assign signal_and_75 = signal_select_183 & signal_not_56;
    assign signal_select_184 = signal_or_110[12:12];
    assign signal_or_98 = signal_select_184 | signal_and_75;
    assign signal_select_185 = signal_wire_5[12:12];
    assign signal_select_186 = signal_wire_6[12:12];
    assign signal_select_187 = signal_wire_7[12:12];
    assign signal_mux_69 = signal_select_187 ? signal_select_185 : signal_select_186;
    assign signal_select_188 = signal_mux_74[12:12];
    assign signal_and_76 = signal_select_188 & signal_mux_69;
    assign signal_select_189 = signal_or_112[12:12];
    assign signal_or_99 = signal_select_189 | signal_and_76;
    assign signal_or_100 = signal_or_99 | signal_or_98;
    assign signal_select_190 = signal_wire_7[12:12];
    assign signal_or_101 = signal_select_190 | signal_or_100;
    assign signal_not_57 = ~ signal_mux_70;
    assign signal_select_191 = signal_mux_74[13:13];
    assign signal_and_77 = signal_select_191 & signal_not_57;
    assign signal_select_192 = signal_or_110[13:13];
    assign signal_or_102 = signal_select_192 | signal_and_77;
    assign signal_select_193 = signal_wire_5[13:13];
    assign signal_select_194 = signal_wire_6[13:13];
    assign signal_select_195 = signal_wire_7[13:13];
    assign signal_mux_70 = signal_select_195 ? signal_select_193 : signal_select_194;
    assign signal_select_196 = signal_mux_74[13:13];
    assign signal_and_78 = signal_select_196 & signal_mux_70;
    assign signal_select_197 = signal_or_112[13:13];
    assign signal_or_103 = signal_select_197 | signal_and_78;
    assign signal_or_104 = signal_or_103 | signal_or_102;
    assign signal_select_198 = signal_wire_7[13:13];
    assign signal_or_105 = signal_select_198 | signal_or_104;
    assign signal_not_58 = ~ signal_mux_71;
    assign signal_select_199 = signal_mux_74[14:14];
    assign signal_and_79 = signal_select_199 & signal_not_58;
    assign signal_select_200 = signal_or_110[14:14];
    assign signal_or_106 = signal_select_200 | signal_and_79;
    assign signal_select_201 = signal_wire_5[14:14];
    assign signal_select_202 = signal_wire_6[14:14];
    assign signal_select_203 = signal_wire_7[14:14];
    assign signal_mux_71 = signal_select_203 ? signal_select_201 : signal_select_202;
    assign signal_select_204 = signal_mux_74[14:14];
    assign signal_and_80 = signal_select_204 & signal_mux_71;
    assign signal_select_205 = signal_or_112[14:14];
    assign signal_or_107 = signal_select_205 | signal_and_80;
    assign signal_or_108 = signal_or_107 | signal_or_106;
    assign signal_select_206 = signal_wire_7[14:14];
    assign signal_or_109 = signal_select_206 | signal_or_108;
    assign signal_not_59 = ~ signal_mux_73;
    assign signal_select_207 = signal_mux_74[15:15];
    assign signal_and_81 = signal_select_207 & signal_not_59;
    assign signal_and_82 = signal_mux_87 & signal_mux_82;
    assign signal_const_19 = 2'b01;
    assign signal_eq_4 = signal_select_249 == signal_const_19;
    assign signal_and_83 = signal_eq_32 & signal_eq_4;
    assign signal_mux_72 = signal_and_83 ? signal_cat_17 : signal_const_9;
    assign signal_or_110 = signal_mux_72 | signal_and_82;
    assign signal_select_208 = signal_or_110[15:15];
    assign signal_or_111 = signal_select_208 | signal_and_81;
    assign signal_wire_5 = th$staged$value;
    assign signal_select_209 = signal_wire_5[15:15];
    assign signal_wire_6 = pin_out;
    assign signal_select_210 = signal_wire_6[15:15];
    assign signal_select_211 = signal_wire_7[15:15];
    assign signal_mux_73 = signal_select_211 ? signal_select_209 : signal_select_210;
    assign signal_const_21 = 2'b11;
    assign signal_eq_5 = signal_select_249 == signal_const_21;
    assign signal_and_84 = signal_eq_32 & signal_eq_5;
    assign signal_mux_74 = signal_and_84 ? signal_cat_17 : signal_const_9;
    assign signal_select_212 = signal_mux_74[15:15];
    assign signal_and_85 = signal_select_212 & signal_mux_73;
    assign signal_select_213 = signal_mux_81[15:8];
    assign signal_select_214 = signal_mux_81[7:0];
    assign signal_cat_5 = { signal_select_214,
                            signal_select_213 };
    assign signal_select_215 = signal_mux_80[15:12];
    assign signal_select_216 = signal_mux_80[11:0];
    assign signal_cat_6 = { signal_select_216,
                            signal_select_215 };
    assign signal_select_217 = signal_mux_79[15:14];
    assign signal_select_218 = signal_mux_79[13:0];
    assign signal_cat_7 = { signal_select_218,
                            signal_select_217 };
    assign signal_select_219 = out_bits[15:15];
    assign signal_select_220 = out_bits[14:0];
    assign signal_cat_8 = { signal_select_220,
                            signal_select_219 };
    assign signal_select_221 = signal_mux_77[15:8];
    assign signal_cat_9 = { signal_const_6,
                            signal_select_221 };
    assign signal_select_222 = signal_mux_76[15:4];
    assign signal_const_23 = 4'b0000;
    assign signal_cat_10 = { signal_const_23,
                             signal_select_222 };
    assign signal_select_223 = signal_mux_75[15:2];
    assign signal_const_24 = 2'b00;
    assign signal_cat_11 = { signal_const_24,
                             signal_select_223 };
    assign signal_select_224 = signal_wire_28[15:1];
    assign signal_cat_12 = { signal_const_2,
                             signal_select_224 };
    assign signal_select_225 = signal_not_94[0:0];
    assign signal_mux_75 = signal_select_225 ? signal_cat_12 : signal_wire_28;
    assign signal_select_226 = signal_not_94[1:1];
    assign signal_mux_76 = signal_select_226 ? signal_cat_11 : signal_mux_75;
    assign signal_select_227 = signal_not_94[2:2];
    assign signal_mux_77 = signal_select_227 ? signal_cat_10 : signal_mux_76;
    assign signal_select_228 = signal_not_94[3:3];
    assign signal_mux_78 = signal_select_228 ? signal_cat_9 : signal_mux_77;
    assign signal_and_86 = signal_wire_28 & signal_cat_48;
    assign out_bits = signal_select_335 ? signal_mux_78 : signal_and_86;
    assign signal_select_229 = pin[0:0];
    assign signal_mux_79 = signal_select_229 ? signal_cat_8 : out_bits;
    assign signal_select_230 = pin[1:1];
    assign signal_mux_80 = signal_select_230 ? signal_cat_7 : signal_mux_79;
    assign signal_select_231 = pin[2:2];
    assign signal_mux_81 = signal_select_231 ? signal_cat_6 : signal_mux_80;
    assign signal_select_232 = pin[3:3];
    assign signal_mux_82 = signal_select_232 ? signal_cat_5 : signal_mux_81;
    assign signal_not_60 = ~ signal_mux_82;
    assign signal_select_233 = signal_mux_85[15:8];
    assign signal_select_234 = signal_mux_85[7:0];
    assign signal_cat_13 = { signal_select_234,
                             signal_select_233 };
    assign signal_select_235 = signal_mux_84[15:12];
    assign signal_select_236 = signal_mux_84[11:0];
    assign signal_cat_14 = { signal_select_236,
                             signal_select_235 };
    assign signal_select_237 = signal_mux_83[15:14];
    assign signal_select_238 = signal_mux_83[13:0];
    assign signal_cat_15 = { signal_select_238,
                             signal_select_237 };
    assign signal_select_239 = signal_cat_48[15:15];
    assign signal_select_240 = signal_cat_48[14:0];
    assign signal_cat_16 = { signal_select_240,
                             signal_select_239 };
    assign signal_select_241 = pin[0:0];
    assign signal_mux_83 = signal_select_241 ? signal_cat_16 : signal_cat_48;
    assign signal_select_242 = pin[1:1];
    assign signal_mux_84 = signal_select_242 ? signal_cat_15 : signal_mux_83;
    assign signal_select_243 = pin[2:2];
    assign signal_mux_85 = signal_select_243 ? signal_cat_14 : signal_mux_84;
    assign signal_select_244 = pin[3:3];
    assign signal_mux_86 = signal_select_244 ? signal_cat_13 : signal_mux_85;
    assign signal_mux_87 = signal_eq_31 ? signal_mux_86 : signal_const_9;
    assign signal_and_87 = signal_mux_87 & signal_not_60;
    assign signal_and_88 = signal_not_61 & signal_and_96;
    assign signal_and_89 = signal_not_61 & signal_and_98;
    assign signal_and_90 = signal_not_61 & signal_and_100;
    assign signal_and_91 = signal_not_61 & signal_and_102;
    assign signal_and_92 = signal_not_61 & signal_and_105;
    assign signal_and_93 = signal_not_61 & signal_and_108;
    assign signal_and_94 = signal_not_61 & signal_and_111;
    assign signal_not_61 = ~ signal_select_248;
    assign signal_and_95 = signal_not_61 & signal_and_114;
    assign signal_and_96 = signal_not_62 & signal_and_104;
    assign signal_and_97 = signal_select_248 & signal_and_96;
    assign signal_and_98 = signal_not_62 & signal_and_107;
    assign signal_and_99 = signal_select_248 & signal_and_98;
    assign signal_and_100 = signal_not_62 & signal_and_110;
    assign signal_and_101 = signal_select_248 & signal_and_100;
    assign signal_not_62 = ~ signal_select_247;
    assign signal_and_102 = signal_not_62 & signal_and_113;
    assign signal_and_103 = signal_select_248 & signal_and_102;
    assign signal_and_104 = signal_not_63 & signal_not_64;
    assign signal_and_105 = signal_select_247 & signal_and_104;
    assign signal_and_106 = signal_select_248 & signal_and_105;
    assign signal_not_63 = ~ signal_select_246;
    assign signal_and_107 = signal_not_63 & signal_select_245;
    assign signal_and_108 = signal_select_247 & signal_and_107;
    assign signal_and_109 = signal_select_248 & signal_and_108;
    assign signal_not_64 = ~ signal_select_245;
    assign signal_and_110 = signal_select_246 & signal_not_64;
    assign signal_and_111 = signal_select_247 & signal_and_110;
    assign signal_and_112 = signal_select_248 & signal_and_111;
    assign signal_select_245 = pin[0:0];
    assign signal_select_246 = pin[1:1];
    assign signal_and_113 = signal_select_246 & signal_select_245;
    assign signal_select_247 = pin[2:2];
    assign signal_and_114 = signal_select_247 & signal_and_113;
    assign signal_select_248 = pin[3:3];
    assign signal_and_115 = signal_select_248 & signal_and_114;
    assign signal_cat_17 = { signal_and_115,
                             signal_and_112,
                             signal_and_109,
                             signal_and_106,
                             signal_and_103,
                             signal_and_101,
                             signal_and_99,
                             signal_and_97,
                             signal_and_95,
                             signal_and_94,
                             signal_and_93,
                             signal_and_92,
                             signal_and_91,
                             signal_and_90,
                             signal_and_89,
                             signal_and_88 };
    assign signal_select_249 = signal_wire_40[22:21];
    assign signal_eq_6 = signal_select_249 == signal_const_24;
    assign signal_and_116 = signal_eq_32 & signal_eq_6;
    assign signal_mux_88 = signal_and_116 ? signal_cat_17 : signal_const_9;
    assign signal_or_112 = signal_mux_88 | signal_and_87;
    assign signal_select_250 = signal_or_112[15:15];
    assign signal_or_113 = signal_select_250 | signal_and_85;
    assign signal_or_114 = signal_or_113 | signal_or_111;
    assign signal_wire_7 = th$staged$mask;
    assign signal_select_251 = signal_wire_7[15:15];
    assign signal_or_115 = signal_select_251 | signal_or_114;
    assign signal_cat_18 = { signal_or_115,
                             signal_or_109,
                             signal_or_105,
                             signal_or_101,
                             signal_or_97,
                             signal_or_93,
                             signal_or_89,
                             signal_or_85,
                             signal_or_81,
                             signal_or_77,
                             signal_or_73,
                             signal_or_69,
                             signal_or_65,
                             signal_or_61,
                             signal_or_57,
                             signal_or_53 };
    assign signal_mux_89 = fresh_snapshot ? signal_const_9 : signal_cat_18;
    assign signal_eq_7 = signal_mux_89 == signal_const_9;
    assign signal_and_117 = signal_eq_7 & signal_eq_3;
    assign signal_and_118 = signal_and_117 & signal_not_27;
    assign signal_not_65 = ~ signal_and_118;
    assign signal_wire_8 = deadline_now;
    assign signal_not_66 = ~ signal_wire_8;
    assign signal_not_67 = ~ signal_or_122;
    assign signal_and_119 = signal_not_67 & signal_not_66;
    assign signal_and_120 = signal_and_119 & signal_not_65;
    assign signal_or_116 = signal_and_120 | signal_and_125;
    assign signal_and_121 = commit_now & signal_or_116;
    assign signal_wire_9 = th$overrun;
    assign signal_or_117 = signal_wire_9 | signal_and_121;
    assign signal_mux_90 = stall ? signal_wire_9 : signal_or_117;
    assign signal_mux_91 = wait_for_deadline ? signal_wire_9 : signal_mux_90;
    assign signal_and_122 = signal_eq_22 & signal_wire_39;
    assign signal_wire_10 = th$relaxed;
    assign signal_or_118 = signal_wire_10 | signal_and_122;
    assign signal_mux_92 = stall ? signal_wire_10 : signal_or_118;
    assign signal_mux_93 = wait_for_deadline ? signal_wire_10 : signal_mux_92;
    assign signal_not_68 = ~ commit_now;
    assign signal_and_123 = signal_or_122 & signal_not_68;
    assign signal_mux_94 = stall ? signal_wire_26 : signal_and_123;
    assign signal_mux_95 = wait_for_deadline ? signal_wire_26 : signal_mux_94;
    assign signal_wire_11 = th$next_dur;
    assign signal_mux_96 = seal ? duration : signal_wire_11;
    assign signal_mux_97 = stall ? signal_wire_11 : signal_mux_96;
    assign signal_mux_98 = wait_for_deadline ? signal_wire_11 : signal_mux_97;
    assign gnd = 1'b0;
    assign signal_wire_12 = th$next_valid;
    assign signal_or_119 = signal_wire_12 | seal;
    assign signal_mux_99 = stall ? signal_wire_12 : signal_or_119;
    assign signal_mux_100 = wait_for_deadline ? gnd : signal_mux_99;
    assign vdd = 1'b1;
    assign seal = has_duration & signal_wire_39;
    assign signal_wire_13 = th$sealed;
    assign signal_or_120 = signal_wire_13 | seal;
    assign signal_mux_101 = stall ? signal_wire_13 : signal_or_120;
    assign signal_mux_102 = wait_for_deadline ? vdd : signal_mux_101;
    assign signal_or_121 = signal_wire_39 | commit_now;
    assign signal_mux_103 = stall ? signal_wire_39 : signal_or_121;
    assign signal_mux_104 = wait_for_deadline ? signal_wire_39 : signal_mux_103;
    assign signal_wire_14 = th$target;
    assign signal_mux_105 = commit_now ? duration : signal_wire_14;
    assign signal_mux_106 = stall ? signal_wire_14 : signal_mux_105;
    assign signal_mux_107 = wait_for_deadline ? signal_wire_14 : signal_mux_106;
    assign signal_wire_15 = th$elapsed;
    assign signal_mux_108 = fresh_snapshot ? signal_const_9 : signal_wire_15;
    assign signal_lt = signal_mux_108 < duration;
    assign signal_not_69 = ~ signal_lt;
    assign signal_select_252 = signal_wire_40[23:8];
    assign signal_select_253 = signal_select_255[1:0];
    always @* begin
        case (signal_select_253)
        0:
            signal_mux_109 <= signal_wire_31;
        1:
            signal_mux_109 <= signal_wire_30;
        2:
            signal_mux_109 <= signal_wire_29;
        default:
            signal_mux_109 <= signal_wire_28;
        endcase
    end
    assign signal_cat_19 = { signal_const_6,
                             signal_select_255 };
    assign signal_const_33 = 8'b11111100;
    assign signal_lt_1 = signal_select_255 < signal_const_33;
    assign signal_not_70 = ~ signal_lt_1;
    assign signal_mux_110 = signal_not_70 ? signal_mux_109 : signal_cat_19;
    assign duration = signal_eq_35 ? signal_select_252 : signal_mux_110;
    assign signal_eq_8 = duration == signal_const_9;
    assign signal_not_71 = ~ signal_eq_8;
    assign signal_not_72 = ~ signal_or_122;
    assign signal_and_124 = signal_not_72 & signal_not_71;
    assign signal_and_125 = signal_and_124 & signal_not_69;
    assign signal_not_73 = ~ signal_wire_39;
    assign signal_and_126 = signal_eq_22 & signal_not_73;
    assign signal_not_74 = ~ fresh_snapshot;
    assign signal_and_127 = signal_wire_26 & signal_not_74;
    assign signal_or_122 = signal_and_127 | signal_and_126;
    assign signal_or_123 = signal_or_122 | signal_and_125;
    assign signal_and_128 = commit_now & signal_or_123;
    assign signal_mux_111 = signal_and_128 ? signal_const_9 : signal_mux_108;
    assign signal_mux_112 = stall ? signal_wire_15 : signal_mux_111;
    assign signal_mux_113 = wait_for_deadline ? signal_wire_15 : signal_mux_112;
    assign signal_wire_16 = clock_base;
    assign signal_select_254 = signal_wire_40[26:24];
    assign signal_add_2 = signal_select_254 + signal_wire_16;
    assign signal_mux_114 = signal_eq_24 ? signal_add_2 : signal_wire_17;
    assign signal_mux_115 = fresh_snapshot ? signal_const_1 : signal_mux_114;
    assign signal_wire_17 = th$staged$clock;
    assign signal_wire_18 = th$clock;
    assign signal_and_129 = fresh_snapshot & signal_wire_19;
    assign signal_mux_116 = signal_and_129 ? signal_wire_17 : signal_wire_18;
    assign signal_wire_19 = th$staged$clock_valid;
    assign signal_or_124 = signal_wire_19 | signal_eq_24;
    assign signal_mux_117 = fresh_snapshot ? signal_const_2 : signal_or_124;
    assign signal_not_75 = ~ signal_wire_39;
    assign signal_select_255 = signal_wire_40[7:0];
    assign signal_eq_9 = signal_select_255 == signal_const_6;
    assign signal_not_76 = ~ signal_eq_9;
    assign signal_or_125 = signal_eq_35 | signal_not_76;
    assign signal_not_77 = ~ signal_or_184;
    assign has_duration = signal_not_77 & signal_or_125;
    assign commit_now = has_duration & signal_not_75;
    assign signal_and_130 = commit_now & signal_mux_117;
    assign signal_mux_118 = signal_and_130 ? signal_mux_115 : signal_mux_116;
    assign signal_mux_119 = stall ? signal_wire_18 : signal_mux_118;
    assign signal_mux_120 = wait_for_deadline ? signal_wire_18 : signal_mux_119;
    assign signal_eq_10 = signal_mux_181 == signal_const_21;
    assign signal_and_131 = signal_or_152 & signal_eq_10;
    assign signal_mux_121 = signal_and_131 ? signal_mux_175 : signal_wire_28;
    assign signal_mux_122 = stall ? signal_wire_28 : signal_mux_121;
    assign signal_mux_123 = wait_for_deadline ? signal_wire_28 : signal_mux_122;
    assign signal_eq_11 = signal_mux_181 == signal_const_15;
    assign signal_and_132 = signal_or_152 & signal_eq_11;
    assign signal_mux_124 = signal_and_132 ? signal_mux_175 : signal_wire_29;
    assign signal_mux_125 = stall ? signal_wire_29 : signal_mux_124;
    assign signal_mux_126 = wait_for_deadline ? signal_wire_29 : signal_mux_125;
    assign signal_eq_12 = signal_mux_181 == signal_const_19;
    assign signal_and_133 = signal_or_152 & signal_eq_12;
    assign signal_mux_127 = signal_and_133 ? signal_mux_175 : signal_wire_30;
    assign signal_mux_128 = stall ? signal_wire_30 : signal_mux_127;
    assign signal_mux_129 = wait_for_deadline ? signal_wire_30 : signal_mux_128;
    assign signal_select_256 = signal_wire_40[24:9];
    assign signal_select_257 = signal_mux_132[15:8];
    assign signal_cat_20 = { signal_const_6,
                             signal_select_257 };
    assign signal_select_258 = signal_mux_131[15:4];
    assign signal_cat_21 = { signal_const_23,
                             signal_select_258 };
    assign signal_select_259 = signal_mux_130[15:2];
    assign signal_cat_22 = { signal_const_24,
                             signal_select_259 };
    assign signal_select_260 = signal_mux_140[15:1];
    assign signal_cat_23 = { signal_const_2,
                             signal_select_260 };
    assign signal_select_261 = signal_select_272[0:0];
    assign signal_mux_130 = signal_select_261 ? signal_cat_23 : signal_mux_140;
    assign signal_select_262 = signal_select_272[1:1];
    assign signal_mux_131 = signal_select_262 ? signal_cat_22 : signal_mux_130;
    assign signal_select_263 = signal_select_272[2:2];
    assign signal_mux_132 = signal_select_263 ? signal_cat_21 : signal_mux_131;
    assign signal_select_264 = signal_select_272[3:3];
    assign signal_mux_133 = signal_select_264 ? signal_cat_20 : signal_mux_132;
    assign signal_select_265 = signal_mux_136[7:0];
    assign signal_cat_24 = { signal_select_265,
                             signal_const_6 };
    assign signal_select_266 = signal_mux_135[11:0];
    assign signal_cat_25 = { signal_select_266,
                             signal_const_23 };
    assign signal_select_267 = signal_mux_134[13:0];
    assign signal_cat_26 = { signal_select_267,
                             signal_const_24 };
    assign signal_select_268 = signal_mux_140[14:0];
    assign signal_cat_27 = { signal_select_268,
                             signal_const_2 };
    assign signal_select_269 = signal_select_272[0:0];
    assign signal_mux_134 = signal_select_269 ? signal_cat_27 : signal_mux_140;
    assign signal_select_270 = signal_select_272[1:1];
    assign signal_mux_135 = signal_select_270 ? signal_cat_26 : signal_mux_134;
    assign signal_select_271 = signal_select_272[2:2];
    assign signal_mux_136 = signal_select_271 ? signal_cat_25 : signal_mux_135;
    assign signal_select_272 = signal_mux_139[3:0];
    assign signal_select_273 = signal_select_272[3:3];
    assign signal_mux_137 = signal_select_273 ? signal_cat_24 : signal_mux_136;
    assign signal_xor = signal_mux_140 ^ signal_mux_139;
    assign signal_or_126 = signal_mux_140 | signal_mux_139;
    assign signal_and_134 = signal_mux_140 & signal_mux_139;
    assign signal_sub = signal_mux_140 - signal_mux_139;
    assign signal_select_274 = signal_wire_40[17:8];
    assign signal_const_48 = 6'b000000;
    assign signal_cat_28 = { signal_const_48,
                             signal_select_274 };
    assign signal_select_275 = signal_wire_40[9:8];
    always @* begin
        case (signal_select_275)
        0:
            signal_mux_138 <= signal_wire_31;
        1:
            signal_mux_138 <= signal_wire_30;
        2:
            signal_mux_138 <= signal_wire_29;
        default:
            signal_mux_138 <= signal_wire_28;
        endcase
    end
    assign signal_select_276 = signal_wire_40[18:18];
    assign signal_mux_139 = signal_select_276 ? signal_cat_28 : signal_mux_138;
    assign signal_select_277 = signal_wire_40[20:19];
    always @* begin
        case (signal_select_277)
        0:
            signal_mux_140 <= signal_wire_31;
        1:
            signal_mux_140 <= signal_wire_30;
        2:
            signal_mux_140 <= signal_wire_29;
        default:
            signal_mux_140 <= signal_wire_28;
        endcase
    end
    assign signal_add_3 = signal_mux_140 + signal_mux_139;
    always @* begin
        case (signal_select_363)
        0:
            alu_result <= signal_add_3;
        1:
            alu_result <= signal_sub;
        2:
            alu_result <= signal_and_134;
        3:
            alu_result <= signal_or_126;
        4:
            alu_result <= signal_xor;
        5:
            alu_result <= signal_mux_137;
        default:
            alu_result <= signal_mux_133;
        endcase
    end
    assign signal_mux_141 = signal_eq_34 ? signal_select_256 : alu_result;
    assign signal_select_278 = signal_mux_144[7:0];
    assign signal_cat_29 = { signal_select_278,
                             signal_const_6 };
    assign signal_select_279 = signal_mux_143[11:0];
    assign signal_cat_30 = { signal_select_279,
                             signal_const_23 };
    assign signal_select_280 = signal_mux_142[13:0];
    assign signal_cat_31 = { signal_select_280,
                             signal_const_24 };
    assign signal_select_281 = signal_wire_28[14:0];
    assign signal_cat_32 = { signal_select_281,
                             signal_const_2 };
    assign signal_select_282 = signal_select_332[0:0];
    assign signal_mux_142 = signal_select_282 ? signal_cat_32 : signal_wire_28;
    assign signal_select_283 = signal_select_332[1:1];
    assign signal_mux_143 = signal_select_283 ? signal_cat_31 : signal_mux_142;
    assign signal_select_284 = signal_select_332[2:2];
    assign signal_mux_144 = signal_select_284 ? signal_cat_30 : signal_mux_143;
    assign signal_select_285 = signal_select_332[3:3];
    assign signal_mux_145 = signal_select_285 ? signal_cat_29 : signal_mux_144;
    assign signal_select_286 = signal_mux_145[14:0];
    assign signal_cat_33 = { signal_select_286,
                             signal_const_2 };
    assign signal_select_287 = signal_mux_148[15:8];
    assign signal_cat_34 = { signal_const_6,
                             signal_select_287 };
    assign signal_select_288 = signal_mux_147[15:4];
    assign signal_cat_35 = { signal_const_23,
                             signal_select_288 };
    assign signal_select_289 = signal_mux_146[15:2];
    assign signal_cat_36 = { signal_const_24,
                             signal_select_289 };
    assign signal_select_290 = signal_wire_28[15:1];
    assign signal_cat_37 = { signal_const_2,
                             signal_select_290 };
    assign signal_select_291 = signal_select_332[0:0];
    assign signal_mux_146 = signal_select_291 ? signal_cat_37 : signal_wire_28;
    assign signal_select_292 = signal_select_332[1:1];
    assign signal_mux_147 = signal_select_292 ? signal_cat_36 : signal_mux_146;
    assign signal_select_293 = signal_select_332[2:2];
    assign signal_mux_148 = signal_select_293 ? signal_cat_35 : signal_mux_147;
    assign signal_select_294 = signal_select_332[3:3];
    assign signal_mux_149 = signal_select_294 ? signal_cat_34 : signal_mux_148;
    assign signal_select_295 = signal_mux_149[15:1];
    assign signal_cat_38 = { signal_const_2,
                             signal_select_295 };
    assign signal_mux_150 = signal_select_335 ? signal_cat_33 : signal_cat_38;
    assign signal_select_296 = signal_mux_153[7:0];
    assign signal_cat_39 = { signal_select_296,
                             signal_const_6 };
    assign signal_select_297 = signal_mux_152[11:0];
    assign signal_cat_40 = { signal_select_297,
                             signal_const_23 };
    assign signal_select_298 = signal_mux_151[13:0];
    assign signal_cat_41 = { signal_select_298,
                             signal_const_24 };
    assign signal_select_299 = signal_wire_29[14:0];
    assign signal_cat_42 = { signal_select_299,
                             signal_const_2 };
    assign signal_select_300 = signal_select_332[0:0];
    assign signal_mux_151 = signal_select_300 ? signal_cat_42 : signal_wire_29;
    assign signal_select_301 = signal_select_332[1:1];
    assign signal_mux_152 = signal_select_301 ? signal_cat_41 : signal_mux_151;
    assign signal_select_302 = signal_select_332[2:2];
    assign signal_mux_153 = signal_select_302 ? signal_cat_40 : signal_mux_152;
    assign signal_select_303 = signal_select_332[3:3];
    assign signal_mux_154 = signal_select_303 ? signal_cat_39 : signal_mux_153;
    assign signal_select_304 = signal_mux_154[14:0];
    assign signal_cat_43 = { signal_select_304,
                             signal_const_2 };
    assign signal_or_127 = signal_cat_43 | in_bits;
    assign signal_select_305 = signal_mux_161[7:0];
    assign signal_cat_44 = { signal_select_305,
                             signal_const_6 };
    assign signal_select_306 = signal_mux_160[11:0];
    assign signal_cat_45 = { signal_select_306,
                             signal_const_23 };
    assign signal_select_307 = signal_mux_159[13:0];
    assign signal_cat_46 = { signal_select_307,
                             signal_const_24 };
    assign signal_select_308 = in_bits[14:0];
    assign signal_cat_47 = { signal_select_308,
                             signal_const_2 };
    assign signal_lt_2 = signal_select_332 < signal_const_23;
    assign signal_not_78 = ~ signal_lt_2;
    assign signal_const_69 = 4'b0001;
    assign signal_lt_3 = signal_select_332 < signal_const_69;
    assign signal_not_79 = ~ signal_lt_3;
    assign signal_const_70 = 4'b0010;
    assign signal_lt_4 = signal_select_332 < signal_const_70;
    assign signal_not_80 = ~ signal_lt_4;
    assign signal_const_71 = 4'b0011;
    assign signal_lt_5 = signal_select_332 < signal_const_71;
    assign signal_not_81 = ~ signal_lt_5;
    assign signal_const_72 = 4'b0100;
    assign signal_lt_6 = signal_select_332 < signal_const_72;
    assign signal_not_82 = ~ signal_lt_6;
    assign signal_const_73 = 4'b0101;
    assign signal_lt_7 = signal_select_332 < signal_const_73;
    assign signal_not_83 = ~ signal_lt_7;
    assign signal_const_74 = 4'b0110;
    assign signal_lt_8 = signal_select_332 < signal_const_74;
    assign signal_not_84 = ~ signal_lt_8;
    assign signal_const_75 = 4'b0111;
    assign signal_lt_9 = signal_select_332 < signal_const_75;
    assign signal_not_85 = ~ signal_lt_9;
    assign signal_const_76 = 4'b1000;
    assign signal_lt_10 = signal_select_332 < signal_const_76;
    assign signal_not_86 = ~ signal_lt_10;
    assign signal_const_77 = 4'b1001;
    assign signal_lt_11 = signal_select_332 < signal_const_77;
    assign signal_not_87 = ~ signal_lt_11;
    assign signal_const_78 = 4'b1010;
    assign signal_lt_12 = signal_select_332 < signal_const_78;
    assign signal_not_88 = ~ signal_lt_12;
    assign signal_const_79 = 4'b1011;
    assign signal_lt_13 = signal_select_332 < signal_const_79;
    assign signal_not_89 = ~ signal_lt_13;
    assign signal_const_80 = 4'b1100;
    assign signal_lt_14 = signal_select_332 < signal_const_80;
    assign signal_not_90 = ~ signal_lt_14;
    assign signal_const_81 = 4'b1101;
    assign signal_lt_15 = signal_select_332 < signal_const_81;
    assign signal_not_91 = ~ signal_lt_15;
    assign signal_const_82 = 4'b1110;
    assign signal_lt_16 = signal_select_332 < signal_const_82;
    assign signal_not_92 = ~ signal_lt_16;
    assign signal_const_83 = 4'b1111;
    assign signal_lt_17 = signal_select_332 < signal_const_83;
    assign signal_not_93 = ~ signal_lt_17;
    assign signal_cat_48 = { signal_not_93,
                             signal_not_92,
                             signal_not_91,
                             signal_not_90,
                             signal_not_89,
                             signal_not_88,
                             signal_not_87,
                             signal_not_86,
                             signal_not_85,
                             signal_not_84,
                             signal_not_83,
                             signal_not_82,
                             signal_not_81,
                             signal_not_80,
                             signal_not_79,
                             signal_not_78 };
    assign signal_select_309 = signal_mux_157[15:8];
    assign signal_select_310 = signal_mux_157[7:0];
    assign signal_cat_49 = { signal_select_310,
                             signal_select_309 };
    assign signal_select_311 = signal_mux_156[15:4];
    assign signal_select_312 = signal_mux_156[3:0];
    assign signal_cat_50 = { signal_select_312,
                             signal_select_311 };
    assign signal_select_313 = signal_mux_155[15:2];
    assign signal_select_314 = signal_mux_155[1:0];
    assign signal_cat_51 = { signal_select_314,
                             signal_select_313 };
    assign signal_select_315 = signal_mux_187[15:1];
    assign signal_select_316 = signal_mux_187[0:0];
    assign signal_cat_52 = { signal_select_316,
                             signal_select_315 };
    assign signal_select_317 = pin[0:0];
    assign signal_mux_155 = signal_select_317 ? signal_cat_52 : signal_mux_187;
    assign signal_select_318 = pin[1:1];
    assign signal_mux_156 = signal_select_318 ? signal_cat_51 : signal_mux_155;
    assign signal_select_319 = pin[2:2];
    assign signal_mux_157 = signal_select_319 ? signal_cat_50 : signal_mux_156;
    assign signal_select_320 = pin[3:3];
    assign signal_mux_158 = signal_select_320 ? signal_cat_49 : signal_mux_157;
    assign in_bits = signal_mux_158 & signal_cat_48;
    assign signal_select_321 = signal_not_94[0:0];
    assign signal_mux_159 = signal_select_321 ? signal_cat_47 : in_bits;
    assign signal_select_322 = signal_not_94[1:1];
    assign signal_mux_160 = signal_select_322 ? signal_cat_46 : signal_mux_159;
    assign signal_select_323 = signal_not_94[2:2];
    assign signal_mux_161 = signal_select_323 ? signal_cat_45 : signal_mux_160;
    assign signal_not_94 = ~ signal_select_332;
    assign signal_select_324 = signal_not_94[3:3];
    assign signal_mux_162 = signal_select_324 ? signal_cat_44 : signal_mux_161;
    assign signal_select_325 = signal_mux_165[15:8];
    assign signal_cat_53 = { signal_const_6,
                             signal_select_325 };
    assign signal_select_326 = signal_mux_164[15:4];
    assign signal_cat_54 = { signal_const_23,
                             signal_select_326 };
    assign signal_select_327 = signal_mux_163[15:2];
    assign signal_cat_55 = { signal_const_24,
                             signal_select_327 };
    assign signal_select_328 = signal_wire_29[15:1];
    assign signal_cat_56 = { signal_const_2,
                             signal_select_328 };
    assign signal_select_329 = signal_select_332[0:0];
    assign signal_mux_163 = signal_select_329 ? signal_cat_56 : signal_wire_29;
    assign signal_select_330 = signal_select_332[1:1];
    assign signal_mux_164 = signal_select_330 ? signal_cat_55 : signal_mux_163;
    assign signal_select_331 = signal_select_332[2:2];
    assign signal_mux_165 = signal_select_331 ? signal_cat_54 : signal_mux_164;
    assign signal_select_332 = signal_wire_40[22:19];
    assign signal_select_333 = signal_select_332[3:3];
    assign signal_mux_166 = signal_select_333 ? signal_cat_53 : signal_mux_165;
    assign signal_select_334 = signal_mux_166[15:1];
    assign signal_cat_57 = { signal_const_2,
                             signal_select_334 };
    assign signal_or_128 = signal_cat_57 | signal_mux_162;
    assign signal_select_335 = signal_wire_40[18:18];
    assign signal_mux_167 = signal_select_335 ? signal_or_127 : signal_or_128;
    assign signal_mux_168 = signal_eq_31 ? signal_mux_150 : signal_mux_167;
    assign signal_mux_169 = signal_or_133 ? signal_mux_141 : signal_mux_168;
    assign signal_wire_20 = cfg_rdata;
    assign signal_mux_170 = signal_eq_28 ? signal_sub_1 : signal_wire_20;
    assign signal_wire_21 = pull_data;
    assign signal_const_89 = 10'b0000000001;
    assign signal_add_4 = signal_wire_22 + signal_const_89;
    assign signal_cat_58 = { signal_const_48,
                             signal_add_4 };
    assign signal_mux_171 = signal_eq_40 ? signal_wire_21 : signal_cat_58;
    assign signal_mux_172 = signal_or_130 ? signal_mux_170 : signal_mux_171;
    assign signal_mux_173 = signal_or_134 ? signal_mux_169 : signal_mux_172;
    assign signal_const_91 = 16'b0000000000000001;
    assign signal_add_5 = signal_mux_189 + signal_const_91;
    assign signal_mux_174 = signal_or_135 ? signal_mux_173 : signal_add_5;
    assign signal_or_129 = signal_eq_40 | signal_eq_26;
    assign signal_or_130 = signal_eq_28 | signal_eq_42;
    assign signal_or_131 = signal_or_130 | signal_or_129;
    assign signal_or_132 = signal_eq_31 | signal_eq_46;
    assign signal_or_133 = signal_eq_34 | signal_and_145;
    assign signal_or_134 = signal_or_133 | signal_or_132;
    assign signal_or_135 = signal_or_134 | signal_or_131;
    assign signal_or_136 = signal_or_135 | signal_and_135;
    assign signal_mux_175 = signal_or_136 ? signal_mux_174 : signal_const_9;
    assign signal_select_336 = signal_wire_40[26:25];
    assign signal_select_337 = signal_wire_40[22:21];
    assign signal_mux_176 = signal_eq_34 ? signal_select_336 : signal_select_337;
    assign signal_mux_177 = signal_eq_31 ? signal_const_21 : signal_const_15;
    assign signal_mux_178 = signal_or_142 ? signal_mux_176 : signal_mux_177;
    assign signal_mux_179 = signal_or_139 ? signal_select_361 : signal_select_360;
    assign signal_mux_180 = signal_or_143 ? signal_mux_178 : signal_mux_179;
    assign signal_or_137 = signal_eq_28 | signal_eq_42;
    assign signal_or_138 = signal_or_137 | signal_eq_40;
    assign signal_or_139 = signal_or_138 | signal_eq_26;
    assign signal_or_140 = signal_or_139 | signal_and_135;
    assign signal_or_141 = signal_eq_31 | signal_eq_46;
    assign signal_or_142 = signal_eq_34 | signal_and_145;
    assign signal_or_143 = signal_or_142 | signal_or_141;
    assign signal_or_144 = signal_or_143 | signal_or_140;
    assign signal_mux_181 = signal_or_144 ? signal_mux_180 : signal_const_24;
    assign signal_eq_13 = signal_mux_181 == signal_const_24;
    assign signal_select_338 = signal_wire_40[19:19];
    assign signal_and_135 = signal_or_185 & signal_select_338;
    assign signal_or_145 = signal_eq_34 | signal_and_145;
    assign signal_or_146 = signal_or_145 | signal_eq_31;
    assign signal_or_147 = signal_or_146 | signal_eq_46;
    assign signal_or_148 = signal_or_147 | signal_eq_28;
    assign signal_or_149 = signal_or_148 | signal_eq_42;
    assign signal_or_150 = signal_or_149 | signal_eq_40;
    assign signal_or_151 = signal_or_150 | signal_eq_26;
    assign signal_or_152 = signal_or_151 | signal_and_135;
    assign signal_and_136 = signal_or_152 & signal_eq_13;
    assign signal_mux_182 = signal_and_136 ? signal_mux_175 : signal_wire_31;
    assign signal_mux_183 = stall ? signal_wire_31 : signal_mux_182;
    assign signal_mux_184 = wait_for_deadline ? signal_wire_31 : signal_mux_183;
    assign signal_select_339 = signal_mux_190[9:0];
    assign signal_select_340 = signal_wire_40[17:8];
    assign signal_mux_185 = signal_eq_25 ? signal_select_339 : signal_select_340;
    assign signal_wire_22 = th$pc;
    assign signal_add_6 = signal_wire_22 + signal_const_89;
    assign signal_not_95 = ~ signal_wire_37;
    assign signal_not_96 = ~ signal_wire_36;
    assign signal_select_341 = signal_wire_40[23:23];
    assign signal_mux_186 = signal_select_341 ? signal_not_95 : signal_not_96;
    assign signal_eq_14 = signal_mux_186 == signal_select_342;
    assign signal_and_137 = signal_eq_27 & signal_eq_14;
    assign signal_not_97 = ~ fresh_snapshot;
    assign signal_wire_23 = th$ev;
    assign signal_and_138 = signal_wire_23 & signal_not_97;
    assign signal_eq_15 = signal_and_138 == signal_select_342;
    assign signal_and_139 = signal_eq_44 & signal_eq_15;
    assign signal_select_342 = signal_wire_40[22:22];
    assign signal_select_343 = signal_mux_187[15:15];
    assign signal_select_344 = signal_mux_187[14:14];
    assign signal_select_345 = signal_mux_187[13:13];
    assign signal_select_346 = signal_mux_187[12:12];
    assign signal_select_347 = signal_mux_187[11:11];
    assign signal_select_348 = signal_mux_187[10:10];
    assign signal_select_349 = signal_mux_187[9:9];
    assign signal_select_350 = signal_mux_187[8:8];
    assign signal_select_351 = signal_mux_187[7:7];
    assign signal_select_352 = signal_mux_187[6:6];
    assign signal_select_353 = signal_mux_187[5:5];
    assign signal_select_354 = signal_mux_187[4:4];
    assign signal_select_355 = signal_mux_187[3:3];
    assign signal_select_356 = signal_mux_187[2:2];
    assign signal_select_357 = signal_mux_187[1:1];
    assign signal_wire_24 = pin_in;
    assign signal_wire_25 = th$snapshot;
    assign signal_wire_26 = th$fresh;
    assign signal_not_98 = ~ signal_wire_39;
    assign signal_and_140 = signal_or_190 & signal_not_98;
    assign fresh_snapshot = signal_and_140 & signal_wire_26;
    assign signal_mux_187 = fresh_snapshot ? signal_wire_24 : signal_wire_25;
    assign signal_select_358 = signal_mux_187[0:0];
    assign signal_wire_27 = pin_base;
    assign signal_select_359 = signal_wire_40[26:23];
    assign pin = signal_select_359 + signal_wire_27;
    always @* begin
        case (pin)
        0:
            signal_mux_188 <= signal_select_358;
        1:
            signal_mux_188 <= signal_select_357;
        2:
            signal_mux_188 <= signal_select_356;
        3:
            signal_mux_188 <= signal_select_355;
        4:
            signal_mux_188 <= signal_select_354;
        5:
            signal_mux_188 <= signal_select_353;
        6:
            signal_mux_188 <= signal_select_352;
        7:
            signal_mux_188 <= signal_select_351;
        8:
            signal_mux_188 <= signal_select_350;
        9:
            signal_mux_188 <= signal_select_349;
        10:
            signal_mux_188 <= signal_select_348;
        11:
            signal_mux_188 <= signal_select_347;
        12:
            signal_mux_188 <= signal_select_346;
        13:
            signal_mux_188 <= signal_select_345;
        14:
            signal_mux_188 <= signal_select_344;
        default:
            signal_mux_188 <= signal_select_343;
        endcase
    end
    assign signal_eq_16 = signal_mux_188 == signal_select_342;
    assign signal_and_141 = signal_eq_45 & signal_eq_16;
    assign signal_sub_1 = signal_mux_190 - signal_const_91;
    assign signal_eq_17 = signal_sub_1 == signal_const_9;
    assign signal_not_99 = ~ signal_eq_17;
    assign signal_and_142 = signal_eq_28 & signal_not_99;
    assign signal_eq_18 = signal_mux_190 == signal_const_9;
    assign signal_not_100 = ~ signal_eq_18;
    assign signal_eq_19 = signal_mux_190 == signal_const_9;
    assign signal_lt_18 = signal_mux_190 < signal_mux_189;
    assign signal_not_101 = ~ signal_lt_18;
    assign signal_lt_19 = signal_mux_190 < signal_mux_189;
    assign signal_eq_20 = signal_mux_190 == signal_mux_189;
    assign signal_not_102 = ~ signal_eq_20;
    assign signal_select_360 = signal_wire_40[21:20];
    always @* begin
        case (signal_select_360)
        0:
            signal_mux_189 <= signal_wire_31;
        1:
            signal_mux_189 <= signal_wire_30;
        2:
            signal_mux_189 <= signal_wire_29;
        default:
            signal_mux_189 <= signal_wire_28;
        endcase
    end
    assign signal_wire_28 = th$regs_3;
    assign signal_wire_29 = th$regs_2;
    assign signal_wire_30 = th$regs_1;
    assign signal_wire_31 = th$regs_0;
    assign signal_select_361 = signal_wire_40[23:22];
    always @* begin
        case (signal_select_361)
        0:
            signal_mux_190 <= signal_wire_31;
        1:
            signal_mux_190 <= signal_wire_30;
        2:
            signal_mux_190 <= signal_wire_29;
        default:
            signal_mux_190 <= signal_wire_28;
        endcase
    end
    assign signal_eq_21 = signal_mux_190 == signal_mux_189;
    always @* begin
        case (signal_select_362)
        0:
            signal_mux_191 <= signal_eq_21;
        1:
            signal_mux_191 <= signal_not_102;
        2:
            signal_mux_191 <= signal_lt_19;
        3:
            signal_mux_191 <= signal_not_101;
        4:
            signal_mux_191 <= signal_eq_19;
        default:
            signal_mux_191 <= signal_not_100;
        endcase
    end
    assign signal_and_143 = signal_and_144 & signal_mux_191;
    assign signal_or_153 = signal_eq_30 | signal_eq_26;
    assign signal_or_154 = signal_or_153 | signal_eq_25;
    assign signal_or_155 = signal_or_154 | signal_and_143;
    assign signal_or_156 = signal_or_155 | signal_and_142;
    assign signal_or_157 = signal_or_156 | signal_and_141;
    assign signal_or_158 = signal_or_157 | signal_and_139;
    assign taken = signal_or_158 | signal_and_137;
    assign signal_mux_192 = taken ? signal_mux_185 : signal_add_6;
    assign signal_mux_193 = signal_or_184 ? signal_wire_22 : signal_mux_192;
    assign signal_mux_194 = stall ? signal_wire_22 : signal_mux_193;
    assign signal_mux_195 = wait_for_deadline ? signal_wire_22 : signal_mux_194;
    assign signal_wire_32 = th$fault;
    assign signal_or_159 = signal_wire_32 | op_illegal;
    assign signal_mux_196 = stall ? signal_wire_32 : signal_or_159;
    assign signal_mux_197 = wait_for_deadline ? signal_wire_32 : signal_mux_196;
    assign signal_wire_33 = th$halted;
    assign signal_const_102 = 5'b10001;
    assign signal_eq_22 = opcode == signal_const_102;
    assign signal_const_103 = 5'b11000;
    assign signal_eq_23 = opcode == signal_const_103;
    assign signal_const_104 = 5'b01100;
    assign signal_eq_24 = opcode == signal_const_104;
    assign signal_const_105 = 5'b10101;
    assign signal_eq_25 = opcode == signal_const_105;
    assign signal_const_106 = 5'b10100;
    assign signal_eq_26 = opcode == signal_const_106;
    assign signal_const_107 = 5'b10011;
    assign signal_eq_27 = opcode == signal_const_107;
    assign signal_const_108 = 5'b01001;
    assign signal_eq_28 = opcode == signal_const_108;
    assign signal_const_109 = 3'b110;
    assign signal_select_362 = signal_wire_40[26:24];
    assign signal_lt_20 = signal_select_362 < signal_const_109;
    assign signal_const_110 = 5'b01000;
    assign signal_eq_29 = opcode == signal_const_110;
    assign signal_and_144 = signal_eq_29 & signal_lt_20;
    assign signal_const_111 = 5'b00111;
    assign signal_eq_30 = opcode == signal_const_111;
    assign signal_const_112 = 5'b00101;
    assign signal_eq_31 = opcode == signal_const_112;
    assign signal_const_113 = 5'b00100;
    assign signal_eq_32 = opcode == signal_const_113;
    assign signal_select_363 = signal_wire_40[26:23];
    assign signal_lt_21 = signal_select_363 < signal_const_75;
    assign signal_const_115 = 5'b00011;
    assign signal_eq_33 = opcode == signal_const_115;
    assign signal_and_145 = signal_eq_33 & signal_lt_21;
    assign signal_const_116 = 5'b00010;
    assign signal_eq_34 = opcode == signal_const_116;
    assign signal_const_117 = 5'b00001;
    assign signal_eq_35 = opcode == signal_const_117;
    assign signal_const_118 = 5'b00000;
    assign signal_eq_36 = opcode == signal_const_118;
    assign signal_or_160 = signal_eq_36 | signal_eq_35;
    assign signal_or_161 = signal_or_160 | signal_eq_34;
    assign signal_or_162 = signal_or_161 | signal_and_145;
    assign signal_or_163 = signal_or_162 | signal_eq_32;
    assign signal_or_164 = signal_or_163 | signal_eq_31;
    assign signal_or_165 = signal_or_164 | signal_eq_46;
    assign signal_or_166 = signal_or_165 | signal_eq_30;
    assign signal_or_167 = signal_or_166 | signal_and_144;
    assign signal_or_168 = signal_or_167 | signal_eq_28;
    assign signal_or_169 = signal_or_168 | signal_eq_45;
    assign signal_or_170 = signal_or_169 | signal_eq_44;
    assign signal_or_171 = signal_or_170 | signal_eq_27;
    assign signal_or_172 = signal_or_171 | signal_eq_26;
    assign signal_or_173 = signal_or_172 | signal_eq_25;
    assign signal_or_174 = signal_or_173 | signal_eq_39;
    assign signal_or_175 = signal_or_174 | signal_eq_38;
    assign signal_or_176 = signal_or_175 | signal_eq_24;
    assign signal_or_177 = signal_or_176 | signal_eq_43;
    assign signal_or_178 = signal_or_177 | signal_eq_42;
    assign signal_or_179 = signal_or_178 | signal_eq_23;
    assign signal_or_180 = signal_or_179 | signal_eq_41;
    assign signal_or_181 = signal_or_180 | signal_eq_40;
    assign signal_or_182 = signal_or_181 | signal_eq_22;
    assign signal_or_183 = signal_or_182 | signal_eq_37;
    assign op_illegal = ~ signal_or_183;
    assign signal_const_119 = 5'b10010;
    assign signal_eq_37 = opcode == signal_const_119;
    assign signal_or_184 = signal_eq_37 | op_illegal;
    assign signal_mux_198 = stall ? signal_wire_33 : signal_or_184;
    assign signal_mux_199 = wait_for_deadline ? signal_wire_33 : signal_mux_198;
    assign signal_wire_34 = th$enabled;
    assign signal_wire_35 = program_busy;
    assign signal_const_120 = 5'b10111;
    assign signal_eq_38 = opcode == signal_const_120;
    assign signal_const_121 = 5'b10110;
    assign signal_eq_39 = opcode == signal_const_121;
    assign signal_or_185 = signal_eq_39 | signal_eq_38;
    assign signal_and_146 = signal_or_185 & signal_wire_35;
    assign signal_wire_36 = pull_empty;
    assign signal_const_122 = 5'b10000;
    assign signal_eq_40 = opcode == signal_const_122;
    assign signal_and_147 = signal_eq_40 & signal_wire_36;
    assign signal_wire_37 = push_full;
    assign signal_const_123 = 5'b01111;
    assign signal_eq_41 = opcode == signal_const_123;
    assign signal_and_148 = signal_eq_41 & signal_wire_37;
    assign signal_wire_38 = cfg_busy;
    assign signal_const_124 = 5'b01110;
    assign signal_eq_42 = opcode == signal_const_124;
    assign signal_const_125 = 5'b01101;
    assign signal_eq_43 = opcode == signal_const_125;
    assign signal_or_186 = signal_eq_43 | signal_eq_42;
    assign signal_and_149 = signal_or_186 & signal_wire_38;
    assign signal_or_187 = signal_and_149 | signal_and_148;
    assign signal_or_188 = signal_or_187 | signal_and_147;
    assign stall = signal_or_188 | signal_and_146;
    assign signal_mux_200 = stall ? signal_wire_34 : signal_wire_34;
    assign signal_wire_39 = th$armed;
    assign signal_const_126 = 5'b01011;
    assign signal_eq_44 = opcode == signal_const_126;
    assign signal_const_127 = 5'b01010;
    assign signal_eq_45 = opcode == signal_const_127;
    assign signal_wire_40 = instr;
    assign opcode = signal_wire_40[31:27];
    assign signal_eq_46 = opcode == signal_const;
    assign signal_or_189 = signal_eq_46 | signal_eq_45;
    assign signal_or_190 = signal_or_189 | signal_eq_44;
    assign wait_for_deadline = signal_or_190 & signal_wire_39;
    assign signal_mux_201 = wait_for_deadline ? signal_wire_34 : signal_mux_200;
    assign next$enabled = signal_mux_201;
    assign next$halted = signal_mux_199;
    assign next$fault = signal_mux_197;
    assign next$pc = signal_mux_195;
    assign next$regs_0 = signal_mux_184;
    assign next$regs_1 = signal_mux_129;
    assign next$regs_2 = signal_mux_126;
    assign next$regs_3 = signal_mux_123;
    assign next$clock = signal_mux_120;
    assign next$elapsed = signal_mux_113;
    assign next$target = signal_mux_107;
    assign next$armed = signal_mux_104;
    assign next$sealed = signal_mux_102;
    assign next$next_valid = signal_mux_100;
    assign next$next_dur = signal_mux_98;
    assign next$fresh = signal_mux_95;
    assign next$relaxed = signal_mux_93;
    assign next$overrun = signal_mux_91;
    assign next$ev = signal_mux_38;
    assign next$snapshot = signal_mux_36;
    assign next$staged$value = signal_mux_33;
    assign next$staged$mask = signal_mux_29;
    assign next$staged$oe = signal_mux_26;
    assign next$staged$oe_mask = signal_mux_22;
    assign next$staged$clock_valid = signal_mux_19;
    assign next$staged$clock = signal_mux_16;
    assign next$staged$restart = signal_mux_13;
    assign commit = signal_and_6;
    assign committed$value = signal_mux_8;
    assign committed$mask = signal_mux_7;
    assign committed$oe = signal_mux_6;
    assign committed$oe_mask = signal_mux_5;
    assign committed$clock_valid = signal_mux_4;
    assign committed$clock = signal_mux_3;
    assign committed$restart = signal_mux_2;
    assign cfg_addr = cfg_addr_0;
    assign cfg_write = signal_and_4;
    assign cfg_wdata = signal_mux_190;
    assign push = signal_and_3;
    assign push_data = signal_mux_190;
    assign pull = signal_and_2;
    assign uses_memory = signal_or_185;
    assign memory_store = signal_eq_38;
    assign memory_cell = signal_select_5;
    assign memory_reg = signal_select_361;
    assign thread_ctrl = signal_and_1;
    assign thread_offset = signal_select_4;
    assign thread_run = signal_select_3;
    assign thread_pc = signal_select_2;
    assign serial = signal_and;
    assign serial_from_out = signal_eq_31;
    assign serial_bit = signal_mux;

endmodule
module crc_unit (
    clock,
    reset,
    write,
    write_reg,
    write_data,
    serial,
    serial_from_out,
    serial_bit,
    serial_thread,
    state$value,
    state$poly,
    state$ctrl
);

    input clock;
    input reset;
    input write;
    input [1:0] write_reg;
    input [15:0] write_data;
    input serial;
    input serial_from_out;
    input serial_bit;
    input [2:0] serial_thread;
    output [15:0] state$value;
    output [15:0] state$poly;
    output [4:0] state$ctrl;

    wire [15:0] signal_const;
    wire [1:0] signal_const_1;
    wire signal_eq;
    wire signal_and;
    reg [15:0] poly;
    wire signal_select;
    wire signal_wire;
    wire [1:0] signal_const_4;
    wire signal_eq_1;
    wire signal_and_1;
    wire signal_mux;
    wire signal_select_1;
    wire signal_xor;
    wire [15:0] signal_mux_1;
    wire [14:0] signal_select_2;
    wire signal_const_5;
    wire [15:0] signal_cat;
    wire [15:0] signal_xor_1;
    wire signal_select_3;
    wire signal_select_4;
    wire signal_wire_1;
    wire signal_mux_2;
    wire [1:0] signal_const_6;
    wire signal_eq_2;
    wire signal_and_2;
    wire [4:0] signal_const_7;
    wire signal_wire_2;
    wire signal_wire_3;
    wire [15:0] signal_wire_4;
    wire [4:0] signal_select_5;
    reg [4:0] ctrl;
    wire [2:0] signal_select_6;
    wire [2:0] signal_wire_5;
    wire signal_eq_3;
    wire signal_wire_6;
    wire signal_and_3;
    wire follows;
    wire signal_eq_4;
    wire signal_and_4;
    wire signal_or;
    wire [15:0] signal_mux_3;
    wire [1:0] signal_const_9;
    wire [1:0] signal_wire_7;
    wire signal_eq_5;
    wire signal_wire_8;
    wire signal_and_5;
    wire [15:0] signal_mux_4;
    wire [15:0] signal_wire_9;
    reg [15:0] value;
    assign signal_const = 16'b0000000000000000;
    assign signal_const_1 = 2'b01;
    assign signal_eq = signal_wire_7 == signal_const_1;
    assign signal_and = signal_wire_8 & signal_eq;
    always @(posedge signal_wire_3 or posedge signal_wire_2) begin
        if (signal_wire_2)
            poly <= signal_const;
        else
            if (signal_and)
                poly <= signal_wire_4;
    end
    assign signal_select = signal_wire_4[0:0];
    assign signal_wire = serial_bit;
    assign signal_const_4 = 2'b11;
    assign signal_eq_1 = signal_wire_7 == signal_const_4;
    assign signal_and_1 = signal_wire_8 & signal_eq_1;
    assign signal_mux = signal_and_1 ? signal_select : signal_wire;
    assign signal_select_1 = value[0:0];
    assign signal_xor = signal_select_1 ^ signal_mux;
    assign signal_mux_1 = signal_xor ? poly : signal_const;
    assign signal_select_2 = value[15:1];
    assign signal_const_5 = 1'b0;
    assign signal_cat = { signal_const_5,
                          signal_select_2 };
    assign signal_xor_1 = signal_cat ^ signal_mux_1;
    assign signal_select_3 = ctrl[1:1];
    assign signal_select_4 = ctrl[0:0];
    assign signal_wire_1 = serial_from_out;
    assign signal_mux_2 = signal_wire_1 ? signal_select_3 : signal_select_4;
    assign signal_const_6 = 2'b10;
    assign signal_eq_2 = signal_wire_7 == signal_const_6;
    assign signal_and_2 = signal_wire_8 & signal_eq_2;
    assign signal_const_7 = 5'b00000;
    assign signal_wire_2 = reset;
    assign signal_wire_3 = clock;
    assign signal_wire_4 = write_data;
    assign signal_select_5 = signal_wire_4[4:0];
    always @(posedge signal_wire_3 or posedge signal_wire_2) begin
        if (signal_wire_2)
            ctrl <= signal_const_7;
        else
            if (signal_and_2)
                ctrl <= signal_select_5;
    end
    assign signal_select_6 = ctrl[4:2];
    assign signal_wire_5 = serial_thread;
    assign signal_eq_3 = signal_wire_5 == signal_select_6;
    assign signal_wire_6 = serial;
    assign signal_and_3 = signal_wire_6 & signal_eq_3;
    assign follows = signal_and_3 & signal_mux_2;
    assign signal_eq_4 = signal_wire_7 == signal_const_4;
    assign signal_and_4 = signal_wire_8 & signal_eq_4;
    assign signal_or = signal_and_4 | follows;
    assign signal_mux_3 = signal_or ? signal_xor_1 : value;
    assign signal_const_9 = 2'b00;
    assign signal_wire_7 = write_reg;
    assign signal_eq_5 = signal_wire_7 == signal_const_9;
    assign signal_wire_8 = write;
    assign signal_and_5 = signal_wire_8 & signal_eq_5;
    assign signal_mux_4 = signal_and_5 ? signal_wire_4 : signal_mux_3;
    assign signal_wire_9 = signal_mux_4;
    always @(posedge signal_wire_3 or posedge signal_wire_2) begin
        if (signal_wire_2)
            value <= signal_const;
        else
            value <= signal_wire_9;
    end
    assign state$value = value;
    assign state$poly = poly;
    assign state$ctrl = ctrl;

endmodule
module word_fifo (
    clock,
    reset,
    flush,
    push,
    push_data,
    pop,
    head,
    empty,
    full,
    count
);

    input clock;
    input reset;
    input flush;
    input push;
    input [15:0] push_data;
    input pop;
    output [15:0] head;
    output empty;
    output full;
    output [2:0] count;

    wire [1:0] signal_const;
    wire signal_eq;
    wire signal_and;
    wire [15:0] signal_const_1;
    reg [15:0] signal_reg;
    wire [1:0] signal_const_2;
    wire signal_eq_1;
    wire signal_and_1;
    reg [15:0] signal_reg_1;
    wire [1:0] signal_const_4;
    wire signal_eq_2;
    wire signal_and_2;
    reg [15:0] signal_reg_2;
    wire [1:0] signal_const_6;
    wire [1:0] signal_select;
    wire [1:0] signal_add;
    wire signal_eq_3;
    wire signal_and_3;
    wire [15:0] signal_wire;
    reg [15:0] signal_reg_3;
    wire [1:0] signal_add_1;
    wire [2:0] signal_const_11;
    wire signal_wire_1;
    wire signal_wire_2;
    wire [2:0] signal_cat;
    wire [2:0] signal_const_15;
    wire signal_eq_4;
    wire signal_not;
    wire signal_wire_3;
    wire push_0;
    wire [2:0] signal_cat_1;
    wire [2:0] signal_add_2;
    wire [2:0] signal_sub;
    wire [2:0] signal_mux;
    reg [2:0] signal_reg_4;
    wire [2:0] count_0;
    wire signal_eq_5;
    wire signal_not_1;
    wire signal_wire_4;
    wire pop_0;
    wire [1:0] signal_mux_1;
    wire signal_wire_5;
    wire [1:0] signal_mux_2;
    reg [1:0] signal_reg_5;
    wire [1:0] read_index;
    reg [15:0] signal_mux_3;
    assign signal_const = 2'b11;
    assign signal_eq = signal_add == signal_const;
    assign signal_and = push_0 & signal_eq;
    assign signal_const_1 = 16'b0000000000000000;
    always @(posedge signal_wire_2 or posedge signal_wire_1) begin
        if (signal_wire_1)
            signal_reg <= signal_const_1;
        else
            if (signal_and)
                signal_reg <= signal_wire;
    end
    assign signal_const_2 = 2'b10;
    assign signal_eq_1 = signal_add == signal_const_2;
    assign signal_and_1 = push_0 & signal_eq_1;
    always @(posedge signal_wire_2 or posedge signal_wire_1) begin
        if (signal_wire_1)
            signal_reg_1 <= signal_const_1;
        else
            if (signal_and_1)
                signal_reg_1 <= signal_wire;
    end
    assign signal_const_4 = 2'b01;
    assign signal_eq_2 = signal_add == signal_const_4;
    assign signal_and_2 = push_0 & signal_eq_2;
    always @(posedge signal_wire_2 or posedge signal_wire_1) begin
        if (signal_wire_1)
            signal_reg_2 <= signal_const_1;
        else
            if (signal_and_2)
                signal_reg_2 <= signal_wire;
    end
    assign signal_const_6 = 2'b00;
    assign signal_select = count_0[1:0];
    assign signal_add = read_index + signal_select;
    assign signal_eq_3 = signal_add == signal_const_6;
    assign signal_and_3 = push_0 & signal_eq_3;
    assign signal_wire = push_data;
    always @(posedge signal_wire_2 or posedge signal_wire_1) begin
        if (signal_wire_1)
            signal_reg_3 <= signal_const_1;
        else
            if (signal_and_3)
                signal_reg_3 <= signal_wire;
    end
    assign signal_add_1 = read_index + signal_const_4;
    assign signal_const_11 = 3'b000;
    assign signal_wire_1 = reset;
    assign signal_wire_2 = clock;
    assign signal_cat = { signal_const_6,
                          pop_0 };
    assign signal_const_15 = 3'b100;
    assign signal_eq_4 = count_0 == signal_const_15;
    assign signal_not = ~ signal_eq_4;
    assign signal_wire_3 = push;
    assign push_0 = signal_wire_3 & signal_not;
    assign signal_cat_1 = { signal_const_6,
                            push_0 };
    assign signal_add_2 = count_0 + signal_cat_1;
    assign signal_sub = signal_add_2 - signal_cat;
    assign signal_mux = signal_wire_5 ? signal_const_11 : signal_sub;
    always @(posedge signal_wire_2 or posedge signal_wire_1) begin
        if (signal_wire_1)
            signal_reg_4 <= signal_const_11;
        else
            signal_reg_4 <= signal_mux;
    end
    assign count_0 = signal_reg_4;
    assign signal_eq_5 = count_0 == signal_const_11;
    assign signal_not_1 = ~ signal_eq_5;
    assign signal_wire_4 = pop;
    assign pop_0 = signal_wire_4 & signal_not_1;
    assign signal_mux_1 = pop_0 ? signal_add_1 : read_index;
    assign signal_wire_5 = flush;
    assign signal_mux_2 = signal_wire_5 ? signal_const_6 : signal_mux_1;
    always @(posedge signal_wire_2 or posedge signal_wire_1) begin
        if (signal_wire_1)
            signal_reg_5 <= signal_const_6;
        else
            signal_reg_5 <= signal_mux_2;
    end
    assign read_index = signal_reg_5;
    always @* begin
        case (read_index)
        0:
            signal_mux_3 <= signal_reg_3;
        1:
            signal_mux_3 <= signal_reg_2;
        2:
            signal_mux_3 <= signal_reg_1;
        default:
            signal_mux_3 <= signal_reg;
        endcase
    end
    assign head = signal_mux_3;
    assign empty = signal_eq_5;
    assign full = signal_eq_4;
    assign count = count_0;

endmodule
module engine (
    clock,
    reset,
    pins,
    host$valid,
    host$write,
    host$addr,
    host$wdata,
    program_rdata,
    pin_out,
    pin_oe,
    host_rdata,
    program$addr,
    program$write,
    program$wdata,
    state$sync0,
    state$pin_in,
    state$prev_in,
    state$pin_out,
    state$pin_oe,
    state$open_drain,
    state$slot,
    state$slot_table_0,
    state$slot_table_1,
    state$slot_table_2,
    state$slot_table_3,
    state$slot_table_4,
    state$slot_table_5,
    state$slot_table_6,
    state$slot_table_7,
    state$slot_table_8,
    state$slot_table_9,
    state$slot_table_10,
    state$slot_table_11,
    state$slot_table_12,
    state$slot_table_13,
    state$slot_table_14,
    state$slot_table_15,
    state$ex_valid,
    state$ex_thread,
    state$ex_instr,
    state$clocks$limit_0,
    state$clocks$ctrl_0,
    state$clocks$phase_0,
    state$clocks$count_0,
    state$clocks$capture_0,
    state$clocks$out_0,
    state$clocks$level_0,
    state$clocks$limit_1,
    state$clocks$ctrl_1,
    state$clocks$phase_1,
    state$clocks$count_1,
    state$clocks$capture_1,
    state$clocks$out_1,
    state$clocks$level_1,
    state$clocks$limit_2,
    state$clocks$ctrl_2,
    state$clocks$phase_2,
    state$clocks$count_2,
    state$clocks$capture_2,
    state$clocks$out_2,
    state$clocks$level_2,
    state$clocks$limit_3,
    state$clocks$ctrl_3,
    state$clocks$phase_3,
    state$clocks$count_3,
    state$clocks$capture_3,
    state$clocks$out_3,
    state$clocks$level_3,
    state$clocks$limit_4,
    state$clocks$ctrl_4,
    state$clocks$phase_4,
    state$clocks$count_4,
    state$clocks$capture_4,
    state$clocks$out_4,
    state$clocks$level_4,
    state$clocks$limit_5,
    state$clocks$ctrl_5,
    state$clocks$phase_5,
    state$clocks$count_5,
    state$clocks$capture_5,
    state$clocks$out_5,
    state$clocks$level_5,
    state$clocks$limit_6,
    state$clocks$ctrl_6,
    state$clocks$phase_6,
    state$clocks$count_6,
    state$clocks$capture_6,
    state$clocks$out_6,
    state$clocks$level_6,
    state$clocks$limit_7,
    state$clocks$ctrl_7,
    state$clocks$phase_7,
    state$clocks$count_7,
    state$clocks$capture_7,
    state$clocks$out_7,
    state$clocks$level_7,
    state$crcs$value_0,
    state$crcs$poly_0,
    state$crcs$ctrl_0,
    state$crcs$value_1,
    state$crcs$poly_1,
    state$crcs$ctrl_1,
    state$threads$enabled_0,
    state$threads$halted_0,
    state$threads$fault_0,
    state$threads$pc_0,
    state$threads$regs_0_0,
    state$threads$regs_1_0,
    state$threads$regs_2_0,
    state$threads$regs_3_0,
    state$threads$clock_0,
    state$threads$elapsed_0,
    state$threads$target_0,
    state$threads$armed_0,
    state$threads$sealed_0,
    state$threads$next_valid_0,
    state$threads$next_dur_0,
    state$threads$fresh_0,
    state$threads$relaxed_0,
    state$threads$overrun_0,
    state$threads$ev_0,
    state$threads$snapshot_0,
    state$threads$staged$value_0,
    state$threads$staged$mask_0,
    state$threads$staged$oe_0,
    state$threads$staged$oe_mask_0,
    state$threads$staged$clock_valid_0,
    state$threads$staged$clock_0,
    state$threads$staged$restart_0,
    state$threads$enabled_1,
    state$threads$halted_1,
    state$threads$fault_1,
    state$threads$pc_1,
    state$threads$regs_0_1,
    state$threads$regs_1_1,
    state$threads$regs_2_1,
    state$threads$regs_3_1,
    state$threads$clock_1,
    state$threads$elapsed_1,
    state$threads$target_1,
    state$threads$armed_1,
    state$threads$sealed_1,
    state$threads$next_valid_1,
    state$threads$next_dur_1,
    state$threads$fresh_1,
    state$threads$relaxed_1,
    state$threads$overrun_1,
    state$threads$ev_1,
    state$threads$snapshot_1,
    state$threads$staged$value_1,
    state$threads$staged$mask_1,
    state$threads$staged$oe_1,
    state$threads$staged$oe_mask_1,
    state$threads$staged$clock_valid_1,
    state$threads$staged$clock_1,
    state$threads$staged$restart_1,
    state$threads$enabled_2,
    state$threads$halted_2,
    state$threads$fault_2,
    state$threads$pc_2,
    state$threads$regs_0_2,
    state$threads$regs_1_2,
    state$threads$regs_2_2,
    state$threads$regs_3_2,
    state$threads$clock_2,
    state$threads$elapsed_2,
    state$threads$target_2,
    state$threads$armed_2,
    state$threads$sealed_2,
    state$threads$next_valid_2,
    state$threads$next_dur_2,
    state$threads$fresh_2,
    state$threads$relaxed_2,
    state$threads$overrun_2,
    state$threads$ev_2,
    state$threads$snapshot_2,
    state$threads$staged$value_2,
    state$threads$staged$mask_2,
    state$threads$staged$oe_2,
    state$threads$staged$oe_mask_2,
    state$threads$staged$clock_valid_2,
    state$threads$staged$clock_2,
    state$threads$staged$restart_2,
    state$threads$enabled_3,
    state$threads$halted_3,
    state$threads$fault_3,
    state$threads$pc_3,
    state$threads$regs_0_3,
    state$threads$regs_1_3,
    state$threads$regs_2_3,
    state$threads$regs_3_3,
    state$threads$clock_3,
    state$threads$elapsed_3,
    state$threads$target_3,
    state$threads$armed_3,
    state$threads$sealed_3,
    state$threads$next_valid_3,
    state$threads$next_dur_3,
    state$threads$fresh_3,
    state$threads$relaxed_3,
    state$threads$overrun_3,
    state$threads$ev_3,
    state$threads$snapshot_3,
    state$threads$staged$value_3,
    state$threads$staged$mask_3,
    state$threads$staged$oe_3,
    state$threads$staged$oe_mask_3,
    state$threads$staged$clock_valid_3,
    state$threads$staged$clock_3,
    state$threads$staged$restart_3,
    state$threads$enabled_4,
    state$threads$halted_4,
    state$threads$fault_4,
    state$threads$pc_4,
    state$threads$regs_0_4,
    state$threads$regs_1_4,
    state$threads$regs_2_4,
    state$threads$regs_3_4,
    state$threads$clock_4,
    state$threads$elapsed_4,
    state$threads$target_4,
    state$threads$armed_4,
    state$threads$sealed_4,
    state$threads$next_valid_4,
    state$threads$next_dur_4,
    state$threads$fresh_4,
    state$threads$relaxed_4,
    state$threads$overrun_4,
    state$threads$ev_4,
    state$threads$snapshot_4,
    state$threads$staged$value_4,
    state$threads$staged$mask_4,
    state$threads$staged$oe_4,
    state$threads$staged$oe_mask_4,
    state$threads$staged$clock_valid_4,
    state$threads$staged$clock_4,
    state$threads$staged$restart_4,
    state$threads$enabled_5,
    state$threads$halted_5,
    state$threads$fault_5,
    state$threads$pc_5,
    state$threads$regs_0_5,
    state$threads$regs_1_5,
    state$threads$regs_2_5,
    state$threads$regs_3_5,
    state$threads$clock_5,
    state$threads$elapsed_5,
    state$threads$target_5,
    state$threads$armed_5,
    state$threads$sealed_5,
    state$threads$next_valid_5,
    state$threads$next_dur_5,
    state$threads$fresh_5,
    state$threads$relaxed_5,
    state$threads$overrun_5,
    state$threads$ev_5,
    state$threads$snapshot_5,
    state$threads$staged$value_5,
    state$threads$staged$mask_5,
    state$threads$staged$oe_5,
    state$threads$staged$oe_mask_5,
    state$threads$staged$clock_valid_5,
    state$threads$staged$clock_5,
    state$threads$staged$restart_5,
    state$threads$enabled_6,
    state$threads$halted_6,
    state$threads$fault_6,
    state$threads$pc_6,
    state$threads$regs_0_6,
    state$threads$regs_1_6,
    state$threads$regs_2_6,
    state$threads$regs_3_6,
    state$threads$clock_6,
    state$threads$elapsed_6,
    state$threads$target_6,
    state$threads$armed_6,
    state$threads$sealed_6,
    state$threads$next_valid_6,
    state$threads$next_dur_6,
    state$threads$fresh_6,
    state$threads$relaxed_6,
    state$threads$overrun_6,
    state$threads$ev_6,
    state$threads$snapshot_6,
    state$threads$staged$value_6,
    state$threads$staged$mask_6,
    state$threads$staged$oe_6,
    state$threads$staged$oe_mask_6,
    state$threads$staged$clock_valid_6,
    state$threads$staged$clock_6,
    state$threads$staged$restart_6,
    state$threads$enabled_7,
    state$threads$halted_7,
    state$threads$fault_7,
    state$threads$pc_7,
    state$threads$regs_0_7,
    state$threads$regs_1_7,
    state$threads$regs_2_7,
    state$threads$regs_3_7,
    state$threads$clock_7,
    state$threads$elapsed_7,
    state$threads$target_7,
    state$threads$armed_7,
    state$threads$sealed_7,
    state$threads$next_valid_7,
    state$threads$next_dur_7,
    state$threads$fresh_7,
    state$threads$relaxed_7,
    state$threads$overrun_7,
    state$threads$ev_7,
    state$threads$snapshot_7,
    state$threads$staged$value_7,
    state$threads$staged$mask_7,
    state$threads$staged$oe_7,
    state$threads$staged$oe_mask_7,
    state$threads$staged$clock_valid_7,
    state$threads$staged$clock_7,
    state$threads$staged$restart_7,
    state$to_thread_count_0,
    state$to_thread_count_1,
    state$to_thread_count_2,
    state$to_thread_count_3,
    state$to_thread_count_4,
    state$to_thread_count_5,
    state$to_thread_count_6,
    state$to_thread_count_7,
    state$to_host_count_0,
    state$to_host_count_1,
    state$to_host_count_2,
    state$to_host_count_3,
    state$to_host_count_4,
    state$to_host_count_5,
    state$to_host_count_6,
    state$to_host_count_7,
    state$lost,
    state$bases_0,
    state$bases_1,
    state$bases_2,
    state$bases_3,
    state$bases_4,
    state$bases_5,
    state$bases_6,
    state$bases_7,
    state$load_valid,
    state$load_thread,
    state$load_reg,
    state$load_high_half
);

    input clock;
    input reset;
    input [15:0] pins;
    input host$valid;
    input host$write;
    input [11:0] host$addr;
    input [31:0] host$wdata;
    input [31:0] program_rdata;
    output [15:0] pin_out;
    output [7:0] pin_oe;
    output [31:0] host_rdata;
    output [9:0] program$addr;
    output [1:0] program$write;
    output [31:0] program$wdata;
    output [15:0] state$sync0;
    output [15:0] state$pin_in;
    output [15:0] state$prev_in;
    output [15:0] state$pin_out;
    output [7:0] state$pin_oe;
    output [7:0] state$open_drain;
    output [3:0] state$slot;
    output [2:0] state$slot_table_0;
    output [2:0] state$slot_table_1;
    output [2:0] state$slot_table_2;
    output [2:0] state$slot_table_3;
    output [2:0] state$slot_table_4;
    output [2:0] state$slot_table_5;
    output [2:0] state$slot_table_6;
    output [2:0] state$slot_table_7;
    output [2:0] state$slot_table_8;
    output [2:0] state$slot_table_9;
    output [2:0] state$slot_table_10;
    output [2:0] state$slot_table_11;
    output [2:0] state$slot_table_12;
    output [2:0] state$slot_table_13;
    output [2:0] state$slot_table_14;
    output [2:0] state$slot_table_15;
    output state$ex_valid;
    output [2:0] state$ex_thread;
    output [31:0] state$ex_instr;
    output [15:0] state$clocks$limit_0;
    output [15:0] state$clocks$ctrl_0;
    output [15:0] state$clocks$phase_0;
    output [15:0] state$clocks$count_0;
    output [15:0] state$clocks$capture_0;
    output [4:0] state$clocks$out_0;
    output state$clocks$level_0;
    output [15:0] state$clocks$limit_1;
    output [15:0] state$clocks$ctrl_1;
    output [15:0] state$clocks$phase_1;
    output [15:0] state$clocks$count_1;
    output [15:0] state$clocks$capture_1;
    output [4:0] state$clocks$out_1;
    output state$clocks$level_1;
    output [15:0] state$clocks$limit_2;
    output [15:0] state$clocks$ctrl_2;
    output [15:0] state$clocks$phase_2;
    output [15:0] state$clocks$count_2;
    output [15:0] state$clocks$capture_2;
    output [4:0] state$clocks$out_2;
    output state$clocks$level_2;
    output [15:0] state$clocks$limit_3;
    output [15:0] state$clocks$ctrl_3;
    output [15:0] state$clocks$phase_3;
    output [15:0] state$clocks$count_3;
    output [15:0] state$clocks$capture_3;
    output [4:0] state$clocks$out_3;
    output state$clocks$level_3;
    output [15:0] state$clocks$limit_4;
    output [15:0] state$clocks$ctrl_4;
    output [15:0] state$clocks$phase_4;
    output [15:0] state$clocks$count_4;
    output [15:0] state$clocks$capture_4;
    output [4:0] state$clocks$out_4;
    output state$clocks$level_4;
    output [15:0] state$clocks$limit_5;
    output [15:0] state$clocks$ctrl_5;
    output [15:0] state$clocks$phase_5;
    output [15:0] state$clocks$count_5;
    output [15:0] state$clocks$capture_5;
    output [4:0] state$clocks$out_5;
    output state$clocks$level_5;
    output [15:0] state$clocks$limit_6;
    output [15:0] state$clocks$ctrl_6;
    output [15:0] state$clocks$phase_6;
    output [15:0] state$clocks$count_6;
    output [15:0] state$clocks$capture_6;
    output [4:0] state$clocks$out_6;
    output state$clocks$level_6;
    output [15:0] state$clocks$limit_7;
    output [15:0] state$clocks$ctrl_7;
    output [15:0] state$clocks$phase_7;
    output [15:0] state$clocks$count_7;
    output [15:0] state$clocks$capture_7;
    output [4:0] state$clocks$out_7;
    output state$clocks$level_7;
    output [15:0] state$crcs$value_0;
    output [15:0] state$crcs$poly_0;
    output [4:0] state$crcs$ctrl_0;
    output [15:0] state$crcs$value_1;
    output [15:0] state$crcs$poly_1;
    output [4:0] state$crcs$ctrl_1;
    output state$threads$enabled_0;
    output state$threads$halted_0;
    output state$threads$fault_0;
    output [9:0] state$threads$pc_0;
    output [15:0] state$threads$regs_0_0;
    output [15:0] state$threads$regs_1_0;
    output [15:0] state$threads$regs_2_0;
    output [15:0] state$threads$regs_3_0;
    output [2:0] state$threads$clock_0;
    output [15:0] state$threads$elapsed_0;
    output [15:0] state$threads$target_0;
    output state$threads$armed_0;
    output state$threads$sealed_0;
    output state$threads$next_valid_0;
    output [15:0] state$threads$next_dur_0;
    output state$threads$fresh_0;
    output state$threads$relaxed_0;
    output state$threads$overrun_0;
    output state$threads$ev_0;
    output [15:0] state$threads$snapshot_0;
    output [15:0] state$threads$staged$value_0;
    output [15:0] state$threads$staged$mask_0;
    output [7:0] state$threads$staged$oe_0;
    output [7:0] state$threads$staged$oe_mask_0;
    output state$threads$staged$clock_valid_0;
    output [2:0] state$threads$staged$clock_0;
    output state$threads$staged$restart_0;
    output state$threads$enabled_1;
    output state$threads$halted_1;
    output state$threads$fault_1;
    output [9:0] state$threads$pc_1;
    output [15:0] state$threads$regs_0_1;
    output [15:0] state$threads$regs_1_1;
    output [15:0] state$threads$regs_2_1;
    output [15:0] state$threads$regs_3_1;
    output [2:0] state$threads$clock_1;
    output [15:0] state$threads$elapsed_1;
    output [15:0] state$threads$target_1;
    output state$threads$armed_1;
    output state$threads$sealed_1;
    output state$threads$next_valid_1;
    output [15:0] state$threads$next_dur_1;
    output state$threads$fresh_1;
    output state$threads$relaxed_1;
    output state$threads$overrun_1;
    output state$threads$ev_1;
    output [15:0] state$threads$snapshot_1;
    output [15:0] state$threads$staged$value_1;
    output [15:0] state$threads$staged$mask_1;
    output [7:0] state$threads$staged$oe_1;
    output [7:0] state$threads$staged$oe_mask_1;
    output state$threads$staged$clock_valid_1;
    output [2:0] state$threads$staged$clock_1;
    output state$threads$staged$restart_1;
    output state$threads$enabled_2;
    output state$threads$halted_2;
    output state$threads$fault_2;
    output [9:0] state$threads$pc_2;
    output [15:0] state$threads$regs_0_2;
    output [15:0] state$threads$regs_1_2;
    output [15:0] state$threads$regs_2_2;
    output [15:0] state$threads$regs_3_2;
    output [2:0] state$threads$clock_2;
    output [15:0] state$threads$elapsed_2;
    output [15:0] state$threads$target_2;
    output state$threads$armed_2;
    output state$threads$sealed_2;
    output state$threads$next_valid_2;
    output [15:0] state$threads$next_dur_2;
    output state$threads$fresh_2;
    output state$threads$relaxed_2;
    output state$threads$overrun_2;
    output state$threads$ev_2;
    output [15:0] state$threads$snapshot_2;
    output [15:0] state$threads$staged$value_2;
    output [15:0] state$threads$staged$mask_2;
    output [7:0] state$threads$staged$oe_2;
    output [7:0] state$threads$staged$oe_mask_2;
    output state$threads$staged$clock_valid_2;
    output [2:0] state$threads$staged$clock_2;
    output state$threads$staged$restart_2;
    output state$threads$enabled_3;
    output state$threads$halted_3;
    output state$threads$fault_3;
    output [9:0] state$threads$pc_3;
    output [15:0] state$threads$regs_0_3;
    output [15:0] state$threads$regs_1_3;
    output [15:0] state$threads$regs_2_3;
    output [15:0] state$threads$regs_3_3;
    output [2:0] state$threads$clock_3;
    output [15:0] state$threads$elapsed_3;
    output [15:0] state$threads$target_3;
    output state$threads$armed_3;
    output state$threads$sealed_3;
    output state$threads$next_valid_3;
    output [15:0] state$threads$next_dur_3;
    output state$threads$fresh_3;
    output state$threads$relaxed_3;
    output state$threads$overrun_3;
    output state$threads$ev_3;
    output [15:0] state$threads$snapshot_3;
    output [15:0] state$threads$staged$value_3;
    output [15:0] state$threads$staged$mask_3;
    output [7:0] state$threads$staged$oe_3;
    output [7:0] state$threads$staged$oe_mask_3;
    output state$threads$staged$clock_valid_3;
    output [2:0] state$threads$staged$clock_3;
    output state$threads$staged$restart_3;
    output state$threads$enabled_4;
    output state$threads$halted_4;
    output state$threads$fault_4;
    output [9:0] state$threads$pc_4;
    output [15:0] state$threads$regs_0_4;
    output [15:0] state$threads$regs_1_4;
    output [15:0] state$threads$regs_2_4;
    output [15:0] state$threads$regs_3_4;
    output [2:0] state$threads$clock_4;
    output [15:0] state$threads$elapsed_4;
    output [15:0] state$threads$target_4;
    output state$threads$armed_4;
    output state$threads$sealed_4;
    output state$threads$next_valid_4;
    output [15:0] state$threads$next_dur_4;
    output state$threads$fresh_4;
    output state$threads$relaxed_4;
    output state$threads$overrun_4;
    output state$threads$ev_4;
    output [15:0] state$threads$snapshot_4;
    output [15:0] state$threads$staged$value_4;
    output [15:0] state$threads$staged$mask_4;
    output [7:0] state$threads$staged$oe_4;
    output [7:0] state$threads$staged$oe_mask_4;
    output state$threads$staged$clock_valid_4;
    output [2:0] state$threads$staged$clock_4;
    output state$threads$staged$restart_4;
    output state$threads$enabled_5;
    output state$threads$halted_5;
    output state$threads$fault_5;
    output [9:0] state$threads$pc_5;
    output [15:0] state$threads$regs_0_5;
    output [15:0] state$threads$regs_1_5;
    output [15:0] state$threads$regs_2_5;
    output [15:0] state$threads$regs_3_5;
    output [2:0] state$threads$clock_5;
    output [15:0] state$threads$elapsed_5;
    output [15:0] state$threads$target_5;
    output state$threads$armed_5;
    output state$threads$sealed_5;
    output state$threads$next_valid_5;
    output [15:0] state$threads$next_dur_5;
    output state$threads$fresh_5;
    output state$threads$relaxed_5;
    output state$threads$overrun_5;
    output state$threads$ev_5;
    output [15:0] state$threads$snapshot_5;
    output [15:0] state$threads$staged$value_5;
    output [15:0] state$threads$staged$mask_5;
    output [7:0] state$threads$staged$oe_5;
    output [7:0] state$threads$staged$oe_mask_5;
    output state$threads$staged$clock_valid_5;
    output [2:0] state$threads$staged$clock_5;
    output state$threads$staged$restart_5;
    output state$threads$enabled_6;
    output state$threads$halted_6;
    output state$threads$fault_6;
    output [9:0] state$threads$pc_6;
    output [15:0] state$threads$regs_0_6;
    output [15:0] state$threads$regs_1_6;
    output [15:0] state$threads$regs_2_6;
    output [15:0] state$threads$regs_3_6;
    output [2:0] state$threads$clock_6;
    output [15:0] state$threads$elapsed_6;
    output [15:0] state$threads$target_6;
    output state$threads$armed_6;
    output state$threads$sealed_6;
    output state$threads$next_valid_6;
    output [15:0] state$threads$next_dur_6;
    output state$threads$fresh_6;
    output state$threads$relaxed_6;
    output state$threads$overrun_6;
    output state$threads$ev_6;
    output [15:0] state$threads$snapshot_6;
    output [15:0] state$threads$staged$value_6;
    output [15:0] state$threads$staged$mask_6;
    output [7:0] state$threads$staged$oe_6;
    output [7:0] state$threads$staged$oe_mask_6;
    output state$threads$staged$clock_valid_6;
    output [2:0] state$threads$staged$clock_6;
    output state$threads$staged$restart_6;
    output state$threads$enabled_7;
    output state$threads$halted_7;
    output state$threads$fault_7;
    output [9:0] state$threads$pc_7;
    output [15:0] state$threads$regs_0_7;
    output [15:0] state$threads$regs_1_7;
    output [15:0] state$threads$regs_2_7;
    output [15:0] state$threads$regs_3_7;
    output [2:0] state$threads$clock_7;
    output [15:0] state$threads$elapsed_7;
    output [15:0] state$threads$target_7;
    output state$threads$armed_7;
    output state$threads$sealed_7;
    output state$threads$next_valid_7;
    output [15:0] state$threads$next_dur_7;
    output state$threads$fresh_7;
    output state$threads$relaxed_7;
    output state$threads$overrun_7;
    output state$threads$ev_7;
    output [15:0] state$threads$snapshot_7;
    output [15:0] state$threads$staged$value_7;
    output [15:0] state$threads$staged$mask_7;
    output [7:0] state$threads$staged$oe_7;
    output [7:0] state$threads$staged$oe_mask_7;
    output state$threads$staged$clock_valid_7;
    output [2:0] state$threads$staged$clock_7;
    output state$threads$staged$restart_7;
    output [2:0] state$to_thread_count_0;
    output [2:0] state$to_thread_count_1;
    output [2:0] state$to_thread_count_2;
    output [2:0] state$to_thread_count_3;
    output [2:0] state$to_thread_count_4;
    output [2:0] state$to_thread_count_5;
    output [2:0] state$to_thread_count_6;
    output [2:0] state$to_thread_count_7;
    output [2:0] state$to_host_count_0;
    output [2:0] state$to_host_count_1;
    output [2:0] state$to_host_count_2;
    output [2:0] state$to_host_count_3;
    output [2:0] state$to_host_count_4;
    output [2:0] state$to_host_count_5;
    output [2:0] state$to_host_count_6;
    output [2:0] state$to_host_count_7;
    output [7:0] state$lost;
    output [6:0] state$bases_0;
    output [6:0] state$bases_1;
    output [6:0] state$bases_2;
    output [6:0] state$bases_3;
    output [6:0] state$bases_4;
    output [6:0] state$bases_5;
    output [6:0] state$bases_6;
    output [6:0] state$bases_7;
    output state$load_valid;
    output [2:0] state$load_thread;
    output [1:0] state$load_reg;
    output state$load_high_half;

    wire signal_and;
    wire [1:0] signal_const;
    wire [1:0] signal_mux;
    wire [2:0] signal_const_1;
    wire [2:0] signal_mux_1;
    wire [15:0] signal_select;
    wire signal_select_1;
    wire signal_select_2;
    wire signal_select_3;
    wire [15:0] signal_select_4;
    wire [15:0] signal_select_5;
    wire signal_select_6;
    wire signal_select_7;
    wire signal_select_8;
    wire [15:0] signal_select_9;
    wire [15:0] signal_select_10;
    wire signal_select_11;
    wire signal_select_12;
    wire signal_select_13;
    wire [15:0] signal_select_14;
    wire [15:0] signal_select_15;
    wire signal_select_16;
    wire signal_select_17;
    wire signal_select_18;
    wire [15:0] signal_select_19;
    wire [15:0] signal_select_20;
    wire signal_select_21;
    wire signal_select_22;
    wire signal_select_23;
    wire [15:0] signal_select_24;
    wire [15:0] signal_select_25;
    wire signal_select_26;
    wire signal_select_27;
    wire signal_select_28;
    wire [15:0] signal_select_29;
    wire [15:0] signal_select_30;
    wire signal_select_31;
    wire signal_select_32;
    wire signal_select_33;
    wire [15:0] signal_select_34;
    wire [15:0] signal_select_35;
    wire signal_select_36;
    wire signal_select_37;
    wire signal_select_38;
    wire [15:0] signal_select_39;
    wire [15:0] signal_select_40;
    wire [15:0] signal_select_41;
    wire [15:0] signal_select_42;
    wire [15:0] signal_select_43;
    wire [15:0] signal_select_44;
    wire [15:0] signal_select_45;
    wire [15:0] signal_select_46;
    wire [15:0] signal_select_47;
    wire [31:0] signal_const_2;
    wire [31:0] signal_mux_2;
    wire [31:0] signal_cat;
    wire [31:0] signal_mux_3;
    wire [1:0] signal_cat_1;
    wire signal_not;
    wire [1:0] signal_cat_2;
    wire signal_and_1;
    wire [1:0] signal_mux_4;
    wire [1:0] signal_mux_5;
    wire [9:0] signal_select_48;
    wire [7:0] signal_select_49;
    wire [9:0] signal_cat_3;
    reg [9:0] signal_mux_6;
    wire [9:0] signal_mux_7;
    wire [9:0] signal_mux_8;
    reg [6:0] signal_mux_9;
    wire [24:0] signal_const_6;
    wire [31:0] signal_cat_4;
    wire [2:0] signal_cat_5;
    wire [6:0] signal_cat_6;
    wire [14:0] signal_cat_7;
    wire [1:0] signal_cat_8;
    wire [3:0] signal_cat_9;
    wire [7:0] signal_cat_10;
    wire [15:0] signal_cat_11;
    wire [30:0] signal_cat_12;
    wire [31:0] signal_cat_13;
    wire [31:0] signal_and_2;
    wire [3:0] signal_select_50;
    reg [2:0] signal_mux_10;
    wire [28:0] signal_const_7;
    wire [31:0] signal_cat_14;
    wire [2:0] signal_cat_15;
    wire [6:0] signal_cat_16;
    wire [14:0] signal_cat_17;
    wire [1:0] signal_cat_18;
    wire [3:0] signal_cat_19;
    wire [7:0] signal_cat_20;
    wire [15:0] signal_cat_21;
    wire [30:0] signal_cat_22;
    wire [31:0] signal_cat_23;
    wire [31:0] signal_and_3;
    wire [2:0] signal_select_51;
    wire [3:0] signal_cat_24;
    wire [2:0] signal_select_52;
    wire [3:0] signal_cat_25;
    wire [2:0] signal_select_53;
    wire [3:0] signal_cat_26;
    wire [2:0] signal_select_54;
    wire [3:0] signal_cat_27;
    wire [2:0] signal_select_55;
    wire [3:0] signal_cat_28;
    wire [2:0] signal_select_56;
    wire [3:0] signal_cat_29;
    wire [2:0] signal_select_57;
    wire [3:0] signal_cat_30;
    wire [2:0] signal_select_58;
    wire [3:0] signal_cat_31;
    wire [31:0] signal_cat_32;
    wire [2:0] signal_cat_33;
    wire [6:0] signal_cat_34;
    wire [14:0] signal_cat_35;
    wire [11:0] signal_const_8;
    wire signal_eq;
    wire signal_and_4;
    wire [1:0] signal_cat_36;
    wire [3:0] signal_cat_37;
    wire [7:0] signal_cat_38;
    wire [15:0] signal_cat_39;
    wire [30:0] signal_cat_40;
    wire [31:0] signal_cat_41;
    wire [31:0] signal_and_5;
    wire [31:0] signal_or;
    wire [2:0] signal_select_59;
    wire [3:0] signal_cat_42;
    wire [2:0] signal_select_60;
    wire [3:0] signal_cat_43;
    wire [2:0] signal_select_61;
    wire [3:0] signal_cat_44;
    wire [2:0] signal_select_62;
    wire [3:0] signal_cat_45;
    wire [2:0] signal_select_63;
    wire [3:0] signal_cat_46;
    wire [2:0] signal_select_64;
    wire [3:0] signal_cat_47;
    wire [2:0] signal_select_65;
    wire [3:0] signal_cat_48;
    wire [2:0] signal_select_66;
    wire gnd;
    wire [3:0] signal_cat_49;
    wire [31:0] signal_cat_50;
    wire [2:0] signal_cat_51;
    wire [6:0] signal_cat_52;
    wire [14:0] signal_cat_53;
    wire [11:0] signal_const_9;
    wire signal_eq_1;
    wire signal_and_6;
    wire [1:0] signal_cat_54;
    wire [3:0] signal_cat_55;
    wire [7:0] signal_cat_56;
    wire [15:0] signal_cat_57;
    wire [30:0] signal_cat_58;
    wire [31:0] signal_cat_59;
    wire [31:0] signal_and_7;
    wire [7:0] signal_const_10;
    wire signal_eq_2;
    wire signal_and_8;
    wire signal_and_9;
    wire signal_and_10;
    wire [2:0] signal_const_12;
    wire signal_eq_3;
    wire signal_and_11;
    wire signal_and_12;
    wire signal_and_13;
    wire [2:0] signal_const_13;
    wire signal_eq_4;
    wire signal_and_14;
    wire signal_and_15;
    wire signal_and_16;
    wire [2:0] signal_const_14;
    wire signal_eq_5;
    wire signal_and_17;
    wire signal_and_18;
    wire signal_and_19;
    wire [2:0] signal_const_15;
    wire signal_eq_6;
    wire signal_and_20;
    wire signal_and_21;
    wire signal_and_22;
    wire [2:0] signal_const_16;
    wire signal_eq_7;
    wire signal_and_23;
    wire signal_and_24;
    wire signal_and_25;
    wire [2:0] signal_const_17;
    wire signal_eq_8;
    wire signal_and_26;
    wire signal_and_27;
    wire signal_and_28;
    wire [2:0] signal_const_18;
    wire signal_eq_9;
    wire signal_and_29;
    wire signal_and_30;
    wire signal_and_31;
    wire [7:0] signal_cat_60;
    wire signal_not_1;
    wire signal_and_32;
    wire [7:0] signal_mux_11;
    wire [7:0] signal_or_1;
    wire [7:0] signal_wire;
    reg [7:0] lost;
    wire [23:0] signal_const_20;
    wire [31:0] signal_cat_61;
    wire [2:0] signal_cat_62;
    wire [6:0] signal_cat_63;
    wire [14:0] signal_cat_64;
    wire [11:0] signal_const_21;
    wire signal_eq_10;
    wire host_fifo_lost;
    wire [1:0] signal_cat_65;
    wire [3:0] signal_cat_66;
    wire [7:0] signal_cat_67;
    wire [15:0] signal_cat_68;
    wire [30:0] signal_cat_69;
    wire [31:0] signal_cat_70;
    wire [31:0] signal_and_33;
    wire [31:0] signal_or_2;
    wire [31:0] signal_or_3;
    wire signal_not_2;
    wire signal_not_3;
    wire signal_not_4;
    wire signal_not_5;
    wire signal_not_6;
    wire signal_not_7;
    wire signal_not_8;
    wire signal_not_9;
    wire signal_select_67;
    wire signal_not_10;
    wire signal_select_68;
    wire signal_not_11;
    wire signal_select_69;
    wire signal_not_12;
    wire signal_select_70;
    wire signal_not_13;
    wire signal_select_71;
    wire signal_not_14;
    wire signal_select_72;
    wire signal_not_15;
    wire signal_select_73;
    wire signal_not_16;
    wire signal_select_74;
    wire signal_not_17;
    wire [15:0] signal_cat_71;
    wire [15:0] signal_const_22;
    wire [31:0] signal_cat_72;
    wire [2:0] signal_cat_73;
    wire [6:0] signal_cat_74;
    wire [14:0] signal_cat_75;
    wire [11:0] signal_const_23;
    wire signal_eq_11;
    wire host_fifo_status;
    wire [1:0] signal_cat_76;
    wire [3:0] signal_cat_77;
    wire [7:0] signal_cat_78;
    wire [15:0] signal_cat_79;
    wire [30:0] signal_cat_80;
    wire [31:0] signal_cat_81;
    wire [31:0] signal_and_34;
    wire [15:0] signal_select_75;
    wire [15:0] signal_select_76;
    wire [15:0] signal_select_77;
    wire [15:0] signal_select_78;
    wire [15:0] signal_select_79;
    wire [15:0] signal_select_80;
    wire [15:0] signal_select_81;
    wire [15:0] signal_select_82;
    reg [15:0] signal_mux_12;
    wire vdd;
    wire [16:0] signal_cat_82;
    wire [14:0] signal_const_24;
    wire [31:0] signal_cat_83;
    wire [2:0] signal_cat_84;
    wire [6:0] signal_cat_85;
    wire [14:0] signal_cat_86;
    wire signal_select_83;
    wire signal_select_84;
    wire signal_select_85;
    wire signal_select_86;
    wire signal_select_87;
    wire signal_select_88;
    wire signal_select_89;
    wire signal_select_90;
    reg signal_mux_13;
    wire signal_not_18;
    wire signal_and_35;
    wire [1:0] signal_cat_87;
    wire [3:0] signal_cat_88;
    wire [7:0] signal_cat_89;
    wire [15:0] signal_cat_90;
    wire [30:0] signal_cat_91;
    wire [31:0] signal_cat_92;
    wire [31:0] signal_and_36;
    wire [31:0] signal_or_4;
    wire signal_select_91;
    wire [15:0] signal_cat_93;
    wire signal_select_92;
    wire [15:0] signal_cat_94;
    wire signal_select_93;
    wire [15:0] signal_cat_95;
    wire signal_select_94;
    wire [15:0] signal_cat_96;
    wire signal_select_95;
    wire [15:0] signal_cat_97;
    wire signal_select_96;
    wire [15:0] signal_cat_98;
    wire signal_select_97;
    wire [15:0] signal_cat_99;
    wire signal_select_98;
    wire [15:0] signal_cat_100;
    reg [15:0] signal_mux_14;
    wire [31:0] signal_cat_101;
    wire [2:0] signal_cat_102;
    wire [6:0] signal_cat_103;
    wire [14:0] signal_cat_104;
    wire [1:0] signal_cat_105;
    wire [3:0] signal_cat_106;
    wire [7:0] signal_cat_107;
    wire [15:0] signal_cat_108;
    wire [30:0] signal_cat_109;
    wire [31:0] signal_cat_110;
    wire [31:0] signal_and_37;
    wire [31:0] signal_cat_111;
    wire [2:0] signal_cat_112;
    wire [6:0] signal_cat_113;
    wire [14:0] signal_cat_114;
    wire [1:0] signal_cat_115;
    wire [3:0] signal_cat_116;
    wire [7:0] signal_cat_117;
    wire [15:0] signal_cat_118;
    wire [30:0] signal_cat_119;
    wire [31:0] signal_cat_120;
    wire [31:0] signal_and_38;
    wire [31:0] signal_or_5;
    wire [31:0] signal_or_6;
    wire [31:0] signal_or_7;
    wire [31:0] signal_or_8;
    wire signal_not_19;
    wire signal_and_39;
    wire [31:0] signal_mux_15;
    reg [31:0] rdata;
    wire signal_const_28;
    wire signal_not_20;
    wire signal_and_40;
    reg read_program;
    wire [31:0] signal_mux_16;
    wire signal_select_99;
    wire signal_or_9;
    wire signal_select_100;
    wire signal_or_10;
    wire signal_select_101;
    wire signal_or_11;
    wire signal_select_102;
    wire signal_or_12;
    wire signal_select_103;
    wire signal_or_13;
    wire signal_select_104;
    wire signal_or_14;
    wire signal_select_105;
    wire signal_or_15;
    wire signal_select_106;
    wire signal_or_16;
    wire [7:0] signal_cat_121;
    wire signal_mux_17;
    wire signal_mux_18;
    wire signal_mux_19;
    wire signal_mux_20;
    wire signal_mux_21;
    wire signal_mux_22;
    wire signal_mux_23;
    wire signal_select_107;
    wire [3:0] signal_const_29;
    wire [3:0] signal_select_108;
    wire signal_eq_12;
    wire signal_select_109;
    wire signal_and_41;
    wire [3:0] signal_select_110;
    wire signal_eq_13;
    wire signal_select_111;
    wire signal_and_42;
    wire signal_or_17;
    wire [3:0] signal_select_112;
    wire signal_eq_14;
    wire signal_select_113;
    wire signal_and_43;
    wire [3:0] signal_select_114;
    wire signal_eq_15;
    wire signal_select_115;
    wire signal_and_44;
    wire signal_or_18;
    wire signal_or_19;
    wire [3:0] signal_select_116;
    wire signal_eq_16;
    wire signal_select_117;
    wire signal_and_45;
    wire [3:0] signal_select_118;
    wire signal_eq_17;
    wire signal_select_119;
    wire signal_and_46;
    wire signal_or_20;
    wire [3:0] signal_select_120;
    wire signal_eq_18;
    wire signal_select_121;
    wire signal_and_47;
    wire [3:0] signal_select_122;
    wire signal_eq_19;
    wire signal_select_123;
    wire signal_and_48;
    wire signal_or_21;
    wire signal_or_22;
    wire signal_or_23;
    wire signal_mux_24;
    wire signal_mux_25;
    wire signal_mux_26;
    wire signal_mux_27;
    wire signal_mux_28;
    wire signal_mux_29;
    wire signal_mux_30;
    wire signal_mux_31;
    wire signal_select_124;
    wire [3:0] signal_const_37;
    wire [3:0] signal_select_125;
    wire signal_eq_20;
    wire signal_select_126;
    wire signal_and_49;
    wire [3:0] signal_select_127;
    wire signal_eq_21;
    wire signal_select_128;
    wire signal_and_50;
    wire signal_or_24;
    wire [3:0] signal_select_129;
    wire signal_eq_22;
    wire signal_select_130;
    wire signal_and_51;
    wire [3:0] signal_select_131;
    wire signal_eq_23;
    wire signal_select_132;
    wire signal_and_52;
    wire signal_or_25;
    wire signal_or_26;
    wire [3:0] signal_select_133;
    wire signal_eq_24;
    wire signal_select_134;
    wire signal_and_53;
    wire [3:0] signal_select_135;
    wire signal_eq_25;
    wire signal_select_136;
    wire signal_and_54;
    wire signal_or_27;
    wire [3:0] signal_select_137;
    wire signal_eq_26;
    wire signal_select_138;
    wire signal_and_55;
    wire [3:0] signal_select_139;
    wire signal_eq_27;
    wire signal_select_140;
    wire signal_and_56;
    wire signal_or_28;
    wire signal_or_29;
    wire signal_or_30;
    wire signal_mux_32;
    wire signal_mux_33;
    wire signal_mux_34;
    wire signal_mux_35;
    wire signal_mux_36;
    wire signal_mux_37;
    wire signal_mux_38;
    wire signal_mux_39;
    wire signal_select_141;
    wire [3:0] signal_const_45;
    wire [3:0] signal_select_142;
    wire signal_eq_28;
    wire signal_select_143;
    wire signal_and_57;
    wire [3:0] signal_select_144;
    wire signal_eq_29;
    wire signal_select_145;
    wire signal_and_58;
    wire signal_or_31;
    wire [3:0] signal_select_146;
    wire signal_eq_30;
    wire signal_select_147;
    wire signal_and_59;
    wire [3:0] signal_select_148;
    wire signal_eq_31;
    wire signal_select_149;
    wire signal_and_60;
    wire signal_or_32;
    wire signal_or_33;
    wire [3:0] signal_select_150;
    wire signal_eq_32;
    wire signal_select_151;
    wire signal_and_61;
    wire [3:0] signal_select_152;
    wire signal_eq_33;
    wire signal_select_153;
    wire signal_and_62;
    wire signal_or_34;
    wire [3:0] signal_select_154;
    wire signal_eq_34;
    wire signal_select_155;
    wire signal_and_63;
    wire [3:0] signal_select_156;
    wire signal_eq_35;
    wire signal_select_157;
    wire signal_and_64;
    wire signal_or_35;
    wire signal_or_36;
    wire signal_or_37;
    wire signal_mux_40;
    wire signal_mux_41;
    wire signal_mux_42;
    wire signal_mux_43;
    wire signal_mux_44;
    wire signal_mux_45;
    wire signal_mux_46;
    wire signal_mux_47;
    wire signal_select_158;
    wire [3:0] signal_const_53;
    wire [3:0] signal_select_159;
    wire signal_eq_36;
    wire signal_select_160;
    wire signal_and_65;
    wire [3:0] signal_select_161;
    wire signal_eq_37;
    wire signal_select_162;
    wire signal_and_66;
    wire signal_or_38;
    wire [3:0] signal_select_163;
    wire signal_eq_38;
    wire signal_select_164;
    wire signal_and_67;
    wire [3:0] signal_select_165;
    wire signal_eq_39;
    wire signal_select_166;
    wire signal_and_68;
    wire signal_or_39;
    wire signal_or_40;
    wire [3:0] signal_select_167;
    wire signal_eq_40;
    wire signal_select_168;
    wire signal_and_69;
    wire [3:0] signal_select_169;
    wire signal_eq_41;
    wire signal_select_170;
    wire signal_and_70;
    wire signal_or_41;
    wire [3:0] signal_select_171;
    wire signal_eq_42;
    wire signal_select_172;
    wire signal_and_71;
    wire [3:0] signal_select_173;
    wire signal_eq_43;
    wire signal_select_174;
    wire signal_and_72;
    wire signal_or_42;
    wire signal_or_43;
    wire signal_or_44;
    wire signal_mux_48;
    wire signal_mux_49;
    wire signal_mux_50;
    wire signal_mux_51;
    wire signal_mux_52;
    wire signal_mux_53;
    wire signal_mux_54;
    wire signal_mux_55;
    wire signal_select_175;
    wire [3:0] signal_const_61;
    wire [3:0] signal_select_176;
    wire signal_eq_44;
    wire signal_select_177;
    wire signal_and_73;
    wire [3:0] signal_select_178;
    wire signal_eq_45;
    wire signal_select_179;
    wire signal_and_74;
    wire signal_or_45;
    wire [3:0] signal_select_180;
    wire signal_eq_46;
    wire signal_select_181;
    wire signal_and_75;
    wire [3:0] signal_select_182;
    wire signal_eq_47;
    wire signal_select_183;
    wire signal_and_76;
    wire signal_or_46;
    wire signal_or_47;
    wire [3:0] signal_select_184;
    wire signal_eq_48;
    wire signal_select_185;
    wire signal_and_77;
    wire [3:0] signal_select_186;
    wire signal_eq_49;
    wire signal_select_187;
    wire signal_and_78;
    wire signal_or_48;
    wire [3:0] signal_select_188;
    wire signal_eq_50;
    wire signal_select_189;
    wire signal_and_79;
    wire [3:0] signal_select_190;
    wire signal_eq_51;
    wire signal_select_191;
    wire signal_and_80;
    wire signal_or_49;
    wire signal_or_50;
    wire signal_or_51;
    wire signal_mux_56;
    wire signal_mux_57;
    wire signal_mux_58;
    wire signal_mux_59;
    wire signal_mux_60;
    wire signal_mux_61;
    wire signal_mux_62;
    wire signal_mux_63;
    wire signal_select_192;
    wire [3:0] signal_const_69;
    wire [3:0] signal_select_193;
    wire signal_eq_52;
    wire signal_select_194;
    wire signal_and_81;
    wire [3:0] signal_select_195;
    wire signal_eq_53;
    wire signal_select_196;
    wire signal_and_82;
    wire signal_or_52;
    wire [3:0] signal_select_197;
    wire signal_eq_54;
    wire signal_select_198;
    wire signal_and_83;
    wire [3:0] signal_select_199;
    wire signal_eq_55;
    wire signal_select_200;
    wire signal_and_84;
    wire signal_or_53;
    wire signal_or_54;
    wire [3:0] signal_select_201;
    wire signal_eq_56;
    wire signal_select_202;
    wire signal_and_85;
    wire [3:0] signal_select_203;
    wire signal_eq_57;
    wire signal_select_204;
    wire signal_and_86;
    wire signal_or_55;
    wire [3:0] signal_select_205;
    wire signal_eq_58;
    wire signal_select_206;
    wire signal_and_87;
    wire [3:0] signal_select_207;
    wire signal_eq_59;
    wire signal_select_208;
    wire signal_and_88;
    wire signal_or_56;
    wire signal_or_57;
    wire signal_or_58;
    wire signal_mux_64;
    wire signal_mux_65;
    wire signal_mux_66;
    wire signal_mux_67;
    wire signal_mux_68;
    wire signal_mux_69;
    wire signal_mux_70;
    wire signal_mux_71;
    wire signal_select_209;
    wire [3:0] signal_const_77;
    wire [3:0] signal_select_210;
    wire signal_eq_60;
    wire signal_select_211;
    wire signal_and_89;
    wire [3:0] signal_select_212;
    wire signal_eq_61;
    wire signal_select_213;
    wire signal_and_90;
    wire signal_or_59;
    wire [3:0] signal_select_214;
    wire signal_eq_62;
    wire signal_select_215;
    wire signal_and_91;
    wire [3:0] signal_select_216;
    wire signal_eq_63;
    wire signal_select_217;
    wire signal_and_92;
    wire signal_or_60;
    wire signal_or_61;
    wire [3:0] signal_select_218;
    wire signal_eq_64;
    wire signal_select_219;
    wire signal_and_93;
    wire [3:0] signal_select_220;
    wire signal_eq_65;
    wire signal_select_221;
    wire signal_and_94;
    wire signal_or_62;
    wire [3:0] signal_select_222;
    wire signal_eq_66;
    wire signal_select_223;
    wire signal_and_95;
    wire [3:0] signal_select_224;
    wire signal_eq_67;
    wire signal_select_225;
    wire signal_and_96;
    wire signal_or_63;
    wire signal_or_64;
    wire signal_or_65;
    wire signal_mux_72;
    wire signal_mux_73;
    wire signal_mux_74;
    wire signal_mux_75;
    wire signal_mux_76;
    wire signal_mux_77;
    wire signal_mux_78;
    wire signal_mux_79;
    wire signal_select_226;
    wire [3:0] signal_const_85;
    wire [3:0] signal_select_227;
    wire signal_eq_68;
    wire signal_select_228;
    wire signal_and_97;
    wire [3:0] signal_select_229;
    wire signal_eq_69;
    wire signal_select_230;
    wire signal_and_98;
    wire signal_or_66;
    wire [3:0] signal_select_231;
    wire signal_eq_70;
    wire signal_select_232;
    wire signal_and_99;
    wire [3:0] signal_select_233;
    wire signal_eq_71;
    wire signal_select_234;
    wire signal_and_100;
    wire signal_or_67;
    wire signal_or_68;
    wire [3:0] signal_select_235;
    wire signal_eq_72;
    wire signal_select_236;
    wire signal_and_101;
    wire [3:0] signal_select_237;
    wire signal_eq_73;
    wire signal_select_238;
    wire signal_and_102;
    wire signal_or_69;
    wire [3:0] signal_select_239;
    wire signal_eq_74;
    wire signal_select_240;
    wire signal_and_103;
    wire [3:0] signal_select_241;
    wire signal_eq_75;
    wire signal_select_242;
    wire signal_and_104;
    wire signal_or_70;
    wire signal_or_71;
    wire signal_or_72;
    wire signal_mux_80;
    wire signal_mux_81;
    wire signal_mux_82;
    wire signal_mux_83;
    wire signal_mux_84;
    wire signal_mux_85;
    wire signal_mux_86;
    wire signal_mux_87;
    wire signal_select_243;
    wire [3:0] signal_const_93;
    wire [3:0] signal_select_244;
    wire signal_eq_76;
    wire signal_select_245;
    wire signal_and_105;
    wire [3:0] signal_select_246;
    wire signal_eq_77;
    wire signal_select_247;
    wire signal_and_106;
    wire signal_or_73;
    wire [3:0] signal_select_248;
    wire signal_eq_78;
    wire signal_select_249;
    wire signal_and_107;
    wire [3:0] signal_select_250;
    wire signal_eq_79;
    wire signal_select_251;
    wire signal_and_108;
    wire signal_or_74;
    wire signal_or_75;
    wire [3:0] signal_select_252;
    wire signal_eq_80;
    wire signal_select_253;
    wire signal_and_109;
    wire [3:0] signal_select_254;
    wire signal_eq_81;
    wire signal_select_255;
    wire signal_and_110;
    wire signal_or_76;
    wire [3:0] signal_select_256;
    wire signal_eq_82;
    wire signal_select_257;
    wire signal_and_111;
    wire [3:0] signal_select_258;
    wire signal_eq_83;
    wire signal_select_259;
    wire signal_and_112;
    wire signal_or_77;
    wire signal_or_78;
    wire signal_or_79;
    wire signal_mux_88;
    wire signal_mux_89;
    wire signal_mux_90;
    wire signal_mux_91;
    wire signal_mux_92;
    wire signal_mux_93;
    wire signal_mux_94;
    wire signal_mux_95;
    wire signal_select_260;
    wire [3:0] signal_const_101;
    wire [3:0] signal_select_261;
    wire signal_eq_84;
    wire signal_select_262;
    wire signal_and_113;
    wire [3:0] signal_select_263;
    wire signal_eq_85;
    wire signal_select_264;
    wire signal_and_114;
    wire signal_or_80;
    wire [3:0] signal_select_265;
    wire signal_eq_86;
    wire signal_select_266;
    wire signal_and_115;
    wire [3:0] signal_select_267;
    wire signal_eq_87;
    wire signal_select_268;
    wire signal_and_116;
    wire signal_or_81;
    wire signal_or_82;
    wire [3:0] signal_select_269;
    wire signal_eq_88;
    wire signal_select_270;
    wire signal_and_117;
    wire [3:0] signal_select_271;
    wire signal_eq_89;
    wire signal_select_272;
    wire signal_and_118;
    wire signal_or_83;
    wire [3:0] signal_select_273;
    wire signal_eq_90;
    wire signal_select_274;
    wire signal_and_119;
    wire [3:0] signal_select_275;
    wire signal_eq_91;
    wire signal_select_276;
    wire signal_and_120;
    wire signal_or_84;
    wire signal_or_85;
    wire signal_or_86;
    wire signal_mux_96;
    wire signal_mux_97;
    wire signal_mux_98;
    wire signal_mux_99;
    wire signal_mux_100;
    wire signal_mux_101;
    wire signal_mux_102;
    wire signal_mux_103;
    wire signal_select_277;
    wire [3:0] signal_const_109;
    wire [3:0] signal_select_278;
    wire signal_eq_92;
    wire signal_select_279;
    wire signal_and_121;
    wire [3:0] signal_select_280;
    wire signal_eq_93;
    wire signal_select_281;
    wire signal_and_122;
    wire signal_or_87;
    wire [3:0] signal_select_282;
    wire signal_eq_94;
    wire signal_select_283;
    wire signal_and_123;
    wire [3:0] signal_select_284;
    wire signal_eq_95;
    wire signal_select_285;
    wire signal_and_124;
    wire signal_or_88;
    wire signal_or_89;
    wire [3:0] signal_select_286;
    wire signal_eq_96;
    wire signal_select_287;
    wire signal_and_125;
    wire [3:0] signal_select_288;
    wire signal_eq_97;
    wire signal_select_289;
    wire signal_and_126;
    wire signal_or_90;
    wire [3:0] signal_select_290;
    wire signal_eq_98;
    wire signal_select_291;
    wire signal_and_127;
    wire [3:0] signal_select_292;
    wire signal_eq_99;
    wire signal_select_293;
    wire signal_and_128;
    wire signal_or_91;
    wire signal_or_92;
    wire signal_or_93;
    wire signal_mux_104;
    wire signal_mux_105;
    wire signal_mux_106;
    wire signal_mux_107;
    wire signal_mux_108;
    wire signal_mux_109;
    wire signal_mux_110;
    wire signal_mux_111;
    wire signal_select_294;
    wire [3:0] signal_const_117;
    wire [3:0] signal_select_295;
    wire signal_eq_100;
    wire signal_select_296;
    wire signal_and_129;
    wire [3:0] signal_select_297;
    wire signal_eq_101;
    wire signal_select_298;
    wire signal_and_130;
    wire signal_or_94;
    wire [3:0] signal_select_299;
    wire signal_eq_102;
    wire signal_select_300;
    wire signal_and_131;
    wire [3:0] signal_select_301;
    wire signal_eq_103;
    wire signal_select_302;
    wire signal_and_132;
    wire signal_or_95;
    wire signal_or_96;
    wire [3:0] signal_select_303;
    wire signal_eq_104;
    wire signal_select_304;
    wire signal_and_133;
    wire [3:0] signal_select_305;
    wire signal_eq_105;
    wire signal_select_306;
    wire signal_and_134;
    wire signal_or_97;
    wire [3:0] signal_select_307;
    wire signal_eq_106;
    wire signal_select_308;
    wire signal_and_135;
    wire [3:0] signal_select_309;
    wire signal_eq_107;
    wire signal_select_310;
    wire signal_and_136;
    wire signal_or_98;
    wire signal_or_99;
    wire signal_or_100;
    wire signal_mux_112;
    wire signal_mux_113;
    wire signal_mux_114;
    wire signal_mux_115;
    wire signal_mux_116;
    wire signal_mux_117;
    wire signal_mux_118;
    wire signal_mux_119;
    wire signal_select_311;
    wire [3:0] signal_const_125;
    wire [3:0] signal_select_312;
    wire signal_eq_108;
    wire signal_select_313;
    wire signal_and_137;
    wire [3:0] signal_select_314;
    wire signal_eq_109;
    wire signal_select_315;
    wire signal_and_138;
    wire signal_or_101;
    wire [3:0] signal_select_316;
    wire signal_eq_110;
    wire signal_select_317;
    wire signal_and_139;
    wire [3:0] signal_select_318;
    wire signal_eq_111;
    wire signal_select_319;
    wire signal_and_140;
    wire signal_or_102;
    wire signal_or_103;
    wire [3:0] signal_select_320;
    wire signal_eq_112;
    wire signal_select_321;
    wire signal_and_141;
    wire [3:0] signal_select_322;
    wire signal_eq_113;
    wire signal_select_323;
    wire signal_and_142;
    wire signal_or_104;
    wire [3:0] signal_select_324;
    wire signal_eq_114;
    wire signal_select_325;
    wire signal_and_143;
    wire [3:0] signal_select_326;
    wire signal_eq_115;
    wire signal_select_327;
    wire signal_and_144;
    wire signal_or_105;
    wire signal_or_106;
    wire signal_or_107;
    wire signal_mux_120;
    wire signal_mux_121;
    wire signal_mux_122;
    wire signal_mux_123;
    wire signal_mux_124;
    wire signal_mux_125;
    wire signal_mux_126;
    wire signal_mux_127;
    wire signal_select_328;
    wire [3:0] signal_const_133;
    wire [3:0] signal_select_329;
    wire signal_eq_116;
    wire signal_select_330;
    wire signal_and_145;
    wire [3:0] signal_select_331;
    wire signal_eq_117;
    wire signal_select_332;
    wire signal_and_146;
    wire signal_or_108;
    wire [3:0] signal_select_333;
    wire signal_eq_118;
    wire signal_select_334;
    wire signal_and_147;
    wire [3:0] signal_select_335;
    wire signal_eq_119;
    wire signal_select_336;
    wire signal_and_148;
    wire signal_or_109;
    wire signal_or_110;
    wire [3:0] signal_select_337;
    wire signal_eq_120;
    wire signal_select_338;
    wire signal_and_149;
    wire [3:0] signal_select_339;
    wire signal_eq_121;
    wire signal_select_340;
    wire signal_and_150;
    wire signal_or_111;
    wire [3:0] signal_select_341;
    wire signal_eq_122;
    wire signal_select_342;
    wire signal_and_151;
    wire [3:0] signal_select_343;
    wire signal_eq_123;
    wire signal_select_344;
    wire signal_and_152;
    wire signal_or_112;
    wire signal_or_113;
    wire signal_or_114;
    wire signal_mux_128;
    wire signal_mux_129;
    wire signal_mux_130;
    wire signal_mux_131;
    wire signal_mux_132;
    wire signal_mux_133;
    wire signal_mux_134;
    wire signal_mux_135;
    wire signal_select_345;
    wire [3:0] signal_const_141;
    wire [3:0] signal_select_346;
    wire signal_eq_124;
    wire signal_select_347;
    wire signal_and_153;
    wire [3:0] signal_select_348;
    wire signal_eq_125;
    wire signal_select_349;
    wire signal_and_154;
    wire signal_or_115;
    wire [3:0] signal_select_350;
    wire signal_eq_126;
    wire signal_select_351;
    wire signal_and_155;
    wire [3:0] signal_select_352;
    wire signal_eq_127;
    wire signal_select_353;
    wire signal_and_156;
    wire signal_or_116;
    wire signal_or_117;
    wire [3:0] signal_select_354;
    wire signal_eq_128;
    wire signal_select_355;
    wire signal_and_157;
    wire [3:0] signal_select_356;
    wire signal_eq_129;
    wire signal_select_357;
    wire signal_and_158;
    wire signal_or_118;
    wire [3:0] signal_select_358;
    wire signal_eq_130;
    wire signal_select_359;
    wire signal_and_159;
    wire [3:0] signal_select_360;
    wire signal_eq_131;
    wire signal_select_361;
    wire signal_and_160;
    wire signal_or_119;
    wire signal_or_120;
    wire signal_or_121;
    wire signal_mux_136;
    wire signal_mux_137;
    wire signal_mux_138;
    wire signal_mux_139;
    wire signal_mux_140;
    wire signal_mux_141;
    wire signal_mux_142;
    wire signal_mux_143;
    wire signal_select_362;
    wire [3:0] signal_const_149;
    wire [3:0] signal_select_363;
    wire signal_eq_132;
    wire signal_select_364;
    wire signal_and_161;
    wire [3:0] signal_select_365;
    wire signal_eq_133;
    wire signal_select_366;
    wire signal_and_162;
    wire signal_or_122;
    wire [3:0] signal_select_367;
    wire signal_eq_134;
    wire signal_select_368;
    wire signal_and_163;
    wire [3:0] signal_select_369;
    wire signal_eq_135;
    wire signal_select_370;
    wire signal_and_164;
    wire signal_or_123;
    wire signal_or_124;
    wire [3:0] signal_select_371;
    wire signal_eq_136;
    wire signal_select_372;
    wire signal_and_165;
    wire [3:0] signal_select_373;
    wire signal_eq_137;
    wire signal_select_374;
    wire signal_and_166;
    wire signal_or_125;
    wire [3:0] signal_select_375;
    wire signal_eq_138;
    wire signal_select_376;
    wire signal_and_167;
    wire [3:0] signal_select_377;
    wire signal_eq_139;
    wire [7:0] signal_const_157;
    wire signal_eq_140;
    wire signal_and_168;
    wire [1:0] signal_select_378;
    wire signal_eq_141;
    wire signal_and_169;
    wire signal_and_170;
    wire signal_eq_142;
    wire signal_and_171;
    wire signal_and_172;
    wire signal_and_173;
    wire signal_eq_143;
    wire signal_and_174;
    wire signal_and_175;
    wire signal_and_176;
    wire signal_eq_144;
    wire signal_and_177;
    wire signal_and_178;
    wire signal_and_179;
    wire signal_eq_145;
    wire signal_and_180;
    wire signal_and_181;
    wire signal_and_182;
    wire signal_eq_146;
    wire signal_and_183;
    wire signal_and_184;
    wire signal_and_185;
    wire signal_eq_147;
    wire signal_and_186;
    wire signal_and_187;
    wire signal_and_188;
    wire signal_eq_148;
    wire signal_and_189;
    wire signal_and_190;
    wire signal_and_191;
    wire signal_eq_149;
    wire signal_and_192;
    wire signal_and_193;
    wire signal_and_194;
    wire signal_or_126;
    wire signal_or_127;
    wire signal_or_128;
    wire signal_or_129;
    wire signal_or_130;
    wire signal_or_131;
    wire signal_or_132;
    wire signal_eq_150;
    wire signal_and_195;
    wire signal_and_196;
    wire signal_and_197;
    wire signal_eq_151;
    wire signal_and_198;
    wire signal_and_199;
    wire signal_and_200;
    wire signal_eq_152;
    wire signal_and_201;
    wire signal_and_202;
    wire signal_and_203;
    wire signal_eq_153;
    wire signal_and_204;
    wire signal_and_205;
    wire signal_and_206;
    wire signal_eq_154;
    wire signal_and_207;
    wire signal_and_208;
    wire signal_and_209;
    wire signal_eq_155;
    wire signal_and_210;
    wire signal_and_211;
    wire signal_and_212;
    wire signal_eq_156;
    wire signal_and_213;
    wire signal_and_214;
    wire signal_and_215;
    wire signal_eq_157;
    wire signal_and_216;
    wire signal_and_217;
    wire signal_and_218;
    wire signal_or_133;
    wire signal_or_134;
    wire signal_or_135;
    wire signal_or_136;
    wire signal_or_137;
    wire signal_or_138;
    wire signal_or_139;
    wire signal_eq_158;
    wire signal_and_219;
    wire signal_and_220;
    wire signal_and_221;
    wire signal_eq_159;
    wire signal_and_222;
    wire signal_and_223;
    wire signal_and_224;
    wire signal_eq_160;
    wire signal_and_225;
    wire signal_and_226;
    wire signal_and_227;
    wire signal_eq_161;
    wire signal_and_228;
    wire signal_and_229;
    wire signal_and_230;
    wire signal_eq_162;
    wire signal_and_231;
    wire signal_and_232;
    wire signal_and_233;
    wire signal_eq_163;
    wire signal_and_234;
    wire signal_and_235;
    wire signal_and_236;
    wire signal_eq_164;
    wire signal_and_237;
    wire signal_and_238;
    wire signal_and_239;
    wire signal_eq_165;
    wire signal_and_240;
    wire signal_and_241;
    wire signal_and_242;
    wire signal_or_140;
    wire signal_or_141;
    wire signal_or_142;
    wire signal_or_143;
    wire signal_or_144;
    wire signal_or_145;
    wire signal_or_146;
    wire signal_eq_166;
    wire signal_and_243;
    wire signal_and_244;
    wire signal_and_245;
    wire signal_eq_167;
    wire signal_and_246;
    wire signal_and_247;
    wire signal_and_248;
    wire signal_eq_168;
    wire signal_and_249;
    wire signal_and_250;
    wire signal_and_251;
    wire signal_eq_169;
    wire signal_and_252;
    wire signal_and_253;
    wire signal_and_254;
    wire signal_eq_170;
    wire signal_and_255;
    wire signal_and_256;
    wire signal_and_257;
    wire signal_eq_171;
    wire signal_and_258;
    wire signal_and_259;
    wire signal_and_260;
    wire signal_eq_172;
    wire signal_and_261;
    wire signal_and_262;
    wire signal_and_263;
    wire signal_eq_173;
    wire signal_and_264;
    wire signal_and_265;
    wire signal_and_266;
    wire signal_or_147;
    wire signal_or_148;
    wire signal_or_149;
    wire signal_or_150;
    wire signal_or_151;
    wire signal_or_152;
    wire signal_or_153;
    wire signal_eq_174;
    wire signal_and_267;
    wire signal_and_268;
    wire signal_and_269;
    wire signal_eq_175;
    wire signal_and_270;
    wire signal_and_271;
    wire signal_and_272;
    wire signal_eq_176;
    wire signal_and_273;
    wire signal_and_274;
    wire signal_and_275;
    wire signal_eq_177;
    wire signal_and_276;
    wire signal_and_277;
    wire signal_and_278;
    wire signal_eq_178;
    wire signal_and_279;
    wire signal_and_280;
    wire signal_and_281;
    wire signal_eq_179;
    wire signal_and_282;
    wire signal_and_283;
    wire signal_and_284;
    wire signal_eq_180;
    wire signal_and_285;
    wire signal_and_286;
    wire signal_and_287;
    wire signal_eq_181;
    wire signal_and_288;
    wire signal_and_289;
    wire signal_and_290;
    wire signal_or_154;
    wire signal_or_155;
    wire signal_or_156;
    wire signal_or_157;
    wire signal_or_158;
    wire signal_or_159;
    wire signal_or_160;
    wire signal_eq_182;
    wire signal_and_291;
    wire signal_and_292;
    wire signal_and_293;
    wire signal_eq_183;
    wire signal_and_294;
    wire signal_and_295;
    wire signal_and_296;
    wire signal_eq_184;
    wire signal_and_297;
    wire signal_and_298;
    wire signal_and_299;
    wire signal_eq_185;
    wire signal_and_300;
    wire signal_and_301;
    wire signal_and_302;
    wire signal_eq_186;
    wire signal_and_303;
    wire signal_and_304;
    wire signal_and_305;
    wire signal_eq_187;
    wire signal_and_306;
    wire signal_and_307;
    wire signal_and_308;
    wire signal_eq_188;
    wire signal_and_309;
    wire signal_and_310;
    wire signal_and_311;
    wire signal_eq_189;
    wire signal_and_312;
    wire signal_and_313;
    wire signal_and_314;
    wire signal_or_161;
    wire signal_or_162;
    wire signal_or_163;
    wire signal_or_164;
    wire signal_or_165;
    wire signal_or_166;
    wire signal_or_167;
    wire signal_eq_190;
    wire signal_and_315;
    wire signal_and_316;
    wire signal_and_317;
    wire signal_eq_191;
    wire signal_and_318;
    wire signal_and_319;
    wire signal_and_320;
    wire signal_eq_192;
    wire signal_and_321;
    wire signal_and_322;
    wire signal_and_323;
    wire signal_eq_193;
    wire signal_and_324;
    wire signal_and_325;
    wire signal_and_326;
    wire signal_eq_194;
    wire signal_and_327;
    wire signal_and_328;
    wire signal_and_329;
    wire signal_eq_195;
    wire signal_and_330;
    wire signal_and_331;
    wire signal_and_332;
    wire signal_eq_196;
    wire signal_and_333;
    wire signal_and_334;
    wire signal_and_335;
    wire signal_eq_197;
    wire signal_and_336;
    wire signal_and_337;
    wire signal_and_338;
    wire signal_or_168;
    wire signal_or_169;
    wire signal_or_170;
    wire signal_or_171;
    wire signal_or_172;
    wire signal_or_173;
    wire signal_or_174;
    wire [2:0] signal_mux_144;
    wire signal_eq_198;
    wire signal_mux_145;
    wire signal_mux_146;
    wire signal_and_339;
    wire signal_and_340;
    wire signal_and_341;
    wire [2:0] signal_mux_147;
    wire signal_eq_199;
    wire signal_mux_148;
    wire signal_mux_149;
    wire signal_and_342;
    wire signal_and_343;
    wire signal_and_344;
    wire [2:0] signal_mux_150;
    wire signal_eq_200;
    wire signal_mux_151;
    wire signal_mux_152;
    wire signal_and_345;
    wire signal_and_346;
    wire signal_and_347;
    wire [2:0] signal_mux_153;
    wire signal_eq_201;
    wire signal_mux_154;
    wire signal_mux_155;
    wire signal_and_348;
    wire signal_and_349;
    wire signal_and_350;
    wire [2:0] signal_mux_156;
    wire signal_eq_202;
    wire signal_mux_157;
    wire signal_mux_158;
    wire signal_and_351;
    wire signal_and_352;
    wire signal_and_353;
    wire [2:0] signal_mux_159;
    wire signal_eq_203;
    wire signal_mux_160;
    wire signal_mux_161;
    wire signal_and_354;
    wire signal_and_355;
    wire signal_and_356;
    wire [2:0] signal_mux_162;
    wire signal_eq_204;
    wire signal_mux_163;
    wire signal_mux_164;
    wire signal_and_357;
    wire signal_and_358;
    wire signal_and_359;
    wire [2:0] signal_select_379;
    wire [2:0] signal_wire_1;
    wire [2:0] signal_mux_165;
    wire signal_eq_205;
    wire signal_select_380;
    wire signal_wire_2;
    wire signal_mux_166;
    wire signal_select_381;
    wire signal_wire_3;
    wire signal_mux_167;
    wire signal_eq_206;
    wire signal_and_360;
    wire signal_and_361;
    wire [15:0] signal_select_382;
    wire [15:0] signal_select_383;
    wire [15:0] signal_mux_168;
    wire signal_eq_207;
    wire signal_and_362;
    wire [2:0] signal_select_384;
    wire [9:0] signal_select_385;
    wire signal_eq_208;
    wire signal_and_363;
    wire [9:0] signal_mux_169;
    wire signal_select_386;
    wire signal_eq_209;
    wire signal_and_364;
    wire signal_mux_170;
    wire signal_eq_210;
    wire signal_and_365;
    wire signal_eq_211;
    wire signal_and_366;
    wire signal_or_175;
    wire signal_eq_212;
    wire signal_and_367;
    wire [7:0] signal_cat_122;
    wire [7:0] signal_const_230;
    wire signal_eq_213;
    wire signal_and_368;
    wire [1:0] signal_select_387;
    wire signal_eq_214;
    wire signal_select_388;
    wire signal_wire_4;
    wire signal_not_21;
    wire signal_not_22;
    wire signal_eq_215;
    wire signal_and_369;
    wire signal_not_23;
    wire signal_eq_216;
    wire signal_and_370;
    wire signal_not_24;
    wire signal_not_25;
    wire signal_not_26;
    wire signal_eq_217;
    wire signal_and_371;
    wire signal_not_27;
    reg signal_mux_171;
    wire signal_not_28;
    wire [15:0] signal_select_389;
    wire [15:0] signal_select_390;
    wire [15:0] signal_mux_172;
    wire signal_eq_218;
    wire signal_and_372;
    wire [2:0] signal_select_391;
    wire [9:0] signal_select_392;
    wire signal_eq_219;
    wire signal_and_373;
    wire [9:0] signal_mux_173;
    wire signal_select_393;
    wire signal_eq_220;
    wire signal_and_374;
    wire signal_mux_174;
    wire signal_eq_221;
    wire signal_and_375;
    wire signal_eq_222;
    wire signal_and_376;
    wire signal_or_176;
    wire signal_eq_223;
    wire signal_and_377;
    wire [7:0] signal_cat_123;
    wire [7:0] signal_const_239;
    wire signal_eq_224;
    wire signal_and_378;
    wire [1:0] signal_select_394;
    wire signal_eq_225;
    wire [7:0] signal_const_241;
    wire [7:0] signal_select_395;
    wire signal_not_29;
    wire signal_and_379;
    wire signal_and_380;
    wire signal_eq_226;
    wire signal_and_381;
    wire signal_and_382;
    wire [20:0] signal_inst;
    wire signal_select_396;
    wire signal_not_30;
    wire signal_and_383;
    wire signal_and_384;
    wire signal_eq_227;
    wire signal_and_385;
    wire signal_and_386;
    wire [20:0] signal_inst_1;
    wire signal_select_397;
    wire signal_not_31;
    wire signal_and_387;
    wire signal_and_388;
    wire signal_eq_228;
    wire signal_and_389;
    wire signal_and_390;
    wire [20:0] signal_inst_2;
    wire signal_select_398;
    wire signal_not_32;
    wire signal_and_391;
    wire signal_and_392;
    wire signal_eq_229;
    wire signal_and_393;
    wire signal_and_394;
    wire [20:0] signal_inst_3;
    wire signal_select_399;
    wire signal_not_33;
    wire signal_and_395;
    wire signal_and_396;
    wire signal_eq_230;
    wire signal_and_397;
    wire signal_and_398;
    wire [20:0] signal_inst_4;
    wire signal_select_400;
    wire signal_not_34;
    wire signal_and_399;
    wire signal_and_400;
    wire signal_eq_231;
    wire signal_and_401;
    wire signal_and_402;
    wire [20:0] signal_inst_5;
    wire signal_select_401;
    wire signal_not_35;
    wire signal_and_403;
    wire signal_and_404;
    wire signal_eq_232;
    wire signal_and_405;
    wire signal_and_406;
    wire [20:0] signal_inst_6;
    wire signal_select_402;
    wire signal_not_36;
    wire signal_and_407;
    wire signal_and_408;
    wire [15:0] signal_select_403;
    wire [15:0] signal_wire_5;
    wire signal_select_404;
    wire signal_wire_6;
    wire signal_eq_233;
    wire signal_and_409;
    wire signal_and_410;
    wire [20:0] signal_inst_7;
    wire signal_select_405;
    reg signal_mux_175;
    wire signal_select_406;
    wire signal_select_407;
    wire signal_select_408;
    wire signal_select_409;
    wire signal_select_410;
    wire signal_select_411;
    wire signal_select_412;
    wire signal_select_413;
    reg signal_mux_176;
    wire signal_eq_234;
    wire signal_and_411;
    wire signal_and_412;
    wire signal_and_413;
    wire signal_and_414;
    wire signal_select_414;
    wire signal_eq_235;
    wire signal_and_415;
    wire signal_and_416;
    wire [20:0] signal_inst_8;
    wire [15:0] signal_select_415;
    wire signal_eq_236;
    wire signal_and_417;
    wire signal_and_418;
    wire signal_and_419;
    wire signal_and_420;
    wire signal_select_416;
    wire signal_eq_237;
    wire signal_and_421;
    wire signal_and_422;
    wire [20:0] signal_inst_9;
    wire [15:0] signal_select_417;
    wire signal_eq_238;
    wire signal_and_423;
    wire signal_and_424;
    wire signal_and_425;
    wire signal_and_426;
    wire signal_select_418;
    wire signal_eq_239;
    wire signal_and_427;
    wire signal_and_428;
    wire [20:0] signal_inst_10;
    wire [15:0] signal_select_419;
    wire signal_eq_240;
    wire signal_and_429;
    wire signal_and_430;
    wire signal_and_431;
    wire signal_and_432;
    wire signal_select_420;
    wire signal_eq_241;
    wire signal_and_433;
    wire signal_and_434;
    wire [20:0] signal_inst_11;
    wire [15:0] signal_select_421;
    wire signal_eq_242;
    wire signal_and_435;
    wire signal_and_436;
    wire signal_and_437;
    wire signal_and_438;
    wire signal_select_422;
    wire signal_eq_243;
    wire signal_and_439;
    wire signal_and_440;
    wire [20:0] signal_inst_12;
    wire [15:0] signal_select_423;
    wire signal_eq_244;
    wire signal_and_441;
    wire signal_and_442;
    wire signal_and_443;
    wire signal_and_444;
    wire signal_select_424;
    wire signal_eq_245;
    wire signal_and_445;
    wire signal_and_446;
    wire [20:0] signal_inst_13;
    wire [15:0] signal_select_425;
    wire signal_eq_246;
    wire signal_and_447;
    wire signal_and_448;
    wire signal_and_449;
    wire signal_and_450;
    wire signal_select_426;
    wire signal_eq_247;
    wire signal_and_451;
    wire signal_and_452;
    wire [20:0] signal_inst_14;
    wire [15:0] signal_select_427;
    wire signal_select_428;
    wire signal_wire_7;
    wire signal_eq_248;
    wire signal_and_453;
    wire signal_and_454;
    wire [8:0] signal_const_265;
    wire [8:0] signal_select_429;
    wire signal_eq_249;
    wire host_fifo;
    wire signal_and_455;
    wire signal_and_456;
    wire signal_select_430;
    wire signal_eq_250;
    wire signal_and_457;
    wire signal_and_458;
    wire [20:0] signal_inst_15;
    wire [15:0] signal_select_431;
    reg [15:0] signal_mux_177;
    wire [2:0] signal_select_432;
    wire signal_eq_251;
    wire signal_and_459;
    wire signal_and_460;
    wire [6:0] signal_const_268;
    wire [6:0] signal_select_433;
    reg [6:0] signal_reg;
    wire signal_eq_252;
    wire signal_and_461;
    wire signal_and_462;
    wire [6:0] signal_select_434;
    reg [6:0] signal_reg_1;
    reg [6:0] signal_mux_178;
    wire [3:0] signal_select_435;
    wire signal_select_436;
    wire signal_select_437;
    wire signal_select_438;
    wire signal_select_439;
    wire signal_select_440;
    wire signal_select_441;
    wire signal_select_442;
    wire signal_select_443;
    reg signal_mux_179;
    wire [15:0] signal_select_444;
    wire [15:0] signal_select_445;
    wire [15:0] signal_select_446;
    wire [15:0] signal_select_447;
    wire [15:0] signal_select_448;
    wire [15:0] signal_select_449;
    wire [15:0] signal_select_450;
    wire [15:0] signal_select_451;
    wire [15:0] signal_select_452;
    wire [15:0] signal_select_453;
    wire [15:0] signal_select_454;
    wire [15:0] signal_select_455;
    wire [15:0] signal_select_456;
    wire [15:0] signal_select_457;
    wire [15:0] signal_select_458;
    wire [15:0] signal_select_459;
    wire [15:0] signal_select_460;
    wire [15:0] signal_select_461;
    wire [15:0] signal_select_462;
    wire [15:0] signal_select_463;
    wire [15:0] signal_select_464;
    wire [15:0] signal_select_465;
    wire [15:0] signal_select_466;
    wire [15:0] signal_select_467;
    wire [15:0] signal_select_468;
    wire [15:0] signal_select_469;
    wire [15:0] signal_select_470;
    wire [15:0] signal_select_471;
    wire [15:0] signal_select_472;
    wire [15:0] signal_select_473;
    wire [15:0] signal_select_474;
    wire [15:0] signal_select_475;
    wire [4:0] signal_select_476;
    reg [15:0] signal_mux_180;
    wire [4:0] signal_select_477;
    wire [10:0] signal_const_272;
    wire [15:0] signal_cat_124;
    wire [15:0] signal_select_478;
    wire signal_and_463;
    wire [1:0] signal_select_479;
    wire signal_const_273;
    wire signal_select_480;
    wire signal_eq_253;
    wire signal_and_464;
    wire signal_and_465;
    wire [36:0] signal_inst_16;
    wire [15:0] signal_select_481;
    wire [4:0] signal_select_482;
    wire [15:0] signal_cat_125;
    wire [15:0] signal_select_483;
    wire signal_select_484;
    wire signal_wire_8;
    wire signal_select_485;
    wire signal_wire_9;
    wire signal_select_486;
    wire signal_wire_10;
    wire signal_and_466;
    wire [1:0] signal_select_487;
    wire signal_select_488;
    wire signal_eq_254;
    wire signal_and_467;
    wire signal_and_468;
    wire [36:0] signal_inst_17;
    wire [15:0] signal_select_489;
    wire [2:0] signal_select_490;
    reg [15:0] signal_mux_181;
    wire [4:0] signal_select_491;
    wire [9:0] signal_const_277;
    wire [14:0] signal_cat_126;
    wire signal_select_492;
    wire [15:0] signal_cat_127;
    wire [4:0] signal_select_493;
    wire [14:0] signal_cat_128;
    wire signal_select_494;
    wire [15:0] signal_cat_129;
    wire [4:0] signal_select_495;
    wire [14:0] signal_cat_130;
    wire signal_select_496;
    wire [15:0] signal_cat_131;
    wire [4:0] signal_select_497;
    wire [14:0] signal_cat_132;
    wire signal_select_498;
    wire [15:0] signal_cat_133;
    wire [4:0] signal_select_499;
    wire [14:0] signal_cat_134;
    wire signal_select_500;
    wire [15:0] signal_cat_135;
    wire [4:0] signal_select_501;
    wire [14:0] signal_cat_136;
    wire signal_select_502;
    wire [15:0] signal_cat_137;
    wire [4:0] signal_select_503;
    wire [14:0] signal_cat_138;
    wire signal_select_504;
    wire [15:0] signal_cat_139;
    wire [14:0] signal_cat_140;
    wire signal_select_505;
    wire [15:0] signal_cat_141;
    wire [2:0] signal_select_506;
    reg [15:0] signal_mux_182;
    wire [15:0] signal_cat_142;
    wire [15:0] signal_cat_143;
    wire [7:0] signal_const_288;
    wire signal_eq_255;
    wire [7:0] signal_const_289;
    wire signal_eq_256;
    wire signal_or_177;
    wire [15:0] signal_mux_183;
    wire [7:0] signal_const_290;
    wire signal_eq_257;
    wire [7:0] signal_const_291;
    wire signal_eq_258;
    wire signal_or_178;
    wire [15:0] signal_mux_184;
    wire [7:0] signal_const_292;
    wire signal_eq_259;
    wire [15:0] signal_mux_185;
    wire signal_eq_260;
    wire [15:0] signal_mux_186;
    wire [4:0] signal_const_294;
    wire [4:0] signal_select_507;
    wire signal_eq_261;
    wire [15:0] signal_mux_187;
    wire [4:0] signal_const_295;
    wire [4:0] signal_select_508;
    wire signal_eq_262;
    wire [15:0] signal_mux_188;
    wire [15:0] cfg_rdata;
    wire signal_eq_263;
    wire signal_and_469;
    wire [7:0] signal_select_509;
    reg [7:0] open_drain;
    wire [7:0] signal_select_510;
    wire signal_eq_264;
    wire signal_and_470;
    wire [7:0] signal_mux_189;
    wire [7:0] signal_not_37;
    wire [7:0] signal_select_511;
    wire signal_eq_265;
    wire signal_and_471;
    wire [7:0] signal_mux_190;
    wire [7:0] signal_mux_191;
    wire [7:0] signal_and_472;
    wire [7:0] signal_mux_192;
    wire [7:0] signal_not_38;
    wire [7:0] signal_and_473;
    wire [7:0] signal_or_179;
    wire [7:0] signal_mux_193;
    wire [7:0] signal_and_474;
    wire [7:0] signal_mux_194;
    wire [7:0] signal_not_39;
    wire [7:0] signal_and_475;
    wire [7:0] signal_or_180;
    wire [7:0] signal_mux_195;
    wire [7:0] signal_and_476;
    wire [7:0] signal_mux_196;
    wire [7:0] signal_not_40;
    wire [7:0] signal_and_477;
    wire [7:0] signal_or_181;
    wire [7:0] signal_mux_197;
    wire [7:0] signal_and_478;
    wire [7:0] signal_mux_198;
    wire [7:0] signal_not_41;
    wire [7:0] signal_and_479;
    wire [7:0] signal_or_182;
    wire [7:0] signal_mux_199;
    wire [7:0] signal_and_480;
    wire [7:0] signal_mux_200;
    wire [7:0] signal_not_42;
    wire [7:0] signal_and_481;
    wire [7:0] signal_or_183;
    wire [7:0] signal_mux_201;
    wire [7:0] signal_and_482;
    wire [7:0] signal_mux_202;
    wire [7:0] signal_not_43;
    wire [7:0] signal_and_483;
    wire [7:0] signal_or_184;
    wire [7:0] signal_mux_203;
    wire [7:0] signal_and_484;
    wire [7:0] signal_mux_204;
    wire [7:0] signal_not_44;
    wire [7:0] signal_and_485;
    wire [7:0] signal_or_185;
    wire [7:0] signal_select_512;
    wire [7:0] signal_wire_11;
    wire [7:0] signal_mux_205;
    wire [7:0] signal_and_486;
    wire [7:0] signal_select_513;
    wire [7:0] signal_wire_12;
    wire [7:0] signal_mux_206;
    wire [7:0] signal_not_45;
    wire [7:0] signal_and_487;
    wire [7:0] signal_or_186;
    wire [7:0] signal_mux_207;
    wire [7:0] signal_mux_208;
    wire [7:0] signal_mux_209;
    wire [7:0] signal_mux_210;
    wire [7:0] signal_mux_211;
    wire [7:0] signal_mux_212;
    wire [7:0] signal_mux_213;
    wire [7:0] signal_mux_214;
    wire [7:0] signal_or_187;
    wire [7:0] signal_and_488;
    reg [7:0] signal_reg_2;
    wire [7:0] pin_oe_0;
    wire signal_eq_266;
    wire signal_and_489;
    wire [15:0] signal_mux_215;
    wire [15:0] signal_not_46;
    wire signal_eq_267;
    wire signal_and_490;
    wire [15:0] signal_mux_216;
    wire [15:0] signal_mux_217;
    wire [15:0] signal_and_491;
    wire [15:0] signal_mux_218;
    wire [15:0] signal_not_47;
    wire [15:0] signal_and_492;
    wire [15:0] signal_or_188;
    wire [15:0] signal_mux_219;
    wire [15:0] signal_and_493;
    wire [15:0] signal_mux_220;
    wire [15:0] signal_not_48;
    wire [15:0] signal_and_494;
    wire [15:0] signal_or_189;
    wire [15:0] signal_mux_221;
    wire [15:0] signal_and_495;
    wire [15:0] signal_mux_222;
    wire [15:0] signal_not_49;
    wire [15:0] signal_and_496;
    wire [15:0] signal_or_190;
    wire [15:0] signal_mux_223;
    wire [15:0] signal_and_497;
    wire [15:0] signal_mux_224;
    wire [15:0] signal_not_50;
    wire [15:0] signal_and_498;
    wire [15:0] signal_or_191;
    wire [15:0] signal_mux_225;
    wire [15:0] signal_and_499;
    wire [15:0] signal_mux_226;
    wire [15:0] signal_not_51;
    wire [15:0] signal_and_500;
    wire [15:0] signal_or_192;
    wire [15:0] signal_mux_227;
    wire [15:0] signal_and_501;
    wire [15:0] signal_mux_228;
    wire [15:0] signal_not_52;
    wire [15:0] signal_and_502;
    wire [15:0] signal_or_193;
    wire [15:0] signal_mux_229;
    wire [15:0] signal_and_503;
    wire [15:0] signal_mux_230;
    wire [15:0] signal_not_53;
    wire [15:0] signal_and_504;
    wire [15:0] signal_or_194;
    wire [15:0] signal_select_514;
    wire [15:0] signal_wire_13;
    wire [15:0] signal_mux_231;
    wire [15:0] signal_and_505;
    wire [15:0] signal_select_515;
    wire [15:0] signal_wire_14;
    wire [15:0] signal_mux_232;
    wire [15:0] signal_not_54;
    wire [15:0] signal_and_506;
    wire [15:0] signal_or_195;
    wire signal_eq_268;
    wire signal_and_507;
    wire signal_and_508;
    wire signal_select_516;
    wire signal_or_196;
    wire [15:0] signal_mux_233;
    wire signal_eq_269;
    wire signal_and_509;
    wire signal_and_510;
    wire signal_select_517;
    wire signal_or_197;
    wire [15:0] signal_mux_234;
    wire signal_eq_270;
    wire signal_and_511;
    wire signal_and_512;
    wire signal_select_518;
    wire signal_or_198;
    wire [15:0] signal_mux_235;
    wire signal_eq_271;
    wire signal_and_513;
    wire signal_and_514;
    wire signal_select_519;
    wire signal_or_199;
    wire [15:0] signal_mux_236;
    wire signal_eq_272;
    wire signal_and_515;
    wire signal_and_516;
    wire signal_select_520;
    wire signal_or_200;
    wire [15:0] signal_mux_237;
    wire signal_eq_273;
    wire signal_and_517;
    wire signal_and_518;
    wire signal_select_521;
    wire signal_or_201;
    wire [15:0] signal_mux_238;
    wire signal_select_522;
    wire signal_wire_15;
    wire signal_eq_274;
    wire signal_and_519;
    wire signal_and_520;
    wire signal_select_523;
    wire signal_or_202;
    wire [15:0] signal_mux_239;
    wire [15:0] signal_mux_240;
    wire [15:0] signal_or_203;
    wire [15:0] signal_and_521;
    reg [15:0] signal_reg_3;
    wire [15:0] pin_out_0;
    wire signal_select_524;
    wire signal_select_525;
    wire signal_select_526;
    wire signal_select_527;
    wire signal_select_528;
    wire signal_select_529;
    wire signal_select_530;
    wire signal_select_531;
    reg signal_mux_241;
    wire [2:0] signal_select_532;
    wire [2:0] signal_select_533;
    wire [2:0] signal_select_534;
    wire [2:0] signal_select_535;
    wire [2:0] signal_select_536;
    wire [2:0] signal_select_537;
    wire [2:0] signal_select_538;
    wire [2:0] signal_select_539;
    reg [2:0] signal_mux_242;
    wire signal_select_540;
    wire signal_select_541;
    wire signal_select_542;
    wire signal_select_543;
    wire signal_select_544;
    wire signal_select_545;
    wire signal_select_546;
    wire signal_select_547;
    reg signal_mux_243;
    wire [7:0] signal_select_548;
    wire [7:0] signal_select_549;
    wire [7:0] signal_select_550;
    wire [7:0] signal_select_551;
    wire [7:0] signal_select_552;
    wire [7:0] signal_select_553;
    wire [7:0] signal_select_554;
    wire [7:0] signal_select_555;
    reg [7:0] signal_mux_244;
    wire [7:0] signal_select_556;
    wire [7:0] signal_select_557;
    wire [7:0] signal_select_558;
    wire [7:0] signal_select_559;
    wire [7:0] signal_select_560;
    wire [7:0] signal_select_561;
    wire [7:0] signal_select_562;
    wire [7:0] signal_select_563;
    reg [7:0] signal_mux_245;
    wire [15:0] signal_select_564;
    wire [15:0] signal_select_565;
    wire [15:0] signal_select_566;
    wire [15:0] signal_select_567;
    wire [15:0] signal_select_568;
    wire [15:0] signal_select_569;
    wire [15:0] signal_select_570;
    wire [15:0] signal_select_571;
    reg [15:0] signal_mux_246;
    wire [15:0] signal_select_572;
    wire [15:0] signal_select_573;
    wire [15:0] signal_select_574;
    wire [15:0] signal_select_575;
    wire [15:0] signal_select_576;
    wire [15:0] signal_select_577;
    wire [15:0] signal_select_578;
    wire [15:0] signal_select_579;
    reg [15:0] signal_mux_247;
    wire [15:0] signal_select_580;
    wire [15:0] signal_select_581;
    wire [15:0] signal_select_582;
    wire [15:0] signal_select_583;
    wire [15:0] signal_select_584;
    wire [15:0] signal_select_585;
    wire [15:0] signal_select_586;
    wire [15:0] signal_select_587;
    reg [15:0] signal_mux_248;
    wire signal_select_588;
    wire signal_select_589;
    wire signal_select_590;
    wire signal_select_591;
    wire signal_select_592;
    wire signal_select_593;
    wire signal_select_594;
    wire signal_select_595;
    reg signal_mux_249;
    wire signal_select_596;
    wire signal_select_597;
    wire signal_select_598;
    wire signal_select_599;
    wire signal_select_600;
    wire signal_select_601;
    wire signal_select_602;
    wire signal_select_603;
    reg signal_mux_250;
    wire signal_select_604;
    wire signal_select_605;
    wire signal_select_606;
    wire signal_select_607;
    wire signal_select_608;
    wire signal_select_609;
    wire signal_select_610;
    wire signal_select_611;
    reg signal_mux_251;
    wire signal_select_612;
    wire signal_select_613;
    wire signal_select_614;
    wire signal_select_615;
    wire signal_select_616;
    wire signal_select_617;
    wire signal_select_618;
    wire signal_select_619;
    reg signal_mux_252;
    wire [15:0] signal_select_620;
    wire [15:0] signal_select_621;
    wire [15:0] signal_select_622;
    wire [15:0] signal_select_623;
    wire [15:0] signal_select_624;
    wire [15:0] signal_select_625;
    wire [15:0] signal_select_626;
    wire [15:0] signal_select_627;
    reg [15:0] signal_mux_253;
    wire signal_select_628;
    wire signal_select_629;
    wire signal_select_630;
    wire signal_select_631;
    wire signal_select_632;
    wire signal_select_633;
    wire signal_select_634;
    wire signal_select_635;
    reg signal_mux_254;
    wire signal_select_636;
    wire signal_select_637;
    wire signal_select_638;
    wire signal_select_639;
    wire signal_select_640;
    wire signal_select_641;
    wire signal_select_642;
    wire signal_select_643;
    reg signal_mux_255;
    wire signal_select_644;
    wire signal_select_645;
    wire signal_select_646;
    wire signal_select_647;
    wire signal_select_648;
    wire signal_select_649;
    wire signal_select_650;
    wire signal_select_651;
    reg signal_mux_256;
    wire [15:0] signal_select_652;
    wire [15:0] signal_select_653;
    wire [15:0] signal_select_654;
    wire [15:0] signal_select_655;
    wire [15:0] signal_select_656;
    wire [15:0] signal_select_657;
    wire [15:0] signal_select_658;
    wire [15:0] signal_select_659;
    reg [15:0] signal_mux_257;
    wire [15:0] signal_select_660;
    wire [15:0] signal_select_661;
    wire [15:0] signal_select_662;
    wire [15:0] signal_select_663;
    wire [15:0] signal_select_664;
    wire [15:0] signal_select_665;
    wire [15:0] signal_select_666;
    wire [15:0] signal_select_667;
    reg [15:0] signal_mux_258;
    wire [2:0] signal_select_668;
    wire [2:0] signal_select_669;
    wire [2:0] signal_select_670;
    wire [2:0] signal_select_671;
    wire [2:0] signal_select_672;
    wire [2:0] signal_select_673;
    wire [2:0] signal_select_674;
    wire [2:0] signal_select_675;
    reg [2:0] signal_mux_259;
    wire [15:0] signal_select_676;
    wire [15:0] signal_select_677;
    wire [15:0] signal_select_678;
    wire [15:0] signal_select_679;
    wire [15:0] signal_select_680;
    wire [15:0] signal_select_681;
    wire [15:0] signal_select_682;
    wire [15:0] signal_select_683;
    reg [15:0] signal_mux_260;
    wire [15:0] signal_select_684;
    wire [15:0] signal_select_685;
    wire [15:0] signal_select_686;
    wire [15:0] signal_select_687;
    wire [15:0] signal_select_688;
    wire [15:0] signal_select_689;
    wire [15:0] signal_select_690;
    wire [15:0] signal_select_691;
    reg [15:0] signal_mux_261;
    wire [15:0] signal_select_692;
    wire [15:0] signal_select_693;
    wire [15:0] signal_select_694;
    wire [15:0] signal_select_695;
    wire [15:0] signal_select_696;
    wire [15:0] signal_select_697;
    wire [15:0] signal_select_698;
    wire [15:0] signal_select_699;
    reg [15:0] signal_mux_262;
    wire [15:0] signal_select_700;
    wire [15:0] signal_select_701;
    wire [15:0] signal_select_702;
    wire [15:0] signal_select_703;
    wire [15:0] signal_select_704;
    wire [15:0] signal_select_705;
    wire [15:0] signal_select_706;
    wire [15:0] signal_select_707;
    reg [15:0] signal_mux_263;
    wire [9:0] signal_select_708;
    wire [9:0] signal_select_709;
    wire [9:0] signal_select_710;
    wire [9:0] signal_select_711;
    wire [9:0] signal_select_712;
    wire [9:0] signal_select_713;
    wire [9:0] signal_select_714;
    wire [9:0] signal_select_715;
    reg [9:0] signal_mux_264;
    wire signal_select_716;
    wire signal_select_717;
    wire signal_select_718;
    wire signal_select_719;
    wire signal_select_720;
    wire signal_select_721;
    wire signal_select_722;
    wire signal_select_723;
    reg signal_mux_265;
    wire signal_select_724;
    wire signal_select_725;
    wire signal_select_726;
    wire signal_select_727;
    wire signal_select_728;
    wire signal_select_729;
    wire signal_select_730;
    wire signal_select_731;
    reg signal_mux_266;
    wire [15:0] signal_select_732;
    wire [15:0] signal_select_733;
    wire [15:0] signal_mux_267;
    wire signal_eq_275;
    wire signal_and_522;
    wire signal_eq_276;
    wire signal_and_523;
    wire signal_and_524;
    wire [6:0] signal_select_734;
    reg [6:0] signal_reg_4;
    wire [2:0] signal_select_735;
    wire [9:0] signal_select_736;
    wire signal_eq_277;
    wire signal_and_525;
    wire [9:0] signal_mux_268;
    wire signal_select_737;
    wire signal_eq_278;
    wire signal_and_526;
    wire signal_mux_269;
    wire signal_eq_279;
    wire signal_and_527;
    wire signal_eq_280;
    wire signal_and_528;
    wire signal_or_204;
    wire signal_eq_281;
    wire signal_and_529;
    wire [7:0] signal_cat_144;
    wire [7:0] signal_cat_145;
    wire [409:0] signal_inst_18;
    wire signal_select_738;
    wire [15:0] signal_select_739;
    wire [15:0] signal_select_740;
    wire [15:0] signal_mux_270;
    wire signal_eq_282;
    wire signal_and_530;
    wire signal_eq_283;
    wire signal_and_531;
    wire signal_and_532;
    wire [6:0] signal_select_741;
    reg [6:0] signal_reg_5;
    wire [2:0] signal_select_742;
    wire [9:0] signal_select_743;
    wire signal_eq_284;
    wire signal_and_533;
    wire [9:0] signal_mux_271;
    wire signal_select_744;
    wire signal_eq_285;
    wire signal_and_534;
    wire signal_mux_272;
    wire signal_eq_286;
    wire signal_and_535;
    wire signal_eq_287;
    wire signal_and_536;
    wire signal_or_205;
    wire signal_eq_288;
    wire signal_and_537;
    wire [7:0] signal_cat_146;
    wire [7:0] signal_cat_147;
    wire [409:0] signal_inst_19;
    wire signal_select_745;
    wire [15:0] signal_select_746;
    wire [15:0] signal_select_747;
    wire [15:0] signal_mux_273;
    wire signal_eq_289;
    wire signal_and_538;
    wire signal_eq_290;
    wire signal_and_539;
    wire signal_and_540;
    wire [6:0] signal_select_748;
    reg [6:0] signal_reg_6;
    wire [2:0] signal_select_749;
    wire [9:0] signal_select_750;
    wire signal_eq_291;
    wire signal_and_541;
    wire [9:0] signal_mux_274;
    wire signal_select_751;
    wire signal_eq_292;
    wire signal_and_542;
    wire signal_mux_275;
    wire signal_eq_293;
    wire signal_and_543;
    wire signal_eq_294;
    wire signal_and_544;
    wire signal_or_206;
    wire signal_eq_295;
    wire signal_and_545;
    wire [7:0] signal_cat_148;
    wire [7:0] signal_cat_149;
    wire [409:0] signal_inst_20;
    wire signal_select_752;
    wire [15:0] signal_select_753;
    wire [15:0] signal_select_754;
    wire [15:0] signal_mux_276;
    wire signal_eq_296;
    wire signal_and_546;
    wire signal_eq_297;
    wire signal_and_547;
    wire signal_and_548;
    wire [6:0] signal_select_755;
    reg [6:0] signal_reg_7;
    wire [2:0] signal_select_756;
    wire [9:0] signal_select_757;
    wire signal_eq_298;
    wire signal_and_549;
    wire [9:0] signal_mux_277;
    wire signal_select_758;
    wire signal_eq_299;
    wire signal_and_550;
    wire signal_mux_278;
    wire signal_eq_300;
    wire signal_and_551;
    wire signal_eq_301;
    wire signal_and_552;
    wire signal_or_207;
    wire signal_eq_302;
    wire signal_and_553;
    wire [7:0] signal_cat_150;
    wire [7:0] signal_cat_151;
    wire [409:0] signal_inst_21;
    wire signal_select_759;
    wire [15:0] signal_select_760;
    wire [15:0] signal_select_761;
    wire [15:0] signal_mux_279;
    wire signal_eq_303;
    wire signal_and_554;
    wire signal_eq_304;
    wire signal_and_555;
    wire signal_and_556;
    wire [6:0] signal_select_762;
    reg [6:0] signal_reg_8;
    wire [2:0] signal_select_763;
    wire [9:0] signal_select_764;
    wire signal_eq_305;
    wire signal_and_557;
    wire [9:0] signal_mux_280;
    wire signal_select_765;
    wire signal_eq_306;
    wire signal_and_558;
    wire signal_mux_281;
    wire signal_eq_307;
    wire signal_and_559;
    wire signal_eq_308;
    wire signal_and_560;
    wire signal_or_208;
    wire signal_eq_309;
    wire signal_and_561;
    wire [7:0] signal_cat_152;
    wire [7:0] signal_cat_153;
    wire [409:0] signal_inst_22;
    wire signal_select_766;
    wire [15:0] signal_select_767;
    wire [31:0] signal_wire_16;
    wire [15:0] signal_select_768;
    wire [8:0] signal_select_769;
    wire [8:0] signal_wire_17;
    wire signal_select_770;
    reg signal_reg_9;
    wire signal_wire_18;
    wire [15:0] signal_mux_282;
    wire [1:0] signal_select_771;
    wire [1:0] signal_wire_19;
    reg [1:0] signal_reg_10;
    wire [1:0] signal_wire_20;
    reg [2:0] signal_reg_11;
    wire [2:0] signal_wire_21;
    wire signal_eq_310;
    wire signal_eq_311;
    wire signal_and_562;
    wire signal_not_55;
    wire signal_select_772;
    wire signal_wire_22;
    wire signal_not_56;
    wire [1:0] signal_const_360;
    wire [1:0] signal_select_773;
    wire signal_eq_312;
    wire host_program;
    wire signal_not_57;
    wire signal_select_774;
    wire signal_wire_23;
    wire memory_select;
    wire signal_and_563;
    wire signal_and_564;
    wire signal_and_565;
    reg signal_reg_12;
    wire signal_wire_24;
    wire signal_and_566;
    wire signal_eq_313;
    wire [8:0] signal_const_362;
    wire [8:0] signal_select_775;
    wire signal_eq_314;
    wire host_thread_base;
    wire signal_and_567;
    wire signal_and_568;
    wire [6:0] signal_select_776;
    reg [6:0] signal_reg_13;
    wire [2:0] signal_select_777;
    wire [9:0] signal_select_778;
    wire [9:0] signal_select_779;
    wire [9:0] signal_wire_25;
    wire signal_eq_315;
    wire signal_and_569;
    wire [9:0] signal_mux_283;
    wire signal_select_780;
    wire signal_select_781;
    wire signal_wire_26;
    wire signal_eq_316;
    wire signal_and_570;
    wire signal_mux_284;
    wire [2:0] signal_select_782;
    wire [2:0] signal_wire_27;
    wire [2:0] thread_changed;
    wire signal_eq_317;
    wire signal_select_783;
    wire signal_wire_28;
    wire thread_changes_thread;
    wire signal_and_571;
    wire [2:0] signal_select_784;
    wire signal_eq_318;
    wire signal_select_785;
    wire signal_not_58;
    wire [8:0] signal_const_368;
    wire [8:0] signal_select_786;
    wire signal_eq_319;
    wire host_thread_ctrl;
    wire signal_and_572;
    wire signal_and_573;
    wire signal_and_574;
    wire signal_or_209;
    wire signal_select_787;
    wire signal_wire_29;
    wire [2:0] signal_select_788;
    wire [2:0] signal_wire_30;
    wire signal_select_789;
    wire signal_wire_31;
    wire [7:0] signal_select_790;
    wire [7:0] signal_wire_32;
    wire [7:0] signal_select_791;
    wire [7:0] signal_wire_33;
    wire [15:0] signal_select_792;
    wire [15:0] signal_wire_34;
    wire [15:0] signal_select_793;
    wire [15:0] signal_wire_35;
    wire [15:0] signal_select_794;
    wire [15:0] signal_wire_36;
    wire signal_select_795;
    wire signal_wire_37;
    wire signal_select_796;
    wire signal_wire_38;
    wire signal_select_797;
    wire signal_wire_39;
    wire signal_select_798;
    wire signal_wire_40;
    wire [15:0] signal_select_799;
    wire [15:0] signal_wire_41;
    wire signal_select_800;
    wire signal_wire_42;
    wire signal_select_801;
    wire signal_wire_43;
    wire signal_select_802;
    wire signal_wire_44;
    wire [15:0] signal_select_803;
    wire [15:0] signal_wire_45;
    wire [15:0] signal_select_804;
    wire [15:0] signal_wire_46;
    wire [2:0] signal_select_805;
    wire [2:0] signal_wire_47;
    wire [15:0] signal_select_806;
    wire [15:0] signal_wire_48;
    wire [15:0] signal_select_807;
    wire [15:0] signal_wire_49;
    wire [15:0] signal_select_808;
    wire [15:0] signal_wire_50;
    wire [15:0] signal_select_809;
    wire [15:0] signal_wire_51;
    wire [9:0] signal_select_810;
    wire [9:0] signal_wire_52;
    wire signal_select_811;
    wire signal_wire_53;
    wire signal_select_812;
    wire signal_wire_54;
    wire signal_select_813;
    wire signal_wire_55;
    wire signal_eq_320;
    wire signal_and_575;
    wire signal_select_814;
    wire signal_select_815;
    wire signal_select_816;
    wire signal_select_817;
    wire signal_select_818;
    wire signal_select_819;
    wire signal_select_820;
    wire signal_select_821;
    wire [7:0] signal_cat_154;
    wire signal_select_822;
    wire [7:0] signal_const_370;
    wire signal_eq_321;
    wire signal_and_576;
    wire [1:0] signal_select_823;
    wire signal_eq_322;
    wire signal_and_577;
    wire signal_and_578;
    wire signal_select_824;
    wire [87:0] signal_inst_23;
    wire signal_select_825;
    wire [7:0] signal_const_372;
    wire signal_eq_323;
    wire signal_and_579;
    wire [1:0] signal_select_826;
    wire signal_eq_324;
    wire signal_and_580;
    wire signal_and_581;
    wire signal_select_827;
    wire [87:0] signal_inst_24;
    wire signal_select_828;
    wire [7:0] signal_const_374;
    wire signal_eq_325;
    wire signal_and_582;
    wire [1:0] signal_select_829;
    wire signal_eq_326;
    wire signal_and_583;
    wire signal_and_584;
    wire signal_select_830;
    wire [87:0] signal_inst_25;
    wire signal_select_831;
    wire [7:0] signal_const_376;
    wire signal_eq_327;
    wire signal_and_585;
    wire [1:0] signal_select_832;
    wire signal_eq_328;
    wire signal_and_586;
    wire signal_and_587;
    wire signal_select_833;
    wire [87:0] signal_inst_26;
    wire signal_select_834;
    wire [15:0] signal_select_835;
    wire [15:0] signal_select_836;
    wire [15:0] signal_wire_56;
    wire [15:0] cfg_wdata;
    wire [7:0] signal_const_378;
    wire signal_eq_329;
    wire signal_and_588;
    wire [1:0] signal_select_837;
    wire [2:0] signal_select_838;
    wire signal_eq_330;
    wire signal_and_589;
    wire signal_and_590;
    wire signal_select_839;
    wire [87:0] signal_inst_27;
    wire signal_select_840;
    wire [7:0] signal_cat_155;
    wire [409:0] signal_inst_28;
    wire signal_select_841;
    reg [2:0] signal_reg_14;
    wire [2:0] ex_thread;
    reg signal_mux_285;
    wire [331:0] signal_inst_29;
    wire [7:0] signal_select_842;
    wire [7:0] signal_wire_57;
    wire [7:0] cfg_addr;
    wire signal_lt;
    wire signal_and_591;
    wire signal_and_592;
    wire signal_select_843;
    wire [87:0] signal_inst_30;
    wire signal_select_844;
    wire [7:0] signal_cat_156;
    wire [409:0] signal_inst_31;
    wire signal_select_845;
    wire signal_select_846;
    wire [3:0] signal_select_847;
    wire signal_eq_331;
    wire signal_and_593;
    wire signal_and_594;
    wire [2:0] signal_select_848;
    reg [2:0] signal_reg_15;
    wire [3:0] signal_select_849;
    wire signal_eq_332;
    wire signal_and_595;
    wire signal_and_596;
    wire [2:0] signal_select_850;
    reg [2:0] signal_reg_16;
    wire [3:0] signal_select_851;
    wire signal_eq_333;
    wire signal_and_597;
    wire signal_and_598;
    wire [2:0] signal_select_852;
    reg [2:0] signal_reg_17;
    wire [3:0] signal_select_853;
    wire signal_eq_334;
    wire signal_and_599;
    wire signal_and_600;
    wire [2:0] signal_select_854;
    reg [2:0] signal_reg_18;
    wire [3:0] signal_select_855;
    wire signal_eq_335;
    wire signal_and_601;
    wire signal_and_602;
    wire [2:0] signal_select_856;
    reg [2:0] signal_reg_19;
    wire [3:0] signal_select_857;
    wire signal_eq_336;
    wire signal_and_603;
    wire signal_and_604;
    wire [2:0] signal_select_858;
    reg [2:0] signal_reg_20;
    wire [3:0] signal_select_859;
    wire signal_eq_337;
    wire signal_and_605;
    wire signal_and_606;
    wire [2:0] signal_select_860;
    reg [2:0] signal_reg_21;
    wire [3:0] signal_select_861;
    wire signal_eq_338;
    wire signal_and_607;
    wire signal_and_608;
    wire [2:0] signal_select_862;
    reg [2:0] signal_reg_22;
    wire [3:0] signal_select_863;
    wire signal_eq_339;
    wire signal_and_609;
    wire signal_and_610;
    wire [2:0] signal_select_864;
    reg [2:0] signal_reg_23;
    wire [3:0] signal_select_865;
    wire signal_eq_340;
    wire signal_and_611;
    wire signal_and_612;
    wire [2:0] signal_select_866;
    reg [2:0] signal_reg_24;
    wire [3:0] signal_select_867;
    wire signal_eq_341;
    wire signal_and_613;
    wire signal_and_614;
    wire [2:0] signal_select_868;
    reg [2:0] signal_reg_25;
    wire [3:0] signal_select_869;
    wire signal_eq_342;
    wire signal_and_615;
    wire signal_and_616;
    wire [2:0] signal_select_870;
    reg [2:0] signal_reg_26;
    wire [3:0] signal_select_871;
    wire signal_eq_343;
    wire signal_and_617;
    wire signal_and_618;
    wire [2:0] signal_select_872;
    reg [2:0] signal_reg_27;
    wire [3:0] signal_select_873;
    wire signal_eq_344;
    wire signal_and_619;
    wire signal_and_620;
    wire [2:0] signal_select_874;
    reg [2:0] signal_reg_28;
    wire [3:0] signal_select_875;
    wire signal_eq_345;
    wire signal_and_621;
    wire signal_and_622;
    wire [2:0] signal_select_876;
    reg [2:0] signal_reg_29;
    wire [3:0] signal_select_877;
    wire signal_eq_346;
    wire signal_wire_58;
    wire [7:0] signal_const_412;
    wire [7:0] signal_select_878;
    wire signal_eq_347;
    wire host_slot;
    wire signal_and_623;
    wire signal_and_624;
    wire [31:0] signal_wire_59;
    wire [2:0] signal_select_879;
    reg [2:0] signal_reg_30;
    wire [3:0] signal_add;
    wire [3:0] signal_wire_60;
    reg [3:0] slot;
    reg [2:0] fetch_thread;
    reg signal_mux_286;
    wire signal_and_625;
    wire signal_and_626;
    wire signal_and_627;
    wire signal_and_628;
    wire signal_and_629;
    wire fetch;
    reg signal_reg_31;
    wire ex_valid;
    wire signal_and_630;
    wire signal_and_631;
    wire signal_and_632;
    wire ex_run;
    wire signal_and_633;
    wire [11:0] signal_wire_61;
    wire [3:0] signal_select_880;
    wire signal_eq_348;
    wire signal_wire_62;
    wire host_cfg;
    wire cfg_write;
    wire signal_and_634;
    wire signal_and_635;
    wire signal_select_881;
    wire [87:0] signal_inst_32;
    wire signal_select_882;
    wire [7:0] signal_cat_157;
    wire [409:0] signal_inst_33;
    wire signal_select_883;
    wire signal_or_210;
    wire signal_and_636;
    wire signal_and_637;
    wire signal_and_638;
    wire signal_or_211;
    wire signal_or_212;
    wire signal_or_213;
    wire signal_or_214;
    wire signal_or_215;
    wire signal_or_216;
    wire signal_or_217;
    wire [7:0] signal_cat_158;
    wire [7:0] signal_wire_63;
    wire signal_select_884;
    wire [15:0] signal_not_59;
    wire [15:0] signal_and_639;
    reg [15:0] prev_in;
    wire [15:0] signal_not_60;
    wire [15:0] signal_and_640;
    wire [15:0] signal_wire_64;
    reg [15:0] sync0;
    reg [15:0] pin_in;
    wire signal_wire_65;
    wire signal_wire_66;
    wire [87:0] signal_inst_34;
    wire [4:0] signal_select_885;
    wire signal_select_886;
    wire signal_and_641;
    wire signal_or_218;
    wire signal_or_219;
    wire signal_or_220;
    wire signal_mux_287;
    wire [15:0] signal_cat_159;
    assign signal_and = signal_wire_24 & signal_wire_18;
    assign signal_const = 2'b00;
    assign signal_mux = signal_wire_24 ? signal_wire_20 : signal_const;
    assign signal_const_1 = 3'b000;
    assign signal_mux_1 = signal_wire_24 ? signal_wire_21 : signal_const_1;
    assign signal_select = signal_inst_18[150:135];
    assign signal_select_1 = signal_inst_18[134:134];
    assign signal_select_2 = signal_inst_18[132:132];
    assign signal_select_3 = signal_inst_18[131:131];
    assign signal_select_4 = signal_inst_18[95:80];
    assign signal_select_5 = signal_inst_19[150:135];
    assign signal_select_6 = signal_inst_19[134:134];
    assign signal_select_7 = signal_inst_19[132:132];
    assign signal_select_8 = signal_inst_19[131:131];
    assign signal_select_9 = signal_inst_19[95:80];
    assign signal_select_10 = signal_inst_20[150:135];
    assign signal_select_11 = signal_inst_20[134:134];
    assign signal_select_12 = signal_inst_20[132:132];
    assign signal_select_13 = signal_inst_20[131:131];
    assign signal_select_14 = signal_inst_20[95:80];
    assign signal_select_15 = signal_inst_21[150:135];
    assign signal_select_16 = signal_inst_21[134:134];
    assign signal_select_17 = signal_inst_21[132:132];
    assign signal_select_18 = signal_inst_21[131:131];
    assign signal_select_19 = signal_inst_21[95:80];
    assign signal_select_20 = signal_inst_22[150:135];
    assign signal_select_21 = signal_inst_22[134:134];
    assign signal_select_22 = signal_inst_22[132:132];
    assign signal_select_23 = signal_inst_22[131:131];
    assign signal_select_24 = signal_inst_22[95:80];
    assign signal_select_25 = signal_inst_28[150:135];
    assign signal_select_26 = signal_inst_28[134:134];
    assign signal_select_27 = signal_inst_28[132:132];
    assign signal_select_28 = signal_inst_28[131:131];
    assign signal_select_29 = signal_inst_28[95:80];
    assign signal_select_30 = signal_inst_31[150:135];
    assign signal_select_31 = signal_inst_31[134:134];
    assign signal_select_32 = signal_inst_31[132:132];
    assign signal_select_33 = signal_inst_31[131:131];
    assign signal_select_34 = signal_inst_31[95:80];
    assign signal_select_35 = signal_inst_33[150:135];
    assign signal_select_36 = signal_inst_33[134:134];
    assign signal_select_37 = signal_inst_33[132:132];
    assign signal_select_38 = signal_inst_33[131:131];
    assign signal_select_39 = signal_inst_33[95:80];
    assign signal_select_40 = signal_inst_32[65:50];
    assign signal_select_41 = signal_inst_30[65:50];
    assign signal_select_42 = signal_inst_27[65:50];
    assign signal_select_43 = signal_inst_26[65:50];
    assign signal_select_44 = signal_inst_25[65:50];
    assign signal_select_45 = signal_inst_24[65:50];
    assign signal_select_46 = signal_inst_23[65:50];
    assign signal_select_47 = signal_inst_34[65:50];
    assign signal_const_2 = 32'b00000000000000000000000000000000;
    assign signal_mux_2 = ex_valid ? signal_wire_16 : signal_const_2;
    assign signal_cat = { signal_wire_56,
                          signal_wire_56 };
    assign signal_mux_3 = host_program ? signal_wire_59 : signal_cat;
    assign signal_cat_1 = { signal_wire_58,
                            signal_wire_58 };
    assign signal_not = ~ signal_select_770;
    assign signal_cat_2 = { signal_select_770,
                            signal_not };
    assign signal_and_1 = memory_select & signal_wire_22;
    assign signal_mux_4 = signal_and_1 ? signal_cat_2 : signal_const;
    assign signal_mux_5 = host_program ? signal_cat_1 : signal_mux_4;
    assign signal_select_48 = signal_wire_61[9:0];
    assign signal_select_49 = signal_wire_17[8:1];
    assign signal_cat_3 = { signal_const,
                            signal_select_49 };
    always @* begin
        case (fetch_thread)
        0:
            signal_mux_6 <= signal_select_715;
        1:
            signal_mux_6 <= signal_select_714;
        2:
            signal_mux_6 <= signal_select_713;
        3:
            signal_mux_6 <= signal_select_712;
        4:
            signal_mux_6 <= signal_select_711;
        5:
            signal_mux_6 <= signal_select_710;
        6:
            signal_mux_6 <= signal_select_709;
        default:
            signal_mux_6 <= signal_select_708;
        endcase
    end
    assign signal_mux_7 = memory_select ? signal_cat_3 : signal_mux_6;
    assign signal_mux_8 = host_program ? signal_select_48 : signal_mux_7;
    always @* begin
        case (signal_select_784)
        0:
            signal_mux_9 <= signal_reg_1;
        1:
            signal_mux_9 <= signal_reg;
        2:
            signal_mux_9 <= signal_reg_13;
        3:
            signal_mux_9 <= signal_reg_8;
        4:
            signal_mux_9 <= signal_reg_7;
        5:
            signal_mux_9 <= signal_reg_6;
        6:
            signal_mux_9 <= signal_reg_5;
        default:
            signal_mux_9 <= signal_reg_4;
        endcase
    end
    assign signal_const_6 = 25'b0000000000000000000000000;
    assign signal_cat_4 = { signal_const_6,
                            signal_mux_9 };
    assign signal_cat_5 = { signal_cat_8,
                            host_thread_base };
    assign signal_cat_6 = { signal_cat_9,
                            signal_cat_5 };
    assign signal_cat_7 = { signal_cat_10,
                            signal_cat_6 };
    assign signal_cat_8 = { host_thread_base,
                            host_thread_base };
    assign signal_cat_9 = { signal_cat_8,
                            signal_cat_8 };
    assign signal_cat_10 = { signal_cat_9,
                             signal_cat_9 };
    assign signal_cat_11 = { signal_cat_10,
                             signal_cat_10 };
    assign signal_cat_12 = { signal_cat_11,
                             signal_cat_7 };
    assign signal_cat_13 = { signal_cat_12,
                             host_thread_base };
    assign signal_and_2 = signal_cat_13 & signal_cat_4;
    assign signal_select_50 = signal_wire_61[3:0];
    always @* begin
        case (signal_select_50)
        0:
            signal_mux_10 <= signal_reg_30;
        1:
            signal_mux_10 <= signal_reg_29;
        2:
            signal_mux_10 <= signal_reg_28;
        3:
            signal_mux_10 <= signal_reg_27;
        4:
            signal_mux_10 <= signal_reg_26;
        5:
            signal_mux_10 <= signal_reg_25;
        6:
            signal_mux_10 <= signal_reg_24;
        7:
            signal_mux_10 <= signal_reg_23;
        8:
            signal_mux_10 <= signal_reg_22;
        9:
            signal_mux_10 <= signal_reg_21;
        10:
            signal_mux_10 <= signal_reg_20;
        11:
            signal_mux_10 <= signal_reg_19;
        12:
            signal_mux_10 <= signal_reg_18;
        13:
            signal_mux_10 <= signal_reg_17;
        14:
            signal_mux_10 <= signal_reg_16;
        default:
            signal_mux_10 <= signal_reg_15;
        endcase
    end
    assign signal_const_7 = 29'b00000000000000000000000000000;
    assign signal_cat_14 = { signal_const_7,
                             signal_mux_10 };
    assign signal_cat_15 = { signal_cat_18,
                             host_slot };
    assign signal_cat_16 = { signal_cat_19,
                             signal_cat_15 };
    assign signal_cat_17 = { signal_cat_20,
                             signal_cat_16 };
    assign signal_cat_18 = { host_slot,
                             host_slot };
    assign signal_cat_19 = { signal_cat_18,
                             signal_cat_18 };
    assign signal_cat_20 = { signal_cat_19,
                             signal_cat_19 };
    assign signal_cat_21 = { signal_cat_20,
                             signal_cat_20 };
    assign signal_cat_22 = { signal_cat_21,
                             signal_cat_17 };
    assign signal_cat_23 = { signal_cat_22,
                             host_slot };
    assign signal_and_3 = signal_cat_23 & signal_cat_14;
    assign signal_select_51 = signal_inst_15[20:18];
    assign signal_cat_24 = { gnd,
                             signal_select_51 };
    assign signal_select_52 = signal_inst_14[20:18];
    assign signal_cat_25 = { gnd,
                             signal_select_52 };
    assign signal_select_53 = signal_inst_13[20:18];
    assign signal_cat_26 = { gnd,
                             signal_select_53 };
    assign signal_select_54 = signal_inst_12[20:18];
    assign signal_cat_27 = { gnd,
                             signal_select_54 };
    assign signal_select_55 = signal_inst_11[20:18];
    assign signal_cat_28 = { gnd,
                             signal_select_55 };
    assign signal_select_56 = signal_inst_10[20:18];
    assign signal_cat_29 = { gnd,
                             signal_select_56 };
    assign signal_select_57 = signal_inst_9[20:18];
    assign signal_cat_30 = { gnd,
                             signal_select_57 };
    assign signal_select_58 = signal_inst_8[20:18];
    assign signal_cat_31 = { gnd,
                             signal_select_58 };
    assign signal_cat_32 = { signal_cat_31,
                             signal_cat_30,
                             signal_cat_29,
                             signal_cat_28,
                             signal_cat_27,
                             signal_cat_26,
                             signal_cat_25,
                             signal_cat_24 };
    assign signal_cat_33 = { signal_cat_36,
                             signal_and_4 };
    assign signal_cat_34 = { signal_cat_37,
                             signal_cat_33 };
    assign signal_cat_35 = { signal_cat_38,
                             signal_cat_34 };
    assign signal_const_8 = 12'b000100011011;
    assign signal_eq = signal_wire_61 == signal_const_8;
    assign signal_and_4 = signal_wire_62 & signal_eq;
    assign signal_cat_36 = { signal_and_4,
                             signal_and_4 };
    assign signal_cat_37 = { signal_cat_36,
                             signal_cat_36 };
    assign signal_cat_38 = { signal_cat_37,
                             signal_cat_37 };
    assign signal_cat_39 = { signal_cat_38,
                             signal_cat_38 };
    assign signal_cat_40 = { signal_cat_39,
                             signal_cat_35 };
    assign signal_cat_41 = { signal_cat_40,
                             signal_and_4 };
    assign signal_and_5 = signal_cat_41 & signal_cat_32;
    assign signal_or = signal_and_5 | signal_and_3;
    assign signal_select_59 = signal_inst_7[20:18];
    assign signal_cat_42 = { gnd,
                             signal_select_59 };
    assign signal_select_60 = signal_inst_6[20:18];
    assign signal_cat_43 = { gnd,
                             signal_select_60 };
    assign signal_select_61 = signal_inst_5[20:18];
    assign signal_cat_44 = { gnd,
                             signal_select_61 };
    assign signal_select_62 = signal_inst_4[20:18];
    assign signal_cat_45 = { gnd,
                             signal_select_62 };
    assign signal_select_63 = signal_inst_3[20:18];
    assign signal_cat_46 = { gnd,
                             signal_select_63 };
    assign signal_select_64 = signal_inst_2[20:18];
    assign signal_cat_47 = { gnd,
                             signal_select_64 };
    assign signal_select_65 = signal_inst_1[20:18];
    assign signal_cat_48 = { gnd,
                             signal_select_65 };
    assign signal_select_66 = signal_inst[20:18];
    assign gnd = 1'b0;
    assign signal_cat_49 = { gnd,
                             signal_select_66 };
    assign signal_cat_50 = { signal_cat_49,
                             signal_cat_48,
                             signal_cat_47,
                             signal_cat_46,
                             signal_cat_45,
                             signal_cat_44,
                             signal_cat_43,
                             signal_cat_42 };
    assign signal_cat_51 = { signal_cat_54,
                             signal_and_6 };
    assign signal_cat_52 = { signal_cat_55,
                             signal_cat_51 };
    assign signal_cat_53 = { signal_cat_56,
                             signal_cat_52 };
    assign signal_const_9 = 12'b000100011010;
    assign signal_eq_1 = signal_wire_61 == signal_const_9;
    assign signal_and_6 = signal_wire_62 & signal_eq_1;
    assign signal_cat_54 = { signal_and_6,
                             signal_and_6 };
    assign signal_cat_55 = { signal_cat_54,
                             signal_cat_54 };
    assign signal_cat_56 = { signal_cat_55,
                             signal_cat_55 };
    assign signal_cat_57 = { signal_cat_56,
                             signal_cat_56 };
    assign signal_cat_58 = { signal_cat_57,
                             signal_cat_53 };
    assign signal_cat_59 = { signal_cat_58,
                             signal_and_6 };
    assign signal_and_7 = signal_cat_59 & signal_cat_50;
    assign signal_const_10 = 8'b00000000;
    assign signal_eq_2 = signal_select_784 == signal_const_1;
    assign signal_and_8 = host_fifo & signal_wire_58;
    assign signal_and_9 = signal_and_8 & signal_eq_2;
    assign signal_and_10 = signal_and_9 & signal_select_67;
    assign signal_const_12 = 3'b001;
    assign signal_eq_3 = signal_select_784 == signal_const_12;
    assign signal_and_11 = host_fifo & signal_wire_58;
    assign signal_and_12 = signal_and_11 & signal_eq_3;
    assign signal_and_13 = signal_and_12 & signal_select_68;
    assign signal_const_13 = 3'b010;
    assign signal_eq_4 = signal_select_784 == signal_const_13;
    assign signal_and_14 = host_fifo & signal_wire_58;
    assign signal_and_15 = signal_and_14 & signal_eq_4;
    assign signal_and_16 = signal_and_15 & signal_select_69;
    assign signal_const_14 = 3'b011;
    assign signal_eq_5 = signal_select_784 == signal_const_14;
    assign signal_and_17 = host_fifo & signal_wire_58;
    assign signal_and_18 = signal_and_17 & signal_eq_5;
    assign signal_and_19 = signal_and_18 & signal_select_70;
    assign signal_const_15 = 3'b100;
    assign signal_eq_6 = signal_select_784 == signal_const_15;
    assign signal_and_20 = host_fifo & signal_wire_58;
    assign signal_and_21 = signal_and_20 & signal_eq_6;
    assign signal_and_22 = signal_and_21 & signal_select_71;
    assign signal_const_16 = 3'b101;
    assign signal_eq_7 = signal_select_784 == signal_const_16;
    assign signal_and_23 = host_fifo & signal_wire_58;
    assign signal_and_24 = signal_and_23 & signal_eq_7;
    assign signal_and_25 = signal_and_24 & signal_select_72;
    assign signal_const_17 = 3'b110;
    assign signal_eq_8 = signal_select_784 == signal_const_17;
    assign signal_and_26 = host_fifo & signal_wire_58;
    assign signal_and_27 = signal_and_26 & signal_eq_8;
    assign signal_and_28 = signal_and_27 & signal_select_73;
    assign signal_const_18 = 3'b111;
    assign signal_eq_9 = signal_select_784 == signal_const_18;
    assign signal_and_29 = host_fifo & signal_wire_58;
    assign signal_and_30 = signal_and_29 & signal_eq_9;
    assign signal_and_31 = signal_and_30 & signal_select_74;
    assign signal_cat_60 = { signal_and_31,
                             signal_and_28,
                             signal_and_25,
                             signal_and_22,
                             signal_and_19,
                             signal_and_16,
                             signal_and_13,
                             signal_and_10 };
    assign signal_not_1 = ~ signal_wire_58;
    assign signal_and_32 = host_fifo_lost & signal_not_1;
    assign signal_mux_11 = signal_and_32 ? signal_const_10 : lost;
    assign signal_or_1 = signal_mux_11 | signal_cat_60;
    assign signal_wire = signal_or_1;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            lost <= signal_const_10;
        else
            lost <= signal_wire;
    end
    assign signal_const_20 = 24'b000000000000000000000000;
    assign signal_cat_61 = { signal_const_20,
                             lost };
    assign signal_cat_62 = { signal_cat_65,
                             host_fifo_lost };
    assign signal_cat_63 = { signal_cat_66,
                             signal_cat_62 };
    assign signal_cat_64 = { signal_cat_67,
                             signal_cat_63 };
    assign signal_const_21 = 12'b000100011001;
    assign signal_eq_10 = signal_wire_61 == signal_const_21;
    assign host_fifo_lost = signal_wire_62 & signal_eq_10;
    assign signal_cat_65 = { host_fifo_lost,
                             host_fifo_lost };
    assign signal_cat_66 = { signal_cat_65,
                             signal_cat_65 };
    assign signal_cat_67 = { signal_cat_66,
                             signal_cat_66 };
    assign signal_cat_68 = { signal_cat_67,
                             signal_cat_67 };
    assign signal_cat_69 = { signal_cat_68,
                             signal_cat_64 };
    assign signal_cat_70 = { signal_cat_69,
                             host_fifo_lost };
    assign signal_and_33 = signal_cat_70 & signal_cat_61;
    assign signal_or_2 = signal_and_33 | signal_and_7;
    assign signal_or_3 = signal_or_2 | signal_or;
    assign signal_not_2 = ~ signal_select_90;
    assign signal_not_3 = ~ signal_select_89;
    assign signal_not_4 = ~ signal_select_88;
    assign signal_not_5 = ~ signal_select_87;
    assign signal_not_6 = ~ signal_select_86;
    assign signal_not_7 = ~ signal_select_85;
    assign signal_not_8 = ~ signal_select_84;
    assign signal_not_9 = ~ signal_select_83;
    assign signal_select_67 = signal_inst_15[17:17];
    assign signal_not_10 = ~ signal_select_67;
    assign signal_select_68 = signal_inst_14[17:17];
    assign signal_not_11 = ~ signal_select_68;
    assign signal_select_69 = signal_inst_13[17:17];
    assign signal_not_12 = ~ signal_select_69;
    assign signal_select_70 = signal_inst_12[17:17];
    assign signal_not_13 = ~ signal_select_70;
    assign signal_select_71 = signal_inst_11[17:17];
    assign signal_not_14 = ~ signal_select_71;
    assign signal_select_72 = signal_inst_10[17:17];
    assign signal_not_15 = ~ signal_select_72;
    assign signal_select_73 = signal_inst_9[17:17];
    assign signal_not_16 = ~ signal_select_73;
    assign signal_select_74 = signal_inst_8[17:17];
    assign signal_not_17 = ~ signal_select_74;
    assign signal_cat_71 = { signal_not_17,
                             signal_not_16,
                             signal_not_15,
                             signal_not_14,
                             signal_not_13,
                             signal_not_12,
                             signal_not_11,
                             signal_not_10,
                             signal_not_9,
                             signal_not_8,
                             signal_not_7,
                             signal_not_6,
                             signal_not_5,
                             signal_not_4,
                             signal_not_3,
                             signal_not_2 };
    assign signal_const_22 = 16'b0000000000000000;
    assign signal_cat_72 = { signal_const_22,
                             signal_cat_71 };
    assign signal_cat_73 = { signal_cat_76,
                             host_fifo_status };
    assign signal_cat_74 = { signal_cat_77,
                             signal_cat_73 };
    assign signal_cat_75 = { signal_cat_78,
                             signal_cat_74 };
    assign signal_const_23 = 12'b000100011000;
    assign signal_eq_11 = signal_wire_61 == signal_const_23;
    assign host_fifo_status = signal_wire_62 & signal_eq_11;
    assign signal_cat_76 = { host_fifo_status,
                             host_fifo_status };
    assign signal_cat_77 = { signal_cat_76,
                             signal_cat_76 };
    assign signal_cat_78 = { signal_cat_77,
                             signal_cat_77 };
    assign signal_cat_79 = { signal_cat_78,
                             signal_cat_78 };
    assign signal_cat_80 = { signal_cat_79,
                             signal_cat_75 };
    assign signal_cat_81 = { signal_cat_80,
                             host_fifo_status };
    assign signal_and_34 = signal_cat_81 & signal_cat_72;
    assign signal_select_75 = signal_inst[15:0];
    assign signal_select_76 = signal_inst_1[15:0];
    assign signal_select_77 = signal_inst_2[15:0];
    assign signal_select_78 = signal_inst_3[15:0];
    assign signal_select_79 = signal_inst_4[15:0];
    assign signal_select_80 = signal_inst_5[15:0];
    assign signal_select_81 = signal_inst_6[15:0];
    assign signal_select_82 = signal_inst_7[15:0];
    always @* begin
        case (signal_select_784)
        0:
            signal_mux_12 <= signal_select_82;
        1:
            signal_mux_12 <= signal_select_81;
        2:
            signal_mux_12 <= signal_select_80;
        3:
            signal_mux_12 <= signal_select_79;
        4:
            signal_mux_12 <= signal_select_78;
        5:
            signal_mux_12 <= signal_select_77;
        6:
            signal_mux_12 <= signal_select_76;
        default:
            signal_mux_12 <= signal_select_75;
        endcase
    end
    assign vdd = 1'b1;
    assign signal_cat_82 = { vdd,
                             signal_mux_12 };
    assign signal_const_24 = 15'b000000000000000;
    assign signal_cat_83 = { signal_const_24,
                             signal_cat_82 };
    assign signal_cat_84 = { signal_cat_87,
                             signal_and_35 };
    assign signal_cat_85 = { signal_cat_88,
                             signal_cat_84 };
    assign signal_cat_86 = { signal_cat_89,
                             signal_cat_85 };
    assign signal_select_83 = signal_inst[16:16];
    assign signal_select_84 = signal_inst_1[16:16];
    assign signal_select_85 = signal_inst_2[16:16];
    assign signal_select_86 = signal_inst_3[16:16];
    assign signal_select_87 = signal_inst_4[16:16];
    assign signal_select_88 = signal_inst_5[16:16];
    assign signal_select_89 = signal_inst_6[16:16];
    assign signal_select_90 = signal_inst_7[16:16];
    always @* begin
        case (signal_select_784)
        0:
            signal_mux_13 <= signal_select_90;
        1:
            signal_mux_13 <= signal_select_89;
        2:
            signal_mux_13 <= signal_select_88;
        3:
            signal_mux_13 <= signal_select_87;
        4:
            signal_mux_13 <= signal_select_86;
        5:
            signal_mux_13 <= signal_select_85;
        6:
            signal_mux_13 <= signal_select_84;
        default:
            signal_mux_13 <= signal_select_83;
        endcase
    end
    assign signal_not_18 = ~ signal_mux_13;
    assign signal_and_35 = host_fifo & signal_not_18;
    assign signal_cat_87 = { signal_and_35,
                             signal_and_35 };
    assign signal_cat_88 = { signal_cat_87,
                             signal_cat_87 };
    assign signal_cat_89 = { signal_cat_88,
                             signal_cat_88 };
    assign signal_cat_90 = { signal_cat_89,
                             signal_cat_89 };
    assign signal_cat_91 = { signal_cat_90,
                             signal_cat_86 };
    assign signal_cat_92 = { signal_cat_91,
                             signal_and_35 };
    assign signal_and_36 = signal_cat_92 & signal_cat_83;
    assign signal_or_4 = signal_and_36 | signal_and_34;
    assign signal_select_91 = signal_inst_18[112:112];
    assign signal_cat_93 = { signal_select_738,
                             signal_select_724,
                             signal_select_716,
                             signal_select_596,
                             signal_select_636,
                             signal_select_91,
                             signal_select_708 };
    assign signal_select_92 = signal_inst_19[112:112];
    assign signal_cat_94 = { signal_select_745,
                             signal_select_725,
                             signal_select_717,
                             signal_select_597,
                             signal_select_637,
                             signal_select_92,
                             signal_select_709 };
    assign signal_select_93 = signal_inst_20[112:112];
    assign signal_cat_95 = { signal_select_752,
                             signal_select_726,
                             signal_select_718,
                             signal_select_598,
                             signal_select_638,
                             signal_select_93,
                             signal_select_710 };
    assign signal_select_94 = signal_inst_21[112:112];
    assign signal_cat_96 = { signal_select_759,
                             signal_select_727,
                             signal_select_719,
                             signal_select_599,
                             signal_select_639,
                             signal_select_94,
                             signal_select_711 };
    assign signal_select_95 = signal_inst_22[112:112];
    assign signal_cat_97 = { signal_select_766,
                             signal_select_728,
                             signal_select_720,
                             signal_select_600,
                             signal_select_640,
                             signal_select_95,
                             signal_select_712 };
    assign signal_select_96 = signal_inst_28[112:112];
    assign signal_cat_98 = { signal_select_841,
                             signal_select_729,
                             signal_select_721,
                             signal_select_601,
                             signal_select_641,
                             signal_select_96,
                             signal_select_713 };
    assign signal_select_97 = signal_inst_31[112:112];
    assign signal_cat_99 = { signal_select_845,
                             signal_select_730,
                             signal_select_722,
                             signal_select_602,
                             signal_select_642,
                             signal_select_97,
                             signal_select_714 };
    assign signal_select_98 = signal_inst_33[112:112];
    assign signal_cat_100 = { signal_select_846,
                              signal_select_731,
                              signal_select_723,
                              signal_select_603,
                              signal_select_643,
                              signal_select_98,
                              signal_select_715 };
    always @* begin
        case (signal_select_784)
        0:
            signal_mux_14 <= signal_cat_100;
        1:
            signal_mux_14 <= signal_cat_99;
        2:
            signal_mux_14 <= signal_cat_98;
        3:
            signal_mux_14 <= signal_cat_97;
        4:
            signal_mux_14 <= signal_cat_96;
        5:
            signal_mux_14 <= signal_cat_95;
        6:
            signal_mux_14 <= signal_cat_94;
        default:
            signal_mux_14 <= signal_cat_93;
        endcase
    end
    assign signal_cat_101 = { signal_const_22,
                              signal_mux_14 };
    assign signal_cat_102 = { signal_cat_105,
                              host_thread_ctrl };
    assign signal_cat_103 = { signal_cat_106,
                              signal_cat_102 };
    assign signal_cat_104 = { signal_cat_107,
                              signal_cat_103 };
    assign signal_cat_105 = { host_thread_ctrl,
                              host_thread_ctrl };
    assign signal_cat_106 = { signal_cat_105,
                              signal_cat_105 };
    assign signal_cat_107 = { signal_cat_106,
                              signal_cat_106 };
    assign signal_cat_108 = { signal_cat_107,
                              signal_cat_107 };
    assign signal_cat_109 = { signal_cat_108,
                              signal_cat_104 };
    assign signal_cat_110 = { signal_cat_109,
                              host_thread_ctrl };
    assign signal_and_37 = signal_cat_110 & signal_cat_101;
    assign signal_cat_111 = { signal_const_22,
                              cfg_rdata };
    assign signal_cat_112 = { signal_cat_115,
                              host_cfg };
    assign signal_cat_113 = { signal_cat_116,
                              signal_cat_112 };
    assign signal_cat_114 = { signal_cat_117,
                              signal_cat_113 };
    assign signal_cat_115 = { host_cfg,
                              host_cfg };
    assign signal_cat_116 = { signal_cat_115,
                              signal_cat_115 };
    assign signal_cat_117 = { signal_cat_116,
                              signal_cat_116 };
    assign signal_cat_118 = { signal_cat_117,
                              signal_cat_117 };
    assign signal_cat_119 = { signal_cat_118,
                              signal_cat_114 };
    assign signal_cat_120 = { signal_cat_119,
                              host_cfg };
    assign signal_and_38 = signal_cat_120 & signal_cat_111;
    assign signal_or_5 = signal_and_38 | signal_and_37;
    assign signal_or_6 = signal_or_5 | signal_or_4;
    assign signal_or_7 = signal_or_6 | signal_or_3;
    assign signal_or_8 = signal_or_7 | signal_and_2;
    assign signal_not_19 = ~ signal_wire_58;
    assign signal_and_39 = signal_wire_62 & signal_not_19;
    assign signal_mux_15 = signal_and_39 ? signal_or_8 : signal_const_2;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            rdata <= signal_const_2;
        else
            rdata <= signal_mux_15;
    end
    assign signal_const_28 = 1'b0;
    assign signal_not_20 = ~ signal_wire_58;
    assign signal_and_40 = host_program & signal_not_20;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            read_program <= signal_const_28;
        else
            read_program <= signal_and_40;
    end
    assign signal_mux_16 = read_program ? signal_wire_16 : rdata;
    assign signal_select_99 = pin_oe_0[0:0];
    assign signal_or_9 = signal_or_23 | signal_select_99;
    assign signal_select_100 = pin_oe_0[1:1];
    assign signal_or_10 = signal_or_30 | signal_select_100;
    assign signal_select_101 = pin_oe_0[2:2];
    assign signal_or_11 = signal_or_37 | signal_select_101;
    assign signal_select_102 = pin_oe_0[3:3];
    assign signal_or_12 = signal_or_44 | signal_select_102;
    assign signal_select_103 = pin_oe_0[4:4];
    assign signal_or_13 = signal_or_51 | signal_select_103;
    assign signal_select_104 = pin_oe_0[5:5];
    assign signal_or_14 = signal_or_58 | signal_select_104;
    assign signal_select_105 = pin_oe_0[6:6];
    assign signal_or_15 = signal_or_65 | signal_select_105;
    assign signal_select_106 = pin_oe_0[7:7];
    assign signal_or_16 = signal_or_72 | signal_select_106;
    assign signal_cat_121 = { signal_or_16,
                              signal_or_15,
                              signal_or_14,
                              signal_or_13,
                              signal_or_12,
                              signal_or_11,
                              signal_or_10,
                              signal_or_9 };
    assign signal_mux_17 = signal_and_48 ? signal_select_505 : signal_select_504;
    assign signal_mux_18 = signal_and_46 ? signal_select_502 : signal_select_500;
    assign signal_mux_19 = signal_or_21 ? signal_mux_17 : signal_mux_18;
    assign signal_mux_20 = signal_and_44 ? signal_select_498 : signal_select_496;
    assign signal_mux_21 = signal_and_42 ? signal_select_494 : signal_select_492;
    assign signal_mux_22 = signal_or_18 ? signal_mux_20 : signal_mux_21;
    assign signal_mux_23 = signal_or_22 ? signal_mux_19 : signal_mux_22;
    assign signal_select_107 = pin_out_0[0:0];
    assign signal_const_29 = 4'b0000;
    assign signal_select_108 = signal_select_491[3:0];
    assign signal_eq_12 = signal_select_108 == signal_const_29;
    assign signal_select_109 = signal_select_491[4:4];
    assign signal_and_41 = signal_select_109 & signal_eq_12;
    assign signal_select_110 = signal_select_493[3:0];
    assign signal_eq_13 = signal_select_110 == signal_const_29;
    assign signal_select_111 = signal_select_493[4:4];
    assign signal_and_42 = signal_select_111 & signal_eq_13;
    assign signal_or_17 = signal_and_42 | signal_and_41;
    assign signal_select_112 = signal_select_495[3:0];
    assign signal_eq_14 = signal_select_112 == signal_const_29;
    assign signal_select_113 = signal_select_495[4:4];
    assign signal_and_43 = signal_select_113 & signal_eq_14;
    assign signal_select_114 = signal_select_497[3:0];
    assign signal_eq_15 = signal_select_114 == signal_const_29;
    assign signal_select_115 = signal_select_497[4:4];
    assign signal_and_44 = signal_select_115 & signal_eq_15;
    assign signal_or_18 = signal_and_44 | signal_and_43;
    assign signal_or_19 = signal_or_18 | signal_or_17;
    assign signal_select_116 = signal_select_499[3:0];
    assign signal_eq_16 = signal_select_116 == signal_const_29;
    assign signal_select_117 = signal_select_499[4:4];
    assign signal_and_45 = signal_select_117 & signal_eq_16;
    assign signal_select_118 = signal_select_501[3:0];
    assign signal_eq_17 = signal_select_118 == signal_const_29;
    assign signal_select_119 = signal_select_501[4:4];
    assign signal_and_46 = signal_select_119 & signal_eq_17;
    assign signal_or_20 = signal_and_46 | signal_and_45;
    assign signal_select_120 = signal_select_503[3:0];
    assign signal_eq_18 = signal_select_120 == signal_const_29;
    assign signal_select_121 = signal_select_503[4:4];
    assign signal_and_47 = signal_select_121 & signal_eq_18;
    assign signal_select_122 = signal_select_885[3:0];
    assign signal_eq_19 = signal_select_122 == signal_const_29;
    assign signal_select_123 = signal_select_885[4:4];
    assign signal_and_48 = signal_select_123 & signal_eq_19;
    assign signal_or_21 = signal_and_48 | signal_and_47;
    assign signal_or_22 = signal_or_21 | signal_or_20;
    assign signal_or_23 = signal_or_22 | signal_or_19;
    assign signal_mux_24 = signal_or_23 ? signal_mux_23 : signal_select_107;
    assign signal_mux_25 = signal_and_56 ? signal_select_505 : signal_select_504;
    assign signal_mux_26 = signal_and_54 ? signal_select_502 : signal_select_500;
    assign signal_mux_27 = signal_or_28 ? signal_mux_25 : signal_mux_26;
    assign signal_mux_28 = signal_and_52 ? signal_select_498 : signal_select_496;
    assign signal_mux_29 = signal_and_50 ? signal_select_494 : signal_select_492;
    assign signal_mux_30 = signal_or_25 ? signal_mux_28 : signal_mux_29;
    assign signal_mux_31 = signal_or_29 ? signal_mux_27 : signal_mux_30;
    assign signal_select_124 = pin_out_0[1:1];
    assign signal_const_37 = 4'b0001;
    assign signal_select_125 = signal_select_491[3:0];
    assign signal_eq_20 = signal_select_125 == signal_const_37;
    assign signal_select_126 = signal_select_491[4:4];
    assign signal_and_49 = signal_select_126 & signal_eq_20;
    assign signal_select_127 = signal_select_493[3:0];
    assign signal_eq_21 = signal_select_127 == signal_const_37;
    assign signal_select_128 = signal_select_493[4:4];
    assign signal_and_50 = signal_select_128 & signal_eq_21;
    assign signal_or_24 = signal_and_50 | signal_and_49;
    assign signal_select_129 = signal_select_495[3:0];
    assign signal_eq_22 = signal_select_129 == signal_const_37;
    assign signal_select_130 = signal_select_495[4:4];
    assign signal_and_51 = signal_select_130 & signal_eq_22;
    assign signal_select_131 = signal_select_497[3:0];
    assign signal_eq_23 = signal_select_131 == signal_const_37;
    assign signal_select_132 = signal_select_497[4:4];
    assign signal_and_52 = signal_select_132 & signal_eq_23;
    assign signal_or_25 = signal_and_52 | signal_and_51;
    assign signal_or_26 = signal_or_25 | signal_or_24;
    assign signal_select_133 = signal_select_499[3:0];
    assign signal_eq_24 = signal_select_133 == signal_const_37;
    assign signal_select_134 = signal_select_499[4:4];
    assign signal_and_53 = signal_select_134 & signal_eq_24;
    assign signal_select_135 = signal_select_501[3:0];
    assign signal_eq_25 = signal_select_135 == signal_const_37;
    assign signal_select_136 = signal_select_501[4:4];
    assign signal_and_54 = signal_select_136 & signal_eq_25;
    assign signal_or_27 = signal_and_54 | signal_and_53;
    assign signal_select_137 = signal_select_503[3:0];
    assign signal_eq_26 = signal_select_137 == signal_const_37;
    assign signal_select_138 = signal_select_503[4:4];
    assign signal_and_55 = signal_select_138 & signal_eq_26;
    assign signal_select_139 = signal_select_885[3:0];
    assign signal_eq_27 = signal_select_139 == signal_const_37;
    assign signal_select_140 = signal_select_885[4:4];
    assign signal_and_56 = signal_select_140 & signal_eq_27;
    assign signal_or_28 = signal_and_56 | signal_and_55;
    assign signal_or_29 = signal_or_28 | signal_or_27;
    assign signal_or_30 = signal_or_29 | signal_or_26;
    assign signal_mux_32 = signal_or_30 ? signal_mux_31 : signal_select_124;
    assign signal_mux_33 = signal_and_64 ? signal_select_505 : signal_select_504;
    assign signal_mux_34 = signal_and_62 ? signal_select_502 : signal_select_500;
    assign signal_mux_35 = signal_or_35 ? signal_mux_33 : signal_mux_34;
    assign signal_mux_36 = signal_and_60 ? signal_select_498 : signal_select_496;
    assign signal_mux_37 = signal_and_58 ? signal_select_494 : signal_select_492;
    assign signal_mux_38 = signal_or_32 ? signal_mux_36 : signal_mux_37;
    assign signal_mux_39 = signal_or_36 ? signal_mux_35 : signal_mux_38;
    assign signal_select_141 = pin_out_0[2:2];
    assign signal_const_45 = 4'b0010;
    assign signal_select_142 = signal_select_491[3:0];
    assign signal_eq_28 = signal_select_142 == signal_const_45;
    assign signal_select_143 = signal_select_491[4:4];
    assign signal_and_57 = signal_select_143 & signal_eq_28;
    assign signal_select_144 = signal_select_493[3:0];
    assign signal_eq_29 = signal_select_144 == signal_const_45;
    assign signal_select_145 = signal_select_493[4:4];
    assign signal_and_58 = signal_select_145 & signal_eq_29;
    assign signal_or_31 = signal_and_58 | signal_and_57;
    assign signal_select_146 = signal_select_495[3:0];
    assign signal_eq_30 = signal_select_146 == signal_const_45;
    assign signal_select_147 = signal_select_495[4:4];
    assign signal_and_59 = signal_select_147 & signal_eq_30;
    assign signal_select_148 = signal_select_497[3:0];
    assign signal_eq_31 = signal_select_148 == signal_const_45;
    assign signal_select_149 = signal_select_497[4:4];
    assign signal_and_60 = signal_select_149 & signal_eq_31;
    assign signal_or_32 = signal_and_60 | signal_and_59;
    assign signal_or_33 = signal_or_32 | signal_or_31;
    assign signal_select_150 = signal_select_499[3:0];
    assign signal_eq_32 = signal_select_150 == signal_const_45;
    assign signal_select_151 = signal_select_499[4:4];
    assign signal_and_61 = signal_select_151 & signal_eq_32;
    assign signal_select_152 = signal_select_501[3:0];
    assign signal_eq_33 = signal_select_152 == signal_const_45;
    assign signal_select_153 = signal_select_501[4:4];
    assign signal_and_62 = signal_select_153 & signal_eq_33;
    assign signal_or_34 = signal_and_62 | signal_and_61;
    assign signal_select_154 = signal_select_503[3:0];
    assign signal_eq_34 = signal_select_154 == signal_const_45;
    assign signal_select_155 = signal_select_503[4:4];
    assign signal_and_63 = signal_select_155 & signal_eq_34;
    assign signal_select_156 = signal_select_885[3:0];
    assign signal_eq_35 = signal_select_156 == signal_const_45;
    assign signal_select_157 = signal_select_885[4:4];
    assign signal_and_64 = signal_select_157 & signal_eq_35;
    assign signal_or_35 = signal_and_64 | signal_and_63;
    assign signal_or_36 = signal_or_35 | signal_or_34;
    assign signal_or_37 = signal_or_36 | signal_or_33;
    assign signal_mux_40 = signal_or_37 ? signal_mux_39 : signal_select_141;
    assign signal_mux_41 = signal_and_72 ? signal_select_505 : signal_select_504;
    assign signal_mux_42 = signal_and_70 ? signal_select_502 : signal_select_500;
    assign signal_mux_43 = signal_or_42 ? signal_mux_41 : signal_mux_42;
    assign signal_mux_44 = signal_and_68 ? signal_select_498 : signal_select_496;
    assign signal_mux_45 = signal_and_66 ? signal_select_494 : signal_select_492;
    assign signal_mux_46 = signal_or_39 ? signal_mux_44 : signal_mux_45;
    assign signal_mux_47 = signal_or_43 ? signal_mux_43 : signal_mux_46;
    assign signal_select_158 = pin_out_0[3:3];
    assign signal_const_53 = 4'b0011;
    assign signal_select_159 = signal_select_491[3:0];
    assign signal_eq_36 = signal_select_159 == signal_const_53;
    assign signal_select_160 = signal_select_491[4:4];
    assign signal_and_65 = signal_select_160 & signal_eq_36;
    assign signal_select_161 = signal_select_493[3:0];
    assign signal_eq_37 = signal_select_161 == signal_const_53;
    assign signal_select_162 = signal_select_493[4:4];
    assign signal_and_66 = signal_select_162 & signal_eq_37;
    assign signal_or_38 = signal_and_66 | signal_and_65;
    assign signal_select_163 = signal_select_495[3:0];
    assign signal_eq_38 = signal_select_163 == signal_const_53;
    assign signal_select_164 = signal_select_495[4:4];
    assign signal_and_67 = signal_select_164 & signal_eq_38;
    assign signal_select_165 = signal_select_497[3:0];
    assign signal_eq_39 = signal_select_165 == signal_const_53;
    assign signal_select_166 = signal_select_497[4:4];
    assign signal_and_68 = signal_select_166 & signal_eq_39;
    assign signal_or_39 = signal_and_68 | signal_and_67;
    assign signal_or_40 = signal_or_39 | signal_or_38;
    assign signal_select_167 = signal_select_499[3:0];
    assign signal_eq_40 = signal_select_167 == signal_const_53;
    assign signal_select_168 = signal_select_499[4:4];
    assign signal_and_69 = signal_select_168 & signal_eq_40;
    assign signal_select_169 = signal_select_501[3:0];
    assign signal_eq_41 = signal_select_169 == signal_const_53;
    assign signal_select_170 = signal_select_501[4:4];
    assign signal_and_70 = signal_select_170 & signal_eq_41;
    assign signal_or_41 = signal_and_70 | signal_and_69;
    assign signal_select_171 = signal_select_503[3:0];
    assign signal_eq_42 = signal_select_171 == signal_const_53;
    assign signal_select_172 = signal_select_503[4:4];
    assign signal_and_71 = signal_select_172 & signal_eq_42;
    assign signal_select_173 = signal_select_885[3:0];
    assign signal_eq_43 = signal_select_173 == signal_const_53;
    assign signal_select_174 = signal_select_885[4:4];
    assign signal_and_72 = signal_select_174 & signal_eq_43;
    assign signal_or_42 = signal_and_72 | signal_and_71;
    assign signal_or_43 = signal_or_42 | signal_or_41;
    assign signal_or_44 = signal_or_43 | signal_or_40;
    assign signal_mux_48 = signal_or_44 ? signal_mux_47 : signal_select_158;
    assign signal_mux_49 = signal_and_80 ? signal_select_505 : signal_select_504;
    assign signal_mux_50 = signal_and_78 ? signal_select_502 : signal_select_500;
    assign signal_mux_51 = signal_or_49 ? signal_mux_49 : signal_mux_50;
    assign signal_mux_52 = signal_and_76 ? signal_select_498 : signal_select_496;
    assign signal_mux_53 = signal_and_74 ? signal_select_494 : signal_select_492;
    assign signal_mux_54 = signal_or_46 ? signal_mux_52 : signal_mux_53;
    assign signal_mux_55 = signal_or_50 ? signal_mux_51 : signal_mux_54;
    assign signal_select_175 = pin_out_0[4:4];
    assign signal_const_61 = 4'b0100;
    assign signal_select_176 = signal_select_491[3:0];
    assign signal_eq_44 = signal_select_176 == signal_const_61;
    assign signal_select_177 = signal_select_491[4:4];
    assign signal_and_73 = signal_select_177 & signal_eq_44;
    assign signal_select_178 = signal_select_493[3:0];
    assign signal_eq_45 = signal_select_178 == signal_const_61;
    assign signal_select_179 = signal_select_493[4:4];
    assign signal_and_74 = signal_select_179 & signal_eq_45;
    assign signal_or_45 = signal_and_74 | signal_and_73;
    assign signal_select_180 = signal_select_495[3:0];
    assign signal_eq_46 = signal_select_180 == signal_const_61;
    assign signal_select_181 = signal_select_495[4:4];
    assign signal_and_75 = signal_select_181 & signal_eq_46;
    assign signal_select_182 = signal_select_497[3:0];
    assign signal_eq_47 = signal_select_182 == signal_const_61;
    assign signal_select_183 = signal_select_497[4:4];
    assign signal_and_76 = signal_select_183 & signal_eq_47;
    assign signal_or_46 = signal_and_76 | signal_and_75;
    assign signal_or_47 = signal_or_46 | signal_or_45;
    assign signal_select_184 = signal_select_499[3:0];
    assign signal_eq_48 = signal_select_184 == signal_const_61;
    assign signal_select_185 = signal_select_499[4:4];
    assign signal_and_77 = signal_select_185 & signal_eq_48;
    assign signal_select_186 = signal_select_501[3:0];
    assign signal_eq_49 = signal_select_186 == signal_const_61;
    assign signal_select_187 = signal_select_501[4:4];
    assign signal_and_78 = signal_select_187 & signal_eq_49;
    assign signal_or_48 = signal_and_78 | signal_and_77;
    assign signal_select_188 = signal_select_503[3:0];
    assign signal_eq_50 = signal_select_188 == signal_const_61;
    assign signal_select_189 = signal_select_503[4:4];
    assign signal_and_79 = signal_select_189 & signal_eq_50;
    assign signal_select_190 = signal_select_885[3:0];
    assign signal_eq_51 = signal_select_190 == signal_const_61;
    assign signal_select_191 = signal_select_885[4:4];
    assign signal_and_80 = signal_select_191 & signal_eq_51;
    assign signal_or_49 = signal_and_80 | signal_and_79;
    assign signal_or_50 = signal_or_49 | signal_or_48;
    assign signal_or_51 = signal_or_50 | signal_or_47;
    assign signal_mux_56 = signal_or_51 ? signal_mux_55 : signal_select_175;
    assign signal_mux_57 = signal_and_88 ? signal_select_505 : signal_select_504;
    assign signal_mux_58 = signal_and_86 ? signal_select_502 : signal_select_500;
    assign signal_mux_59 = signal_or_56 ? signal_mux_57 : signal_mux_58;
    assign signal_mux_60 = signal_and_84 ? signal_select_498 : signal_select_496;
    assign signal_mux_61 = signal_and_82 ? signal_select_494 : signal_select_492;
    assign signal_mux_62 = signal_or_53 ? signal_mux_60 : signal_mux_61;
    assign signal_mux_63 = signal_or_57 ? signal_mux_59 : signal_mux_62;
    assign signal_select_192 = pin_out_0[5:5];
    assign signal_const_69 = 4'b0101;
    assign signal_select_193 = signal_select_491[3:0];
    assign signal_eq_52 = signal_select_193 == signal_const_69;
    assign signal_select_194 = signal_select_491[4:4];
    assign signal_and_81 = signal_select_194 & signal_eq_52;
    assign signal_select_195 = signal_select_493[3:0];
    assign signal_eq_53 = signal_select_195 == signal_const_69;
    assign signal_select_196 = signal_select_493[4:4];
    assign signal_and_82 = signal_select_196 & signal_eq_53;
    assign signal_or_52 = signal_and_82 | signal_and_81;
    assign signal_select_197 = signal_select_495[3:0];
    assign signal_eq_54 = signal_select_197 == signal_const_69;
    assign signal_select_198 = signal_select_495[4:4];
    assign signal_and_83 = signal_select_198 & signal_eq_54;
    assign signal_select_199 = signal_select_497[3:0];
    assign signal_eq_55 = signal_select_199 == signal_const_69;
    assign signal_select_200 = signal_select_497[4:4];
    assign signal_and_84 = signal_select_200 & signal_eq_55;
    assign signal_or_53 = signal_and_84 | signal_and_83;
    assign signal_or_54 = signal_or_53 | signal_or_52;
    assign signal_select_201 = signal_select_499[3:0];
    assign signal_eq_56 = signal_select_201 == signal_const_69;
    assign signal_select_202 = signal_select_499[4:4];
    assign signal_and_85 = signal_select_202 & signal_eq_56;
    assign signal_select_203 = signal_select_501[3:0];
    assign signal_eq_57 = signal_select_203 == signal_const_69;
    assign signal_select_204 = signal_select_501[4:4];
    assign signal_and_86 = signal_select_204 & signal_eq_57;
    assign signal_or_55 = signal_and_86 | signal_and_85;
    assign signal_select_205 = signal_select_503[3:0];
    assign signal_eq_58 = signal_select_205 == signal_const_69;
    assign signal_select_206 = signal_select_503[4:4];
    assign signal_and_87 = signal_select_206 & signal_eq_58;
    assign signal_select_207 = signal_select_885[3:0];
    assign signal_eq_59 = signal_select_207 == signal_const_69;
    assign signal_select_208 = signal_select_885[4:4];
    assign signal_and_88 = signal_select_208 & signal_eq_59;
    assign signal_or_56 = signal_and_88 | signal_and_87;
    assign signal_or_57 = signal_or_56 | signal_or_55;
    assign signal_or_58 = signal_or_57 | signal_or_54;
    assign signal_mux_64 = signal_or_58 ? signal_mux_63 : signal_select_192;
    assign signal_mux_65 = signal_and_96 ? signal_select_505 : signal_select_504;
    assign signal_mux_66 = signal_and_94 ? signal_select_502 : signal_select_500;
    assign signal_mux_67 = signal_or_63 ? signal_mux_65 : signal_mux_66;
    assign signal_mux_68 = signal_and_92 ? signal_select_498 : signal_select_496;
    assign signal_mux_69 = signal_and_90 ? signal_select_494 : signal_select_492;
    assign signal_mux_70 = signal_or_60 ? signal_mux_68 : signal_mux_69;
    assign signal_mux_71 = signal_or_64 ? signal_mux_67 : signal_mux_70;
    assign signal_select_209 = pin_out_0[6:6];
    assign signal_const_77 = 4'b0110;
    assign signal_select_210 = signal_select_491[3:0];
    assign signal_eq_60 = signal_select_210 == signal_const_77;
    assign signal_select_211 = signal_select_491[4:4];
    assign signal_and_89 = signal_select_211 & signal_eq_60;
    assign signal_select_212 = signal_select_493[3:0];
    assign signal_eq_61 = signal_select_212 == signal_const_77;
    assign signal_select_213 = signal_select_493[4:4];
    assign signal_and_90 = signal_select_213 & signal_eq_61;
    assign signal_or_59 = signal_and_90 | signal_and_89;
    assign signal_select_214 = signal_select_495[3:0];
    assign signal_eq_62 = signal_select_214 == signal_const_77;
    assign signal_select_215 = signal_select_495[4:4];
    assign signal_and_91 = signal_select_215 & signal_eq_62;
    assign signal_select_216 = signal_select_497[3:0];
    assign signal_eq_63 = signal_select_216 == signal_const_77;
    assign signal_select_217 = signal_select_497[4:4];
    assign signal_and_92 = signal_select_217 & signal_eq_63;
    assign signal_or_60 = signal_and_92 | signal_and_91;
    assign signal_or_61 = signal_or_60 | signal_or_59;
    assign signal_select_218 = signal_select_499[3:0];
    assign signal_eq_64 = signal_select_218 == signal_const_77;
    assign signal_select_219 = signal_select_499[4:4];
    assign signal_and_93 = signal_select_219 & signal_eq_64;
    assign signal_select_220 = signal_select_501[3:0];
    assign signal_eq_65 = signal_select_220 == signal_const_77;
    assign signal_select_221 = signal_select_501[4:4];
    assign signal_and_94 = signal_select_221 & signal_eq_65;
    assign signal_or_62 = signal_and_94 | signal_and_93;
    assign signal_select_222 = signal_select_503[3:0];
    assign signal_eq_66 = signal_select_222 == signal_const_77;
    assign signal_select_223 = signal_select_503[4:4];
    assign signal_and_95 = signal_select_223 & signal_eq_66;
    assign signal_select_224 = signal_select_885[3:0];
    assign signal_eq_67 = signal_select_224 == signal_const_77;
    assign signal_select_225 = signal_select_885[4:4];
    assign signal_and_96 = signal_select_225 & signal_eq_67;
    assign signal_or_63 = signal_and_96 | signal_and_95;
    assign signal_or_64 = signal_or_63 | signal_or_62;
    assign signal_or_65 = signal_or_64 | signal_or_61;
    assign signal_mux_72 = signal_or_65 ? signal_mux_71 : signal_select_209;
    assign signal_mux_73 = signal_and_104 ? signal_select_505 : signal_select_504;
    assign signal_mux_74 = signal_and_102 ? signal_select_502 : signal_select_500;
    assign signal_mux_75 = signal_or_70 ? signal_mux_73 : signal_mux_74;
    assign signal_mux_76 = signal_and_100 ? signal_select_498 : signal_select_496;
    assign signal_mux_77 = signal_and_98 ? signal_select_494 : signal_select_492;
    assign signal_mux_78 = signal_or_67 ? signal_mux_76 : signal_mux_77;
    assign signal_mux_79 = signal_or_71 ? signal_mux_75 : signal_mux_78;
    assign signal_select_226 = pin_out_0[7:7];
    assign signal_const_85 = 4'b0111;
    assign signal_select_227 = signal_select_491[3:0];
    assign signal_eq_68 = signal_select_227 == signal_const_85;
    assign signal_select_228 = signal_select_491[4:4];
    assign signal_and_97 = signal_select_228 & signal_eq_68;
    assign signal_select_229 = signal_select_493[3:0];
    assign signal_eq_69 = signal_select_229 == signal_const_85;
    assign signal_select_230 = signal_select_493[4:4];
    assign signal_and_98 = signal_select_230 & signal_eq_69;
    assign signal_or_66 = signal_and_98 | signal_and_97;
    assign signal_select_231 = signal_select_495[3:0];
    assign signal_eq_70 = signal_select_231 == signal_const_85;
    assign signal_select_232 = signal_select_495[4:4];
    assign signal_and_99 = signal_select_232 & signal_eq_70;
    assign signal_select_233 = signal_select_497[3:0];
    assign signal_eq_71 = signal_select_233 == signal_const_85;
    assign signal_select_234 = signal_select_497[4:4];
    assign signal_and_100 = signal_select_234 & signal_eq_71;
    assign signal_or_67 = signal_and_100 | signal_and_99;
    assign signal_or_68 = signal_or_67 | signal_or_66;
    assign signal_select_235 = signal_select_499[3:0];
    assign signal_eq_72 = signal_select_235 == signal_const_85;
    assign signal_select_236 = signal_select_499[4:4];
    assign signal_and_101 = signal_select_236 & signal_eq_72;
    assign signal_select_237 = signal_select_501[3:0];
    assign signal_eq_73 = signal_select_237 == signal_const_85;
    assign signal_select_238 = signal_select_501[4:4];
    assign signal_and_102 = signal_select_238 & signal_eq_73;
    assign signal_or_69 = signal_and_102 | signal_and_101;
    assign signal_select_239 = signal_select_503[3:0];
    assign signal_eq_74 = signal_select_239 == signal_const_85;
    assign signal_select_240 = signal_select_503[4:4];
    assign signal_and_103 = signal_select_240 & signal_eq_74;
    assign signal_select_241 = signal_select_885[3:0];
    assign signal_eq_75 = signal_select_241 == signal_const_85;
    assign signal_select_242 = signal_select_885[4:4];
    assign signal_and_104 = signal_select_242 & signal_eq_75;
    assign signal_or_70 = signal_and_104 | signal_and_103;
    assign signal_or_71 = signal_or_70 | signal_or_69;
    assign signal_or_72 = signal_or_71 | signal_or_68;
    assign signal_mux_80 = signal_or_72 ? signal_mux_79 : signal_select_226;
    assign signal_mux_81 = signal_and_112 ? signal_select_505 : signal_select_504;
    assign signal_mux_82 = signal_and_110 ? signal_select_502 : signal_select_500;
    assign signal_mux_83 = signal_or_77 ? signal_mux_81 : signal_mux_82;
    assign signal_mux_84 = signal_and_108 ? signal_select_498 : signal_select_496;
    assign signal_mux_85 = signal_and_106 ? signal_select_494 : signal_select_492;
    assign signal_mux_86 = signal_or_74 ? signal_mux_84 : signal_mux_85;
    assign signal_mux_87 = signal_or_78 ? signal_mux_83 : signal_mux_86;
    assign signal_select_243 = pin_out_0[8:8];
    assign signal_const_93 = 4'b1000;
    assign signal_select_244 = signal_select_491[3:0];
    assign signal_eq_76 = signal_select_244 == signal_const_93;
    assign signal_select_245 = signal_select_491[4:4];
    assign signal_and_105 = signal_select_245 & signal_eq_76;
    assign signal_select_246 = signal_select_493[3:0];
    assign signal_eq_77 = signal_select_246 == signal_const_93;
    assign signal_select_247 = signal_select_493[4:4];
    assign signal_and_106 = signal_select_247 & signal_eq_77;
    assign signal_or_73 = signal_and_106 | signal_and_105;
    assign signal_select_248 = signal_select_495[3:0];
    assign signal_eq_78 = signal_select_248 == signal_const_93;
    assign signal_select_249 = signal_select_495[4:4];
    assign signal_and_107 = signal_select_249 & signal_eq_78;
    assign signal_select_250 = signal_select_497[3:0];
    assign signal_eq_79 = signal_select_250 == signal_const_93;
    assign signal_select_251 = signal_select_497[4:4];
    assign signal_and_108 = signal_select_251 & signal_eq_79;
    assign signal_or_74 = signal_and_108 | signal_and_107;
    assign signal_or_75 = signal_or_74 | signal_or_73;
    assign signal_select_252 = signal_select_499[3:0];
    assign signal_eq_80 = signal_select_252 == signal_const_93;
    assign signal_select_253 = signal_select_499[4:4];
    assign signal_and_109 = signal_select_253 & signal_eq_80;
    assign signal_select_254 = signal_select_501[3:0];
    assign signal_eq_81 = signal_select_254 == signal_const_93;
    assign signal_select_255 = signal_select_501[4:4];
    assign signal_and_110 = signal_select_255 & signal_eq_81;
    assign signal_or_76 = signal_and_110 | signal_and_109;
    assign signal_select_256 = signal_select_503[3:0];
    assign signal_eq_82 = signal_select_256 == signal_const_93;
    assign signal_select_257 = signal_select_503[4:4];
    assign signal_and_111 = signal_select_257 & signal_eq_82;
    assign signal_select_258 = signal_select_885[3:0];
    assign signal_eq_83 = signal_select_258 == signal_const_93;
    assign signal_select_259 = signal_select_885[4:4];
    assign signal_and_112 = signal_select_259 & signal_eq_83;
    assign signal_or_77 = signal_and_112 | signal_and_111;
    assign signal_or_78 = signal_or_77 | signal_or_76;
    assign signal_or_79 = signal_or_78 | signal_or_75;
    assign signal_mux_88 = signal_or_79 ? signal_mux_87 : signal_select_243;
    assign signal_mux_89 = signal_and_120 ? signal_select_505 : signal_select_504;
    assign signal_mux_90 = signal_and_118 ? signal_select_502 : signal_select_500;
    assign signal_mux_91 = signal_or_84 ? signal_mux_89 : signal_mux_90;
    assign signal_mux_92 = signal_and_116 ? signal_select_498 : signal_select_496;
    assign signal_mux_93 = signal_and_114 ? signal_select_494 : signal_select_492;
    assign signal_mux_94 = signal_or_81 ? signal_mux_92 : signal_mux_93;
    assign signal_mux_95 = signal_or_85 ? signal_mux_91 : signal_mux_94;
    assign signal_select_260 = pin_out_0[9:9];
    assign signal_const_101 = 4'b1001;
    assign signal_select_261 = signal_select_491[3:0];
    assign signal_eq_84 = signal_select_261 == signal_const_101;
    assign signal_select_262 = signal_select_491[4:4];
    assign signal_and_113 = signal_select_262 & signal_eq_84;
    assign signal_select_263 = signal_select_493[3:0];
    assign signal_eq_85 = signal_select_263 == signal_const_101;
    assign signal_select_264 = signal_select_493[4:4];
    assign signal_and_114 = signal_select_264 & signal_eq_85;
    assign signal_or_80 = signal_and_114 | signal_and_113;
    assign signal_select_265 = signal_select_495[3:0];
    assign signal_eq_86 = signal_select_265 == signal_const_101;
    assign signal_select_266 = signal_select_495[4:4];
    assign signal_and_115 = signal_select_266 & signal_eq_86;
    assign signal_select_267 = signal_select_497[3:0];
    assign signal_eq_87 = signal_select_267 == signal_const_101;
    assign signal_select_268 = signal_select_497[4:4];
    assign signal_and_116 = signal_select_268 & signal_eq_87;
    assign signal_or_81 = signal_and_116 | signal_and_115;
    assign signal_or_82 = signal_or_81 | signal_or_80;
    assign signal_select_269 = signal_select_499[3:0];
    assign signal_eq_88 = signal_select_269 == signal_const_101;
    assign signal_select_270 = signal_select_499[4:4];
    assign signal_and_117 = signal_select_270 & signal_eq_88;
    assign signal_select_271 = signal_select_501[3:0];
    assign signal_eq_89 = signal_select_271 == signal_const_101;
    assign signal_select_272 = signal_select_501[4:4];
    assign signal_and_118 = signal_select_272 & signal_eq_89;
    assign signal_or_83 = signal_and_118 | signal_and_117;
    assign signal_select_273 = signal_select_503[3:0];
    assign signal_eq_90 = signal_select_273 == signal_const_101;
    assign signal_select_274 = signal_select_503[4:4];
    assign signal_and_119 = signal_select_274 & signal_eq_90;
    assign signal_select_275 = signal_select_885[3:0];
    assign signal_eq_91 = signal_select_275 == signal_const_101;
    assign signal_select_276 = signal_select_885[4:4];
    assign signal_and_120 = signal_select_276 & signal_eq_91;
    assign signal_or_84 = signal_and_120 | signal_and_119;
    assign signal_or_85 = signal_or_84 | signal_or_83;
    assign signal_or_86 = signal_or_85 | signal_or_82;
    assign signal_mux_96 = signal_or_86 ? signal_mux_95 : signal_select_260;
    assign signal_mux_97 = signal_and_128 ? signal_select_505 : signal_select_504;
    assign signal_mux_98 = signal_and_126 ? signal_select_502 : signal_select_500;
    assign signal_mux_99 = signal_or_91 ? signal_mux_97 : signal_mux_98;
    assign signal_mux_100 = signal_and_124 ? signal_select_498 : signal_select_496;
    assign signal_mux_101 = signal_and_122 ? signal_select_494 : signal_select_492;
    assign signal_mux_102 = signal_or_88 ? signal_mux_100 : signal_mux_101;
    assign signal_mux_103 = signal_or_92 ? signal_mux_99 : signal_mux_102;
    assign signal_select_277 = pin_out_0[10:10];
    assign signal_const_109 = 4'b1010;
    assign signal_select_278 = signal_select_491[3:0];
    assign signal_eq_92 = signal_select_278 == signal_const_109;
    assign signal_select_279 = signal_select_491[4:4];
    assign signal_and_121 = signal_select_279 & signal_eq_92;
    assign signal_select_280 = signal_select_493[3:0];
    assign signal_eq_93 = signal_select_280 == signal_const_109;
    assign signal_select_281 = signal_select_493[4:4];
    assign signal_and_122 = signal_select_281 & signal_eq_93;
    assign signal_or_87 = signal_and_122 | signal_and_121;
    assign signal_select_282 = signal_select_495[3:0];
    assign signal_eq_94 = signal_select_282 == signal_const_109;
    assign signal_select_283 = signal_select_495[4:4];
    assign signal_and_123 = signal_select_283 & signal_eq_94;
    assign signal_select_284 = signal_select_497[3:0];
    assign signal_eq_95 = signal_select_284 == signal_const_109;
    assign signal_select_285 = signal_select_497[4:4];
    assign signal_and_124 = signal_select_285 & signal_eq_95;
    assign signal_or_88 = signal_and_124 | signal_and_123;
    assign signal_or_89 = signal_or_88 | signal_or_87;
    assign signal_select_286 = signal_select_499[3:0];
    assign signal_eq_96 = signal_select_286 == signal_const_109;
    assign signal_select_287 = signal_select_499[4:4];
    assign signal_and_125 = signal_select_287 & signal_eq_96;
    assign signal_select_288 = signal_select_501[3:0];
    assign signal_eq_97 = signal_select_288 == signal_const_109;
    assign signal_select_289 = signal_select_501[4:4];
    assign signal_and_126 = signal_select_289 & signal_eq_97;
    assign signal_or_90 = signal_and_126 | signal_and_125;
    assign signal_select_290 = signal_select_503[3:0];
    assign signal_eq_98 = signal_select_290 == signal_const_109;
    assign signal_select_291 = signal_select_503[4:4];
    assign signal_and_127 = signal_select_291 & signal_eq_98;
    assign signal_select_292 = signal_select_885[3:0];
    assign signal_eq_99 = signal_select_292 == signal_const_109;
    assign signal_select_293 = signal_select_885[4:4];
    assign signal_and_128 = signal_select_293 & signal_eq_99;
    assign signal_or_91 = signal_and_128 | signal_and_127;
    assign signal_or_92 = signal_or_91 | signal_or_90;
    assign signal_or_93 = signal_or_92 | signal_or_89;
    assign signal_mux_104 = signal_or_93 ? signal_mux_103 : signal_select_277;
    assign signal_mux_105 = signal_and_136 ? signal_select_505 : signal_select_504;
    assign signal_mux_106 = signal_and_134 ? signal_select_502 : signal_select_500;
    assign signal_mux_107 = signal_or_98 ? signal_mux_105 : signal_mux_106;
    assign signal_mux_108 = signal_and_132 ? signal_select_498 : signal_select_496;
    assign signal_mux_109 = signal_and_130 ? signal_select_494 : signal_select_492;
    assign signal_mux_110 = signal_or_95 ? signal_mux_108 : signal_mux_109;
    assign signal_mux_111 = signal_or_99 ? signal_mux_107 : signal_mux_110;
    assign signal_select_294 = pin_out_0[11:11];
    assign signal_const_117 = 4'b1011;
    assign signal_select_295 = signal_select_491[3:0];
    assign signal_eq_100 = signal_select_295 == signal_const_117;
    assign signal_select_296 = signal_select_491[4:4];
    assign signal_and_129 = signal_select_296 & signal_eq_100;
    assign signal_select_297 = signal_select_493[3:0];
    assign signal_eq_101 = signal_select_297 == signal_const_117;
    assign signal_select_298 = signal_select_493[4:4];
    assign signal_and_130 = signal_select_298 & signal_eq_101;
    assign signal_or_94 = signal_and_130 | signal_and_129;
    assign signal_select_299 = signal_select_495[3:0];
    assign signal_eq_102 = signal_select_299 == signal_const_117;
    assign signal_select_300 = signal_select_495[4:4];
    assign signal_and_131 = signal_select_300 & signal_eq_102;
    assign signal_select_301 = signal_select_497[3:0];
    assign signal_eq_103 = signal_select_301 == signal_const_117;
    assign signal_select_302 = signal_select_497[4:4];
    assign signal_and_132 = signal_select_302 & signal_eq_103;
    assign signal_or_95 = signal_and_132 | signal_and_131;
    assign signal_or_96 = signal_or_95 | signal_or_94;
    assign signal_select_303 = signal_select_499[3:0];
    assign signal_eq_104 = signal_select_303 == signal_const_117;
    assign signal_select_304 = signal_select_499[4:4];
    assign signal_and_133 = signal_select_304 & signal_eq_104;
    assign signal_select_305 = signal_select_501[3:0];
    assign signal_eq_105 = signal_select_305 == signal_const_117;
    assign signal_select_306 = signal_select_501[4:4];
    assign signal_and_134 = signal_select_306 & signal_eq_105;
    assign signal_or_97 = signal_and_134 | signal_and_133;
    assign signal_select_307 = signal_select_503[3:0];
    assign signal_eq_106 = signal_select_307 == signal_const_117;
    assign signal_select_308 = signal_select_503[4:4];
    assign signal_and_135 = signal_select_308 & signal_eq_106;
    assign signal_select_309 = signal_select_885[3:0];
    assign signal_eq_107 = signal_select_309 == signal_const_117;
    assign signal_select_310 = signal_select_885[4:4];
    assign signal_and_136 = signal_select_310 & signal_eq_107;
    assign signal_or_98 = signal_and_136 | signal_and_135;
    assign signal_or_99 = signal_or_98 | signal_or_97;
    assign signal_or_100 = signal_or_99 | signal_or_96;
    assign signal_mux_112 = signal_or_100 ? signal_mux_111 : signal_select_294;
    assign signal_mux_113 = signal_and_144 ? signal_select_505 : signal_select_504;
    assign signal_mux_114 = signal_and_142 ? signal_select_502 : signal_select_500;
    assign signal_mux_115 = signal_or_105 ? signal_mux_113 : signal_mux_114;
    assign signal_mux_116 = signal_and_140 ? signal_select_498 : signal_select_496;
    assign signal_mux_117 = signal_and_138 ? signal_select_494 : signal_select_492;
    assign signal_mux_118 = signal_or_102 ? signal_mux_116 : signal_mux_117;
    assign signal_mux_119 = signal_or_106 ? signal_mux_115 : signal_mux_118;
    assign signal_select_311 = pin_out_0[12:12];
    assign signal_const_125 = 4'b1100;
    assign signal_select_312 = signal_select_491[3:0];
    assign signal_eq_108 = signal_select_312 == signal_const_125;
    assign signal_select_313 = signal_select_491[4:4];
    assign signal_and_137 = signal_select_313 & signal_eq_108;
    assign signal_select_314 = signal_select_493[3:0];
    assign signal_eq_109 = signal_select_314 == signal_const_125;
    assign signal_select_315 = signal_select_493[4:4];
    assign signal_and_138 = signal_select_315 & signal_eq_109;
    assign signal_or_101 = signal_and_138 | signal_and_137;
    assign signal_select_316 = signal_select_495[3:0];
    assign signal_eq_110 = signal_select_316 == signal_const_125;
    assign signal_select_317 = signal_select_495[4:4];
    assign signal_and_139 = signal_select_317 & signal_eq_110;
    assign signal_select_318 = signal_select_497[3:0];
    assign signal_eq_111 = signal_select_318 == signal_const_125;
    assign signal_select_319 = signal_select_497[4:4];
    assign signal_and_140 = signal_select_319 & signal_eq_111;
    assign signal_or_102 = signal_and_140 | signal_and_139;
    assign signal_or_103 = signal_or_102 | signal_or_101;
    assign signal_select_320 = signal_select_499[3:0];
    assign signal_eq_112 = signal_select_320 == signal_const_125;
    assign signal_select_321 = signal_select_499[4:4];
    assign signal_and_141 = signal_select_321 & signal_eq_112;
    assign signal_select_322 = signal_select_501[3:0];
    assign signal_eq_113 = signal_select_322 == signal_const_125;
    assign signal_select_323 = signal_select_501[4:4];
    assign signal_and_142 = signal_select_323 & signal_eq_113;
    assign signal_or_104 = signal_and_142 | signal_and_141;
    assign signal_select_324 = signal_select_503[3:0];
    assign signal_eq_114 = signal_select_324 == signal_const_125;
    assign signal_select_325 = signal_select_503[4:4];
    assign signal_and_143 = signal_select_325 & signal_eq_114;
    assign signal_select_326 = signal_select_885[3:0];
    assign signal_eq_115 = signal_select_326 == signal_const_125;
    assign signal_select_327 = signal_select_885[4:4];
    assign signal_and_144 = signal_select_327 & signal_eq_115;
    assign signal_or_105 = signal_and_144 | signal_and_143;
    assign signal_or_106 = signal_or_105 | signal_or_104;
    assign signal_or_107 = signal_or_106 | signal_or_103;
    assign signal_mux_120 = signal_or_107 ? signal_mux_119 : signal_select_311;
    assign signal_mux_121 = signal_and_152 ? signal_select_505 : signal_select_504;
    assign signal_mux_122 = signal_and_150 ? signal_select_502 : signal_select_500;
    assign signal_mux_123 = signal_or_112 ? signal_mux_121 : signal_mux_122;
    assign signal_mux_124 = signal_and_148 ? signal_select_498 : signal_select_496;
    assign signal_mux_125 = signal_and_146 ? signal_select_494 : signal_select_492;
    assign signal_mux_126 = signal_or_109 ? signal_mux_124 : signal_mux_125;
    assign signal_mux_127 = signal_or_113 ? signal_mux_123 : signal_mux_126;
    assign signal_select_328 = pin_out_0[13:13];
    assign signal_const_133 = 4'b1101;
    assign signal_select_329 = signal_select_491[3:0];
    assign signal_eq_116 = signal_select_329 == signal_const_133;
    assign signal_select_330 = signal_select_491[4:4];
    assign signal_and_145 = signal_select_330 & signal_eq_116;
    assign signal_select_331 = signal_select_493[3:0];
    assign signal_eq_117 = signal_select_331 == signal_const_133;
    assign signal_select_332 = signal_select_493[4:4];
    assign signal_and_146 = signal_select_332 & signal_eq_117;
    assign signal_or_108 = signal_and_146 | signal_and_145;
    assign signal_select_333 = signal_select_495[3:0];
    assign signal_eq_118 = signal_select_333 == signal_const_133;
    assign signal_select_334 = signal_select_495[4:4];
    assign signal_and_147 = signal_select_334 & signal_eq_118;
    assign signal_select_335 = signal_select_497[3:0];
    assign signal_eq_119 = signal_select_335 == signal_const_133;
    assign signal_select_336 = signal_select_497[4:4];
    assign signal_and_148 = signal_select_336 & signal_eq_119;
    assign signal_or_109 = signal_and_148 | signal_and_147;
    assign signal_or_110 = signal_or_109 | signal_or_108;
    assign signal_select_337 = signal_select_499[3:0];
    assign signal_eq_120 = signal_select_337 == signal_const_133;
    assign signal_select_338 = signal_select_499[4:4];
    assign signal_and_149 = signal_select_338 & signal_eq_120;
    assign signal_select_339 = signal_select_501[3:0];
    assign signal_eq_121 = signal_select_339 == signal_const_133;
    assign signal_select_340 = signal_select_501[4:4];
    assign signal_and_150 = signal_select_340 & signal_eq_121;
    assign signal_or_111 = signal_and_150 | signal_and_149;
    assign signal_select_341 = signal_select_503[3:0];
    assign signal_eq_122 = signal_select_341 == signal_const_133;
    assign signal_select_342 = signal_select_503[4:4];
    assign signal_and_151 = signal_select_342 & signal_eq_122;
    assign signal_select_343 = signal_select_885[3:0];
    assign signal_eq_123 = signal_select_343 == signal_const_133;
    assign signal_select_344 = signal_select_885[4:4];
    assign signal_and_152 = signal_select_344 & signal_eq_123;
    assign signal_or_112 = signal_and_152 | signal_and_151;
    assign signal_or_113 = signal_or_112 | signal_or_111;
    assign signal_or_114 = signal_or_113 | signal_or_110;
    assign signal_mux_128 = signal_or_114 ? signal_mux_127 : signal_select_328;
    assign signal_mux_129 = signal_and_160 ? signal_select_505 : signal_select_504;
    assign signal_mux_130 = signal_and_158 ? signal_select_502 : signal_select_500;
    assign signal_mux_131 = signal_or_119 ? signal_mux_129 : signal_mux_130;
    assign signal_mux_132 = signal_and_156 ? signal_select_498 : signal_select_496;
    assign signal_mux_133 = signal_and_154 ? signal_select_494 : signal_select_492;
    assign signal_mux_134 = signal_or_116 ? signal_mux_132 : signal_mux_133;
    assign signal_mux_135 = signal_or_120 ? signal_mux_131 : signal_mux_134;
    assign signal_select_345 = pin_out_0[14:14];
    assign signal_const_141 = 4'b1110;
    assign signal_select_346 = signal_select_491[3:0];
    assign signal_eq_124 = signal_select_346 == signal_const_141;
    assign signal_select_347 = signal_select_491[4:4];
    assign signal_and_153 = signal_select_347 & signal_eq_124;
    assign signal_select_348 = signal_select_493[3:0];
    assign signal_eq_125 = signal_select_348 == signal_const_141;
    assign signal_select_349 = signal_select_493[4:4];
    assign signal_and_154 = signal_select_349 & signal_eq_125;
    assign signal_or_115 = signal_and_154 | signal_and_153;
    assign signal_select_350 = signal_select_495[3:0];
    assign signal_eq_126 = signal_select_350 == signal_const_141;
    assign signal_select_351 = signal_select_495[4:4];
    assign signal_and_155 = signal_select_351 & signal_eq_126;
    assign signal_select_352 = signal_select_497[3:0];
    assign signal_eq_127 = signal_select_352 == signal_const_141;
    assign signal_select_353 = signal_select_497[4:4];
    assign signal_and_156 = signal_select_353 & signal_eq_127;
    assign signal_or_116 = signal_and_156 | signal_and_155;
    assign signal_or_117 = signal_or_116 | signal_or_115;
    assign signal_select_354 = signal_select_499[3:0];
    assign signal_eq_128 = signal_select_354 == signal_const_141;
    assign signal_select_355 = signal_select_499[4:4];
    assign signal_and_157 = signal_select_355 & signal_eq_128;
    assign signal_select_356 = signal_select_501[3:0];
    assign signal_eq_129 = signal_select_356 == signal_const_141;
    assign signal_select_357 = signal_select_501[4:4];
    assign signal_and_158 = signal_select_357 & signal_eq_129;
    assign signal_or_118 = signal_and_158 | signal_and_157;
    assign signal_select_358 = signal_select_503[3:0];
    assign signal_eq_130 = signal_select_358 == signal_const_141;
    assign signal_select_359 = signal_select_503[4:4];
    assign signal_and_159 = signal_select_359 & signal_eq_130;
    assign signal_select_360 = signal_select_885[3:0];
    assign signal_eq_131 = signal_select_360 == signal_const_141;
    assign signal_select_361 = signal_select_885[4:4];
    assign signal_and_160 = signal_select_361 & signal_eq_131;
    assign signal_or_119 = signal_and_160 | signal_and_159;
    assign signal_or_120 = signal_or_119 | signal_or_118;
    assign signal_or_121 = signal_or_120 | signal_or_117;
    assign signal_mux_136 = signal_or_121 ? signal_mux_135 : signal_select_345;
    assign signal_mux_137 = signal_and_641 ? signal_select_505 : signal_select_504;
    assign signal_mux_138 = signal_and_166 ? signal_select_502 : signal_select_500;
    assign signal_mux_139 = signal_or_218 ? signal_mux_137 : signal_mux_138;
    assign signal_mux_140 = signal_and_164 ? signal_select_498 : signal_select_496;
    assign signal_mux_141 = signal_and_162 ? signal_select_494 : signal_select_492;
    assign signal_mux_142 = signal_or_123 ? signal_mux_140 : signal_mux_141;
    assign signal_mux_143 = signal_or_219 ? signal_mux_139 : signal_mux_142;
    assign signal_select_362 = pin_out_0[15:15];
    assign signal_const_149 = 4'b1111;
    assign signal_select_363 = signal_select_491[3:0];
    assign signal_eq_132 = signal_select_363 == signal_const_149;
    assign signal_select_364 = signal_select_491[4:4];
    assign signal_and_161 = signal_select_364 & signal_eq_132;
    assign signal_select_365 = signal_select_493[3:0];
    assign signal_eq_133 = signal_select_365 == signal_const_149;
    assign signal_select_366 = signal_select_493[4:4];
    assign signal_and_162 = signal_select_366 & signal_eq_133;
    assign signal_or_122 = signal_and_162 | signal_and_161;
    assign signal_select_367 = signal_select_495[3:0];
    assign signal_eq_134 = signal_select_367 == signal_const_149;
    assign signal_select_368 = signal_select_495[4:4];
    assign signal_and_163 = signal_select_368 & signal_eq_134;
    assign signal_select_369 = signal_select_497[3:0];
    assign signal_eq_135 = signal_select_369 == signal_const_149;
    assign signal_select_370 = signal_select_497[4:4];
    assign signal_and_164 = signal_select_370 & signal_eq_135;
    assign signal_or_123 = signal_and_164 | signal_and_163;
    assign signal_or_124 = signal_or_123 | signal_or_122;
    assign signal_select_371 = signal_select_499[3:0];
    assign signal_eq_136 = signal_select_371 == signal_const_149;
    assign signal_select_372 = signal_select_499[4:4];
    assign signal_and_165 = signal_select_372 & signal_eq_136;
    assign signal_select_373 = signal_select_501[3:0];
    assign signal_eq_137 = signal_select_373 == signal_const_149;
    assign signal_select_374 = signal_select_501[4:4];
    assign signal_and_166 = signal_select_374 & signal_eq_137;
    assign signal_or_125 = signal_and_166 | signal_and_165;
    assign signal_select_375 = signal_select_503[3:0];
    assign signal_eq_138 = signal_select_375 == signal_const_149;
    assign signal_select_376 = signal_select_503[4:4];
    assign signal_and_167 = signal_select_376 & signal_eq_138;
    assign signal_select_377 = signal_select_885[3:0];
    assign signal_eq_139 = signal_select_377 == signal_const_149;
    assign signal_const_157 = 8'b00110000;
    assign signal_eq_140 = cfg_addr == signal_const_157;
    assign signal_and_168 = cfg_write & signal_eq_140;
    assign signal_select_378 = cfg_addr[1:0];
    assign signal_eq_141 = signal_select_838 == signal_const_1;
    assign signal_and_169 = cfg_write & signal_lt;
    assign signal_and_170 = signal_and_169 & signal_eq_141;
    assign signal_eq_142 = signal_mux_144 == signal_const_1;
    assign signal_and_171 = signal_or_196 & signal_mux_146;
    assign signal_and_172 = signal_and_171 & signal_mux_145;
    assign signal_and_173 = signal_and_172 & signal_eq_142;
    assign signal_eq_143 = signal_mux_147 == signal_const_1;
    assign signal_and_174 = signal_or_197 & signal_mux_149;
    assign signal_and_175 = signal_and_174 & signal_mux_148;
    assign signal_and_176 = signal_and_175 & signal_eq_143;
    assign signal_eq_144 = signal_mux_150 == signal_const_1;
    assign signal_and_177 = signal_or_198 & signal_mux_152;
    assign signal_and_178 = signal_and_177 & signal_mux_151;
    assign signal_and_179 = signal_and_178 & signal_eq_144;
    assign signal_eq_145 = signal_mux_153 == signal_const_1;
    assign signal_and_180 = signal_or_199 & signal_mux_155;
    assign signal_and_181 = signal_and_180 & signal_mux_154;
    assign signal_and_182 = signal_and_181 & signal_eq_145;
    assign signal_eq_146 = signal_mux_156 == signal_const_1;
    assign signal_and_183 = signal_or_200 & signal_mux_158;
    assign signal_and_184 = signal_and_183 & signal_mux_157;
    assign signal_and_185 = signal_and_184 & signal_eq_146;
    assign signal_eq_147 = signal_mux_159 == signal_const_1;
    assign signal_and_186 = signal_or_201 & signal_mux_161;
    assign signal_and_187 = signal_and_186 & signal_mux_160;
    assign signal_and_188 = signal_and_187 & signal_eq_147;
    assign signal_eq_148 = signal_mux_162 == signal_const_1;
    assign signal_and_189 = signal_or_202 & signal_mux_164;
    assign signal_and_190 = signal_and_189 & signal_mux_163;
    assign signal_and_191 = signal_and_190 & signal_eq_148;
    assign signal_eq_149 = signal_mux_165 == signal_const_1;
    assign signal_and_192 = signal_or_210 & signal_mux_167;
    assign signal_and_193 = signal_and_192 & signal_mux_166;
    assign signal_and_194 = signal_and_193 & signal_eq_149;
    assign signal_or_126 = signal_and_194 | signal_and_191;
    assign signal_or_127 = signal_or_126 | signal_and_188;
    assign signal_or_128 = signal_or_127 | signal_and_185;
    assign signal_or_129 = signal_or_128 | signal_and_182;
    assign signal_or_130 = signal_or_129 | signal_and_179;
    assign signal_or_131 = signal_or_130 | signal_and_176;
    assign signal_or_132 = signal_or_131 | signal_and_173;
    assign signal_eq_150 = signal_mux_144 == signal_const_12;
    assign signal_and_195 = signal_or_196 & signal_mux_146;
    assign signal_and_196 = signal_and_195 & signal_mux_145;
    assign signal_and_197 = signal_and_196 & signal_eq_150;
    assign signal_eq_151 = signal_mux_147 == signal_const_12;
    assign signal_and_198 = signal_or_197 & signal_mux_149;
    assign signal_and_199 = signal_and_198 & signal_mux_148;
    assign signal_and_200 = signal_and_199 & signal_eq_151;
    assign signal_eq_152 = signal_mux_150 == signal_const_12;
    assign signal_and_201 = signal_or_198 & signal_mux_152;
    assign signal_and_202 = signal_and_201 & signal_mux_151;
    assign signal_and_203 = signal_and_202 & signal_eq_152;
    assign signal_eq_153 = signal_mux_153 == signal_const_12;
    assign signal_and_204 = signal_or_199 & signal_mux_155;
    assign signal_and_205 = signal_and_204 & signal_mux_154;
    assign signal_and_206 = signal_and_205 & signal_eq_153;
    assign signal_eq_154 = signal_mux_156 == signal_const_12;
    assign signal_and_207 = signal_or_200 & signal_mux_158;
    assign signal_and_208 = signal_and_207 & signal_mux_157;
    assign signal_and_209 = signal_and_208 & signal_eq_154;
    assign signal_eq_155 = signal_mux_159 == signal_const_12;
    assign signal_and_210 = signal_or_201 & signal_mux_161;
    assign signal_and_211 = signal_and_210 & signal_mux_160;
    assign signal_and_212 = signal_and_211 & signal_eq_155;
    assign signal_eq_156 = signal_mux_162 == signal_const_12;
    assign signal_and_213 = signal_or_202 & signal_mux_164;
    assign signal_and_214 = signal_and_213 & signal_mux_163;
    assign signal_and_215 = signal_and_214 & signal_eq_156;
    assign signal_eq_157 = signal_mux_165 == signal_const_12;
    assign signal_and_216 = signal_or_210 & signal_mux_167;
    assign signal_and_217 = signal_and_216 & signal_mux_166;
    assign signal_and_218 = signal_and_217 & signal_eq_157;
    assign signal_or_133 = signal_and_218 | signal_and_215;
    assign signal_or_134 = signal_or_133 | signal_and_212;
    assign signal_or_135 = signal_or_134 | signal_and_209;
    assign signal_or_136 = signal_or_135 | signal_and_206;
    assign signal_or_137 = signal_or_136 | signal_and_203;
    assign signal_or_138 = signal_or_137 | signal_and_200;
    assign signal_or_139 = signal_or_138 | signal_and_197;
    assign signal_eq_158 = signal_mux_144 == signal_const_13;
    assign signal_and_219 = signal_or_196 & signal_mux_146;
    assign signal_and_220 = signal_and_219 & signal_mux_145;
    assign signal_and_221 = signal_and_220 & signal_eq_158;
    assign signal_eq_159 = signal_mux_147 == signal_const_13;
    assign signal_and_222 = signal_or_197 & signal_mux_149;
    assign signal_and_223 = signal_and_222 & signal_mux_148;
    assign signal_and_224 = signal_and_223 & signal_eq_159;
    assign signal_eq_160 = signal_mux_150 == signal_const_13;
    assign signal_and_225 = signal_or_198 & signal_mux_152;
    assign signal_and_226 = signal_and_225 & signal_mux_151;
    assign signal_and_227 = signal_and_226 & signal_eq_160;
    assign signal_eq_161 = signal_mux_153 == signal_const_13;
    assign signal_and_228 = signal_or_199 & signal_mux_155;
    assign signal_and_229 = signal_and_228 & signal_mux_154;
    assign signal_and_230 = signal_and_229 & signal_eq_161;
    assign signal_eq_162 = signal_mux_156 == signal_const_13;
    assign signal_and_231 = signal_or_200 & signal_mux_158;
    assign signal_and_232 = signal_and_231 & signal_mux_157;
    assign signal_and_233 = signal_and_232 & signal_eq_162;
    assign signal_eq_163 = signal_mux_159 == signal_const_13;
    assign signal_and_234 = signal_or_201 & signal_mux_161;
    assign signal_and_235 = signal_and_234 & signal_mux_160;
    assign signal_and_236 = signal_and_235 & signal_eq_163;
    assign signal_eq_164 = signal_mux_162 == signal_const_13;
    assign signal_and_237 = signal_or_202 & signal_mux_164;
    assign signal_and_238 = signal_and_237 & signal_mux_163;
    assign signal_and_239 = signal_and_238 & signal_eq_164;
    assign signal_eq_165 = signal_mux_165 == signal_const_13;
    assign signal_and_240 = signal_or_210 & signal_mux_167;
    assign signal_and_241 = signal_and_240 & signal_mux_166;
    assign signal_and_242 = signal_and_241 & signal_eq_165;
    assign signal_or_140 = signal_and_242 | signal_and_239;
    assign signal_or_141 = signal_or_140 | signal_and_236;
    assign signal_or_142 = signal_or_141 | signal_and_233;
    assign signal_or_143 = signal_or_142 | signal_and_230;
    assign signal_or_144 = signal_or_143 | signal_and_227;
    assign signal_or_145 = signal_or_144 | signal_and_224;
    assign signal_or_146 = signal_or_145 | signal_and_221;
    assign signal_eq_166 = signal_mux_144 == signal_const_14;
    assign signal_and_243 = signal_or_196 & signal_mux_146;
    assign signal_and_244 = signal_and_243 & signal_mux_145;
    assign signal_and_245 = signal_and_244 & signal_eq_166;
    assign signal_eq_167 = signal_mux_147 == signal_const_14;
    assign signal_and_246 = signal_or_197 & signal_mux_149;
    assign signal_and_247 = signal_and_246 & signal_mux_148;
    assign signal_and_248 = signal_and_247 & signal_eq_167;
    assign signal_eq_168 = signal_mux_150 == signal_const_14;
    assign signal_and_249 = signal_or_198 & signal_mux_152;
    assign signal_and_250 = signal_and_249 & signal_mux_151;
    assign signal_and_251 = signal_and_250 & signal_eq_168;
    assign signal_eq_169 = signal_mux_153 == signal_const_14;
    assign signal_and_252 = signal_or_199 & signal_mux_155;
    assign signal_and_253 = signal_and_252 & signal_mux_154;
    assign signal_and_254 = signal_and_253 & signal_eq_169;
    assign signal_eq_170 = signal_mux_156 == signal_const_14;
    assign signal_and_255 = signal_or_200 & signal_mux_158;
    assign signal_and_256 = signal_and_255 & signal_mux_157;
    assign signal_and_257 = signal_and_256 & signal_eq_170;
    assign signal_eq_171 = signal_mux_159 == signal_const_14;
    assign signal_and_258 = signal_or_201 & signal_mux_161;
    assign signal_and_259 = signal_and_258 & signal_mux_160;
    assign signal_and_260 = signal_and_259 & signal_eq_171;
    assign signal_eq_172 = signal_mux_162 == signal_const_14;
    assign signal_and_261 = signal_or_202 & signal_mux_164;
    assign signal_and_262 = signal_and_261 & signal_mux_163;
    assign signal_and_263 = signal_and_262 & signal_eq_172;
    assign signal_eq_173 = signal_mux_165 == signal_const_14;
    assign signal_and_264 = signal_or_210 & signal_mux_167;
    assign signal_and_265 = signal_and_264 & signal_mux_166;
    assign signal_and_266 = signal_and_265 & signal_eq_173;
    assign signal_or_147 = signal_and_266 | signal_and_263;
    assign signal_or_148 = signal_or_147 | signal_and_260;
    assign signal_or_149 = signal_or_148 | signal_and_257;
    assign signal_or_150 = signal_or_149 | signal_and_254;
    assign signal_or_151 = signal_or_150 | signal_and_251;
    assign signal_or_152 = signal_or_151 | signal_and_248;
    assign signal_or_153 = signal_or_152 | signal_and_245;
    assign signal_eq_174 = signal_mux_144 == signal_const_15;
    assign signal_and_267 = signal_or_196 & signal_mux_146;
    assign signal_and_268 = signal_and_267 & signal_mux_145;
    assign signal_and_269 = signal_and_268 & signal_eq_174;
    assign signal_eq_175 = signal_mux_147 == signal_const_15;
    assign signal_and_270 = signal_or_197 & signal_mux_149;
    assign signal_and_271 = signal_and_270 & signal_mux_148;
    assign signal_and_272 = signal_and_271 & signal_eq_175;
    assign signal_eq_176 = signal_mux_150 == signal_const_15;
    assign signal_and_273 = signal_or_198 & signal_mux_152;
    assign signal_and_274 = signal_and_273 & signal_mux_151;
    assign signal_and_275 = signal_and_274 & signal_eq_176;
    assign signal_eq_177 = signal_mux_153 == signal_const_15;
    assign signal_and_276 = signal_or_199 & signal_mux_155;
    assign signal_and_277 = signal_and_276 & signal_mux_154;
    assign signal_and_278 = signal_and_277 & signal_eq_177;
    assign signal_eq_178 = signal_mux_156 == signal_const_15;
    assign signal_and_279 = signal_or_200 & signal_mux_158;
    assign signal_and_280 = signal_and_279 & signal_mux_157;
    assign signal_and_281 = signal_and_280 & signal_eq_178;
    assign signal_eq_179 = signal_mux_159 == signal_const_15;
    assign signal_and_282 = signal_or_201 & signal_mux_161;
    assign signal_and_283 = signal_and_282 & signal_mux_160;
    assign signal_and_284 = signal_and_283 & signal_eq_179;
    assign signal_eq_180 = signal_mux_162 == signal_const_15;
    assign signal_and_285 = signal_or_202 & signal_mux_164;
    assign signal_and_286 = signal_and_285 & signal_mux_163;
    assign signal_and_287 = signal_and_286 & signal_eq_180;
    assign signal_eq_181 = signal_mux_165 == signal_const_15;
    assign signal_and_288 = signal_or_210 & signal_mux_167;
    assign signal_and_289 = signal_and_288 & signal_mux_166;
    assign signal_and_290 = signal_and_289 & signal_eq_181;
    assign signal_or_154 = signal_and_290 | signal_and_287;
    assign signal_or_155 = signal_or_154 | signal_and_284;
    assign signal_or_156 = signal_or_155 | signal_and_281;
    assign signal_or_157 = signal_or_156 | signal_and_278;
    assign signal_or_158 = signal_or_157 | signal_and_275;
    assign signal_or_159 = signal_or_158 | signal_and_272;
    assign signal_or_160 = signal_or_159 | signal_and_269;
    assign signal_eq_182 = signal_mux_144 == signal_const_16;
    assign signal_and_291 = signal_or_196 & signal_mux_146;
    assign signal_and_292 = signal_and_291 & signal_mux_145;
    assign signal_and_293 = signal_and_292 & signal_eq_182;
    assign signal_eq_183 = signal_mux_147 == signal_const_16;
    assign signal_and_294 = signal_or_197 & signal_mux_149;
    assign signal_and_295 = signal_and_294 & signal_mux_148;
    assign signal_and_296 = signal_and_295 & signal_eq_183;
    assign signal_eq_184 = signal_mux_150 == signal_const_16;
    assign signal_and_297 = signal_or_198 & signal_mux_152;
    assign signal_and_298 = signal_and_297 & signal_mux_151;
    assign signal_and_299 = signal_and_298 & signal_eq_184;
    assign signal_eq_185 = signal_mux_153 == signal_const_16;
    assign signal_and_300 = signal_or_199 & signal_mux_155;
    assign signal_and_301 = signal_and_300 & signal_mux_154;
    assign signal_and_302 = signal_and_301 & signal_eq_185;
    assign signal_eq_186 = signal_mux_156 == signal_const_16;
    assign signal_and_303 = signal_or_200 & signal_mux_158;
    assign signal_and_304 = signal_and_303 & signal_mux_157;
    assign signal_and_305 = signal_and_304 & signal_eq_186;
    assign signal_eq_187 = signal_mux_159 == signal_const_16;
    assign signal_and_306 = signal_or_201 & signal_mux_161;
    assign signal_and_307 = signal_and_306 & signal_mux_160;
    assign signal_and_308 = signal_and_307 & signal_eq_187;
    assign signal_eq_188 = signal_mux_162 == signal_const_16;
    assign signal_and_309 = signal_or_202 & signal_mux_164;
    assign signal_and_310 = signal_and_309 & signal_mux_163;
    assign signal_and_311 = signal_and_310 & signal_eq_188;
    assign signal_eq_189 = signal_mux_165 == signal_const_16;
    assign signal_and_312 = signal_or_210 & signal_mux_167;
    assign signal_and_313 = signal_and_312 & signal_mux_166;
    assign signal_and_314 = signal_and_313 & signal_eq_189;
    assign signal_or_161 = signal_and_314 | signal_and_311;
    assign signal_or_162 = signal_or_161 | signal_and_308;
    assign signal_or_163 = signal_or_162 | signal_and_305;
    assign signal_or_164 = signal_or_163 | signal_and_302;
    assign signal_or_165 = signal_or_164 | signal_and_299;
    assign signal_or_166 = signal_or_165 | signal_and_296;
    assign signal_or_167 = signal_or_166 | signal_and_293;
    assign signal_eq_190 = signal_mux_144 == signal_const_17;
    assign signal_and_315 = signal_or_196 & signal_mux_146;
    assign signal_and_316 = signal_and_315 & signal_mux_145;
    assign signal_and_317 = signal_and_316 & signal_eq_190;
    assign signal_eq_191 = signal_mux_147 == signal_const_17;
    assign signal_and_318 = signal_or_197 & signal_mux_149;
    assign signal_and_319 = signal_and_318 & signal_mux_148;
    assign signal_and_320 = signal_and_319 & signal_eq_191;
    assign signal_eq_192 = signal_mux_150 == signal_const_17;
    assign signal_and_321 = signal_or_198 & signal_mux_152;
    assign signal_and_322 = signal_and_321 & signal_mux_151;
    assign signal_and_323 = signal_and_322 & signal_eq_192;
    assign signal_eq_193 = signal_mux_153 == signal_const_17;
    assign signal_and_324 = signal_or_199 & signal_mux_155;
    assign signal_and_325 = signal_and_324 & signal_mux_154;
    assign signal_and_326 = signal_and_325 & signal_eq_193;
    assign signal_eq_194 = signal_mux_156 == signal_const_17;
    assign signal_and_327 = signal_or_200 & signal_mux_158;
    assign signal_and_328 = signal_and_327 & signal_mux_157;
    assign signal_and_329 = signal_and_328 & signal_eq_194;
    assign signal_eq_195 = signal_mux_159 == signal_const_17;
    assign signal_and_330 = signal_or_201 & signal_mux_161;
    assign signal_and_331 = signal_and_330 & signal_mux_160;
    assign signal_and_332 = signal_and_331 & signal_eq_195;
    assign signal_eq_196 = signal_mux_162 == signal_const_17;
    assign signal_and_333 = signal_or_202 & signal_mux_164;
    assign signal_and_334 = signal_and_333 & signal_mux_163;
    assign signal_and_335 = signal_and_334 & signal_eq_196;
    assign signal_eq_197 = signal_mux_165 == signal_const_17;
    assign signal_and_336 = signal_or_210 & signal_mux_167;
    assign signal_and_337 = signal_and_336 & signal_mux_166;
    assign signal_and_338 = signal_and_337 & signal_eq_197;
    assign signal_or_168 = signal_and_338 | signal_and_335;
    assign signal_or_169 = signal_or_168 | signal_and_332;
    assign signal_or_170 = signal_or_169 | signal_and_329;
    assign signal_or_171 = signal_or_170 | signal_and_326;
    assign signal_or_172 = signal_or_171 | signal_and_323;
    assign signal_or_173 = signal_or_172 | signal_and_320;
    assign signal_or_174 = signal_or_173 | signal_and_317;
    assign signal_mux_144 = signal_select_516 ? signal_select_532 : signal_wire_1;
    assign signal_eq_198 = signal_mux_144 == signal_const_18;
    assign signal_mux_145 = signal_select_516 ? signal_select_524 : signal_wire_2;
    assign signal_mux_146 = signal_select_516 ? signal_select_540 : signal_wire_3;
    assign signal_and_339 = signal_or_196 & signal_mux_146;
    assign signal_and_340 = signal_and_339 & signal_mux_145;
    assign signal_and_341 = signal_and_340 & signal_eq_198;
    assign signal_mux_147 = signal_select_517 ? signal_select_533 : signal_wire_1;
    assign signal_eq_199 = signal_mux_147 == signal_const_18;
    assign signal_mux_148 = signal_select_517 ? signal_select_525 : signal_wire_2;
    assign signal_mux_149 = signal_select_517 ? signal_select_541 : signal_wire_3;
    assign signal_and_342 = signal_or_197 & signal_mux_149;
    assign signal_and_343 = signal_and_342 & signal_mux_148;
    assign signal_and_344 = signal_and_343 & signal_eq_199;
    assign signal_mux_150 = signal_select_518 ? signal_select_534 : signal_wire_1;
    assign signal_eq_200 = signal_mux_150 == signal_const_18;
    assign signal_mux_151 = signal_select_518 ? signal_select_526 : signal_wire_2;
    assign signal_mux_152 = signal_select_518 ? signal_select_542 : signal_wire_3;
    assign signal_and_345 = signal_or_198 & signal_mux_152;
    assign signal_and_346 = signal_and_345 & signal_mux_151;
    assign signal_and_347 = signal_and_346 & signal_eq_200;
    assign signal_mux_153 = signal_select_519 ? signal_select_535 : signal_wire_1;
    assign signal_eq_201 = signal_mux_153 == signal_const_18;
    assign signal_mux_154 = signal_select_519 ? signal_select_527 : signal_wire_2;
    assign signal_mux_155 = signal_select_519 ? signal_select_543 : signal_wire_3;
    assign signal_and_348 = signal_or_199 & signal_mux_155;
    assign signal_and_349 = signal_and_348 & signal_mux_154;
    assign signal_and_350 = signal_and_349 & signal_eq_201;
    assign signal_mux_156 = signal_select_520 ? signal_select_536 : signal_wire_1;
    assign signal_eq_202 = signal_mux_156 == signal_const_18;
    assign signal_mux_157 = signal_select_520 ? signal_select_528 : signal_wire_2;
    assign signal_mux_158 = signal_select_520 ? signal_select_544 : signal_wire_3;
    assign signal_and_351 = signal_or_200 & signal_mux_158;
    assign signal_and_352 = signal_and_351 & signal_mux_157;
    assign signal_and_353 = signal_and_352 & signal_eq_202;
    assign signal_mux_159 = signal_select_521 ? signal_select_537 : signal_wire_1;
    assign signal_eq_203 = signal_mux_159 == signal_const_18;
    assign signal_mux_160 = signal_select_521 ? signal_select_529 : signal_wire_2;
    assign signal_mux_161 = signal_select_521 ? signal_select_545 : signal_wire_3;
    assign signal_and_354 = signal_or_201 & signal_mux_161;
    assign signal_and_355 = signal_and_354 & signal_mux_160;
    assign signal_and_356 = signal_and_355 & signal_eq_203;
    assign signal_mux_162 = signal_select_523 ? signal_select_538 : signal_wire_1;
    assign signal_eq_204 = signal_mux_162 == signal_const_18;
    assign signal_mux_163 = signal_select_523 ? signal_select_530 : signal_wire_2;
    assign signal_mux_164 = signal_select_523 ? signal_select_546 : signal_wire_3;
    assign signal_and_357 = signal_or_202 & signal_mux_164;
    assign signal_and_358 = signal_and_357 & signal_mux_163;
    assign signal_and_359 = signal_and_358 & signal_eq_204;
    assign signal_select_379 = signal_inst_29[256:254];
    assign signal_wire_1 = signal_select_379;
    assign signal_mux_165 = signal_select_883 ? signal_select_539 : signal_wire_1;
    assign signal_eq_205 = signal_mux_165 == signal_const_18;
    assign signal_select_380 = signal_inst_29[257:257];
    assign signal_wire_2 = signal_select_380;
    assign signal_mux_166 = signal_select_883 ? signal_select_531 : signal_wire_2;
    assign signal_select_381 = signal_inst_29[253:253];
    assign signal_wire_3 = signal_select_381;
    assign signal_mux_167 = signal_select_883 ? signal_select_547 : signal_wire_3;
    assign signal_eq_206 = ex_thread == signal_const_1;
    assign signal_and_360 = ex_run & signal_eq_206;
    assign signal_and_361 = signal_and_360 & signal_wire_15;
    assign signal_select_382 = signal_wire_16[31:16];
    assign signal_select_383 = signal_wire_16[15:0];
    assign signal_mux_168 = signal_wire_18 ? signal_select_382 : signal_select_383;
    assign signal_eq_207 = signal_wire_21 == signal_const_1;
    assign signal_and_362 = signal_wire_24 & signal_eq_207;
    assign signal_select_384 = signal_reg_1[6:4];
    assign signal_select_385 = signal_wire_59[9:0];
    assign signal_eq_208 = signal_select_784 == signal_const_1;
    assign signal_and_363 = signal_and_573 & signal_eq_208;
    assign signal_mux_169 = signal_and_363 ? signal_select_385 : signal_wire_25;
    assign signal_select_386 = signal_wire_59[15:15];
    assign signal_eq_209 = signal_select_784 == signal_const_1;
    assign signal_and_364 = signal_and_573 & signal_eq_209;
    assign signal_mux_170 = signal_and_364 ? signal_select_386 : signal_wire_26;
    assign signal_eq_210 = thread_changed == signal_const_1;
    assign signal_and_365 = thread_changes_thread & signal_eq_210;
    assign signal_eq_211 = signal_select_784 == signal_const_1;
    assign signal_and_366 = signal_and_573 & signal_eq_211;
    assign signal_or_175 = signal_and_366 | signal_and_365;
    assign signal_eq_212 = ex_thread == signal_const_1;
    assign signal_and_367 = ex_run & signal_eq_212;
    assign signal_cat_122 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_const_230 = 8'b00110111;
    assign signal_eq_213 = cfg_addr == signal_const_230;
    assign signal_and_368 = cfg_write & signal_eq_213;
    assign signal_select_387 = cfg_addr[1:0];
    assign signal_eq_214 = signal_select_838 == signal_const_18;
    assign signal_select_388 = signal_inst_29[266:266];
    assign signal_wire_4 = signal_select_388;
    assign signal_not_21 = ~ signal_mux_255;
    assign signal_not_22 = ~ signal_mux_266;
    assign signal_eq_215 = thread_changed == fetch_thread;
    assign signal_and_369 = thread_changes_thread & signal_eq_215;
    assign signal_not_23 = ~ signal_and_369;
    assign signal_eq_216 = signal_select_784 == fetch_thread;
    assign signal_and_370 = signal_and_573 & signal_eq_216;
    assign signal_not_24 = ~ signal_and_370;
    assign signal_not_25 = ~ memory_select;
    assign signal_not_26 = ~ host_program;
    assign signal_eq_217 = ex_thread == fetch_thread;
    assign signal_and_371 = ex_valid & signal_eq_217;
    assign signal_not_27 = ~ signal_and_371;
    always @* begin
        case (fetch_thread)
        0:
            signal_mux_171 <= signal_select_731;
        1:
            signal_mux_171 <= signal_select_730;
        2:
            signal_mux_171 <= signal_select_729;
        3:
            signal_mux_171 <= signal_select_728;
        4:
            signal_mux_171 <= signal_select_727;
        5:
            signal_mux_171 <= signal_select_726;
        6:
            signal_mux_171 <= signal_select_725;
        default:
            signal_mux_171 <= signal_select_724;
        endcase
    end
    assign signal_not_28 = ~ signal_mux_171;
    assign signal_select_389 = signal_wire_16[31:16];
    assign signal_select_390 = signal_wire_16[15:0];
    assign signal_mux_172 = signal_wire_18 ? signal_select_389 : signal_select_390;
    assign signal_eq_218 = signal_wire_21 == signal_const_12;
    assign signal_and_372 = signal_wire_24 & signal_eq_218;
    assign signal_select_391 = signal_reg[6:4];
    assign signal_select_392 = signal_wire_59[9:0];
    assign signal_eq_219 = signal_select_784 == signal_const_12;
    assign signal_and_373 = signal_and_573 & signal_eq_219;
    assign signal_mux_173 = signal_and_373 ? signal_select_392 : signal_wire_25;
    assign signal_select_393 = signal_wire_59[15:15];
    assign signal_eq_220 = signal_select_784 == signal_const_12;
    assign signal_and_374 = signal_and_573 & signal_eq_220;
    assign signal_mux_174 = signal_and_374 ? signal_select_393 : signal_wire_26;
    assign signal_eq_221 = thread_changed == signal_const_12;
    assign signal_and_375 = thread_changes_thread & signal_eq_221;
    assign signal_eq_222 = signal_select_784 == signal_const_12;
    assign signal_and_376 = signal_and_573 & signal_eq_222;
    assign signal_or_176 = signal_and_376 | signal_and_375;
    assign signal_eq_223 = ex_thread == signal_const_12;
    assign signal_and_377 = ex_run & signal_eq_223;
    assign signal_cat_123 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_const_239 = 8'b00110110;
    assign signal_eq_224 = cfg_addr == signal_const_239;
    assign signal_and_378 = cfg_write & signal_eq_224;
    assign signal_select_394 = cfg_addr[1:0];
    assign signal_eq_225 = signal_select_838 == signal_const_17;
    assign signal_const_241 = 8'b00100000;
    assign signal_select_395 = signal_wire_61[7:0];
    assign signal_not_29 = ~ signal_wire_58;
    assign signal_and_379 = host_fifo & signal_not_29;
    assign signal_and_380 = signal_and_379 & signal_eq_235;
    assign signal_eq_226 = ex_thread == signal_const_18;
    assign signal_and_381 = ex_run & signal_eq_226;
    assign signal_and_382 = signal_and_381 & signal_wire_6;
    word_fifo
        to_host_7
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_416),
          .push(signal_and_382),
          .push_data(signal_wire_5),
          .pop(signal_and_380),
          .head(signal_inst[15:0]),
          .empty(signal_inst[16:16]),
          .full(signal_inst[17:17]),
          .count(signal_inst[20:18]) );
    assign signal_select_396 = signal_inst[17:17];
    assign signal_not_30 = ~ signal_wire_58;
    assign signal_and_383 = host_fifo & signal_not_30;
    assign signal_and_384 = signal_and_383 & signal_eq_237;
    assign signal_eq_227 = ex_thread == signal_const_17;
    assign signal_and_385 = ex_run & signal_eq_227;
    assign signal_and_386 = signal_and_385 & signal_wire_6;
    word_fifo
        to_host_6
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_422),
          .push(signal_and_386),
          .push_data(signal_wire_5),
          .pop(signal_and_384),
          .head(signal_inst_1[15:0]),
          .empty(signal_inst_1[16:16]),
          .full(signal_inst_1[17:17]),
          .count(signal_inst_1[20:18]) );
    assign signal_select_397 = signal_inst_1[17:17];
    assign signal_not_31 = ~ signal_wire_58;
    assign signal_and_387 = host_fifo & signal_not_31;
    assign signal_and_388 = signal_and_387 & signal_eq_239;
    assign signal_eq_228 = ex_thread == signal_const_16;
    assign signal_and_389 = ex_run & signal_eq_228;
    assign signal_and_390 = signal_and_389 & signal_wire_6;
    word_fifo
        to_host_5
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_428),
          .push(signal_and_390),
          .push_data(signal_wire_5),
          .pop(signal_and_388),
          .head(signal_inst_2[15:0]),
          .empty(signal_inst_2[16:16]),
          .full(signal_inst_2[17:17]),
          .count(signal_inst_2[20:18]) );
    assign signal_select_398 = signal_inst_2[17:17];
    assign signal_not_32 = ~ signal_wire_58;
    assign signal_and_391 = host_fifo & signal_not_32;
    assign signal_and_392 = signal_and_391 & signal_eq_241;
    assign signal_eq_229 = ex_thread == signal_const_15;
    assign signal_and_393 = ex_run & signal_eq_229;
    assign signal_and_394 = signal_and_393 & signal_wire_6;
    word_fifo
        to_host_4
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_434),
          .push(signal_and_394),
          .push_data(signal_wire_5),
          .pop(signal_and_392),
          .head(signal_inst_3[15:0]),
          .empty(signal_inst_3[16:16]),
          .full(signal_inst_3[17:17]),
          .count(signal_inst_3[20:18]) );
    assign signal_select_399 = signal_inst_3[17:17];
    assign signal_not_33 = ~ signal_wire_58;
    assign signal_and_395 = host_fifo & signal_not_33;
    assign signal_and_396 = signal_and_395 & signal_eq_243;
    assign signal_eq_230 = ex_thread == signal_const_14;
    assign signal_and_397 = ex_run & signal_eq_230;
    assign signal_and_398 = signal_and_397 & signal_wire_6;
    word_fifo
        to_host_3
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_440),
          .push(signal_and_398),
          .push_data(signal_wire_5),
          .pop(signal_and_396),
          .head(signal_inst_4[15:0]),
          .empty(signal_inst_4[16:16]),
          .full(signal_inst_4[17:17]),
          .count(signal_inst_4[20:18]) );
    assign signal_select_400 = signal_inst_4[17:17];
    assign signal_not_34 = ~ signal_wire_58;
    assign signal_and_399 = host_fifo & signal_not_34;
    assign signal_and_400 = signal_and_399 & signal_eq_245;
    assign signal_eq_231 = ex_thread == signal_const_13;
    assign signal_and_401 = ex_run & signal_eq_231;
    assign signal_and_402 = signal_and_401 & signal_wire_6;
    word_fifo
        to_host_2
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_446),
          .push(signal_and_402),
          .push_data(signal_wire_5),
          .pop(signal_and_400),
          .head(signal_inst_5[15:0]),
          .empty(signal_inst_5[16:16]),
          .full(signal_inst_5[17:17]),
          .count(signal_inst_5[20:18]) );
    assign signal_select_401 = signal_inst_5[17:17];
    assign signal_not_35 = ~ signal_wire_58;
    assign signal_and_403 = host_fifo & signal_not_35;
    assign signal_and_404 = signal_and_403 & signal_eq_247;
    assign signal_eq_232 = ex_thread == signal_const_12;
    assign signal_and_405 = ex_run & signal_eq_232;
    assign signal_and_406 = signal_and_405 & signal_wire_6;
    word_fifo
        to_host_1
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_452),
          .push(signal_and_406),
          .push_data(signal_wire_5),
          .pop(signal_and_404),
          .head(signal_inst_6[15:0]),
          .empty(signal_inst_6[16:16]),
          .full(signal_inst_6[17:17]),
          .count(signal_inst_6[20:18]) );
    assign signal_select_402 = signal_inst_6[17:17];
    assign signal_not_36 = ~ signal_wire_58;
    assign signal_and_407 = host_fifo & signal_not_36;
    assign signal_and_408 = signal_and_407 & signal_eq_250;
    assign signal_select_403 = signal_inst_29[299:284];
    assign signal_wire_5 = signal_select_403;
    assign signal_select_404 = signal_inst_29[283:283];
    assign signal_wire_6 = signal_select_404;
    assign signal_eq_233 = ex_thread == signal_const_1;
    assign signal_and_409 = ex_run & signal_eq_233;
    assign signal_and_410 = signal_and_409 & signal_wire_6;
    word_fifo
        to_host_0
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_458),
          .push(signal_and_410),
          .push_data(signal_wire_5),
          .pop(signal_and_408),
          .head(signal_inst_7[15:0]),
          .empty(signal_inst_7[16:16]),
          .full(signal_inst_7[17:17]),
          .count(signal_inst_7[20:18]) );
    assign signal_select_405 = signal_inst_7[17:17];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_175 <= signal_select_405;
        1:
            signal_mux_175 <= signal_select_402;
        2:
            signal_mux_175 <= signal_select_401;
        3:
            signal_mux_175 <= signal_select_400;
        4:
            signal_mux_175 <= signal_select_399;
        5:
            signal_mux_175 <= signal_select_398;
        6:
            signal_mux_175 <= signal_select_397;
        default:
            signal_mux_175 <= signal_select_396;
        endcase
    end
    assign signal_select_406 = signal_inst_8[16:16];
    assign signal_select_407 = signal_inst_9[16:16];
    assign signal_select_408 = signal_inst_10[16:16];
    assign signal_select_409 = signal_inst_11[16:16];
    assign signal_select_410 = signal_inst_12[16:16];
    assign signal_select_411 = signal_inst_13[16:16];
    assign signal_select_412 = signal_inst_14[16:16];
    assign signal_select_413 = signal_inst_15[16:16];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_176 <= signal_select_413;
        1:
            signal_mux_176 <= signal_select_412;
        2:
            signal_mux_176 <= signal_select_411;
        3:
            signal_mux_176 <= signal_select_410;
        4:
            signal_mux_176 <= signal_select_409;
        5:
            signal_mux_176 <= signal_select_408;
        6:
            signal_mux_176 <= signal_select_407;
        default:
            signal_mux_176 <= signal_select_406;
        endcase
    end
    assign signal_eq_234 = ex_thread == signal_const_18;
    assign signal_and_411 = ex_run & signal_eq_234;
    assign signal_and_412 = signal_and_411 & signal_wire_7;
    assign signal_and_413 = host_fifo & signal_wire_58;
    assign signal_and_414 = signal_and_413 & signal_eq_235;
    assign signal_select_414 = signal_wire_59[14:14];
    assign signal_eq_235 = signal_select_784 == signal_const_18;
    assign signal_and_415 = signal_and_572 & signal_eq_235;
    assign signal_and_416 = signal_and_415 & signal_select_414;
    word_fifo
        to_thread_7
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_416),
          .push(signal_and_414),
          .push_data(signal_select_835),
          .pop(signal_and_412),
          .head(signal_inst_8[15:0]),
          .empty(signal_inst_8[16:16]),
          .full(signal_inst_8[17:17]),
          .count(signal_inst_8[20:18]) );
    assign signal_select_415 = signal_inst_8[15:0];
    assign signal_eq_236 = ex_thread == signal_const_17;
    assign signal_and_417 = ex_run & signal_eq_236;
    assign signal_and_418 = signal_and_417 & signal_wire_7;
    assign signal_and_419 = host_fifo & signal_wire_58;
    assign signal_and_420 = signal_and_419 & signal_eq_237;
    assign signal_select_416 = signal_wire_59[14:14];
    assign signal_eq_237 = signal_select_784 == signal_const_17;
    assign signal_and_421 = signal_and_572 & signal_eq_237;
    assign signal_and_422 = signal_and_421 & signal_select_416;
    word_fifo
        to_thread_6
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_422),
          .push(signal_and_420),
          .push_data(signal_select_835),
          .pop(signal_and_418),
          .head(signal_inst_9[15:0]),
          .empty(signal_inst_9[16:16]),
          .full(signal_inst_9[17:17]),
          .count(signal_inst_9[20:18]) );
    assign signal_select_417 = signal_inst_9[15:0];
    assign signal_eq_238 = ex_thread == signal_const_16;
    assign signal_and_423 = ex_run & signal_eq_238;
    assign signal_and_424 = signal_and_423 & signal_wire_7;
    assign signal_and_425 = host_fifo & signal_wire_58;
    assign signal_and_426 = signal_and_425 & signal_eq_239;
    assign signal_select_418 = signal_wire_59[14:14];
    assign signal_eq_239 = signal_select_784 == signal_const_16;
    assign signal_and_427 = signal_and_572 & signal_eq_239;
    assign signal_and_428 = signal_and_427 & signal_select_418;
    word_fifo
        to_thread_5
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_428),
          .push(signal_and_426),
          .push_data(signal_select_835),
          .pop(signal_and_424),
          .head(signal_inst_10[15:0]),
          .empty(signal_inst_10[16:16]),
          .full(signal_inst_10[17:17]),
          .count(signal_inst_10[20:18]) );
    assign signal_select_419 = signal_inst_10[15:0];
    assign signal_eq_240 = ex_thread == signal_const_15;
    assign signal_and_429 = ex_run & signal_eq_240;
    assign signal_and_430 = signal_and_429 & signal_wire_7;
    assign signal_and_431 = host_fifo & signal_wire_58;
    assign signal_and_432 = signal_and_431 & signal_eq_241;
    assign signal_select_420 = signal_wire_59[14:14];
    assign signal_eq_241 = signal_select_784 == signal_const_15;
    assign signal_and_433 = signal_and_572 & signal_eq_241;
    assign signal_and_434 = signal_and_433 & signal_select_420;
    word_fifo
        to_thread_4
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_434),
          .push(signal_and_432),
          .push_data(signal_select_835),
          .pop(signal_and_430),
          .head(signal_inst_11[15:0]),
          .empty(signal_inst_11[16:16]),
          .full(signal_inst_11[17:17]),
          .count(signal_inst_11[20:18]) );
    assign signal_select_421 = signal_inst_11[15:0];
    assign signal_eq_242 = ex_thread == signal_const_14;
    assign signal_and_435 = ex_run & signal_eq_242;
    assign signal_and_436 = signal_and_435 & signal_wire_7;
    assign signal_and_437 = host_fifo & signal_wire_58;
    assign signal_and_438 = signal_and_437 & signal_eq_243;
    assign signal_select_422 = signal_wire_59[14:14];
    assign signal_eq_243 = signal_select_784 == signal_const_14;
    assign signal_and_439 = signal_and_572 & signal_eq_243;
    assign signal_and_440 = signal_and_439 & signal_select_422;
    word_fifo
        to_thread_3
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_440),
          .push(signal_and_438),
          .push_data(signal_select_835),
          .pop(signal_and_436),
          .head(signal_inst_12[15:0]),
          .empty(signal_inst_12[16:16]),
          .full(signal_inst_12[17:17]),
          .count(signal_inst_12[20:18]) );
    assign signal_select_423 = signal_inst_12[15:0];
    assign signal_eq_244 = ex_thread == signal_const_13;
    assign signal_and_441 = ex_run & signal_eq_244;
    assign signal_and_442 = signal_and_441 & signal_wire_7;
    assign signal_and_443 = host_fifo & signal_wire_58;
    assign signal_and_444 = signal_and_443 & signal_eq_245;
    assign signal_select_424 = signal_wire_59[14:14];
    assign signal_eq_245 = signal_select_784 == signal_const_13;
    assign signal_and_445 = signal_and_572 & signal_eq_245;
    assign signal_and_446 = signal_and_445 & signal_select_424;
    word_fifo
        to_thread_2
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_446),
          .push(signal_and_444),
          .push_data(signal_select_835),
          .pop(signal_and_442),
          .head(signal_inst_13[15:0]),
          .empty(signal_inst_13[16:16]),
          .full(signal_inst_13[17:17]),
          .count(signal_inst_13[20:18]) );
    assign signal_select_425 = signal_inst_13[15:0];
    assign signal_eq_246 = ex_thread == signal_const_12;
    assign signal_and_447 = ex_run & signal_eq_246;
    assign signal_and_448 = signal_and_447 & signal_wire_7;
    assign signal_and_449 = host_fifo & signal_wire_58;
    assign signal_and_450 = signal_and_449 & signal_eq_247;
    assign signal_select_426 = signal_wire_59[14:14];
    assign signal_eq_247 = signal_select_784 == signal_const_12;
    assign signal_and_451 = signal_and_572 & signal_eq_247;
    assign signal_and_452 = signal_and_451 & signal_select_426;
    word_fifo
        to_thread_1
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_452),
          .push(signal_and_450),
          .push_data(signal_select_835),
          .pop(signal_and_448),
          .head(signal_inst_14[15:0]),
          .empty(signal_inst_14[16:16]),
          .full(signal_inst_14[17:17]),
          .count(signal_inst_14[20:18]) );
    assign signal_select_427 = signal_inst_14[15:0];
    assign signal_select_428 = signal_inst_29[300:300];
    assign signal_wire_7 = signal_select_428;
    assign signal_eq_248 = ex_thread == signal_const_1;
    assign signal_and_453 = ex_run & signal_eq_248;
    assign signal_and_454 = signal_and_453 & signal_wire_7;
    assign signal_const_265 = 9'b000100010;
    assign signal_select_429 = signal_wire_61[11:3];
    assign signal_eq_249 = signal_select_429 == signal_const_265;
    assign host_fifo = signal_wire_62 & signal_eq_249;
    assign signal_and_455 = host_fifo & signal_wire_58;
    assign signal_and_456 = signal_and_455 & signal_eq_250;
    assign signal_select_430 = signal_wire_59[14:14];
    assign signal_eq_250 = signal_select_784 == signal_const_1;
    assign signal_and_457 = signal_and_572 & signal_eq_250;
    assign signal_and_458 = signal_and_457 & signal_select_430;
    word_fifo
        to_thread_0
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .flush(signal_and_458),
          .push(signal_and_456),
          .push_data(signal_select_835),
          .pop(signal_and_454),
          .head(signal_inst_15[15:0]),
          .empty(signal_inst_15[16:16]),
          .full(signal_inst_15[17:17]),
          .count(signal_inst_15[20:18]) );
    assign signal_select_431 = signal_inst_15[15:0];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_177 <= signal_select_431;
        1:
            signal_mux_177 <= signal_select_427;
        2:
            signal_mux_177 <= signal_select_425;
        3:
            signal_mux_177 <= signal_select_423;
        4:
            signal_mux_177 <= signal_select_421;
        5:
            signal_mux_177 <= signal_select_419;
        6:
            signal_mux_177 <= signal_select_417;
        default:
            signal_mux_177 <= signal_select_415;
        endcase
    end
    assign signal_select_432 = signal_mux_178[6:4];
    assign signal_eq_251 = signal_select_784 == signal_const_12;
    assign signal_and_459 = host_thread_base & signal_wire_58;
    assign signal_and_460 = signal_and_459 & signal_eq_251;
    assign signal_const_268 = 7'b0000000;
    assign signal_select_433 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg <= signal_const_268;
        else
            if (signal_and_460)
                signal_reg <= signal_select_433;
    end
    assign signal_eq_252 = signal_select_784 == signal_const_1;
    assign signal_and_461 = host_thread_base & signal_wire_58;
    assign signal_and_462 = signal_and_461 & signal_eq_252;
    assign signal_select_434 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_1 <= signal_const_268;
        else
            if (signal_and_462)
                signal_reg_1 <= signal_select_434;
    end
    always @* begin
        case (ex_thread)
        0:
            signal_mux_178 <= signal_reg_1;
        1:
            signal_mux_178 <= signal_reg;
        2:
            signal_mux_178 <= signal_reg_13;
        3:
            signal_mux_178 <= signal_reg_8;
        4:
            signal_mux_178 <= signal_reg_7;
        5:
            signal_mux_178 <= signal_reg_6;
        6:
            signal_mux_178 <= signal_reg_5;
        default:
            signal_mux_178 <= signal_reg_4;
        endcase
    end
    assign signal_select_435 = signal_mux_178[3:0];
    assign signal_select_436 = signal_inst_18[409:409];
    assign signal_select_437 = signal_inst_19[409:409];
    assign signal_select_438 = signal_inst_20[409:409];
    assign signal_select_439 = signal_inst_21[409:409];
    assign signal_select_440 = signal_inst_22[409:409];
    assign signal_select_441 = signal_inst_28[409:409];
    assign signal_select_442 = signal_inst_31[409:409];
    assign signal_select_443 = signal_inst_33[409:409];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_179 <= signal_select_443;
        1:
            signal_mux_179 <= signal_select_442;
        2:
            signal_mux_179 <= signal_select_441;
        3:
            signal_mux_179 <= signal_select_440;
        4:
            signal_mux_179 <= signal_select_439;
        5:
            signal_mux_179 <= signal_select_438;
        6:
            signal_mux_179 <= signal_select_437;
        default:
            signal_mux_179 <= signal_select_436;
        endcase
    end
    assign signal_select_444 = signal_inst_32[81:66];
    assign signal_select_445 = signal_inst_32[49:34];
    assign signal_select_446 = signal_inst_32[33:18];
    assign signal_select_447 = signal_inst_32[17:2];
    assign signal_select_448 = signal_inst_30[81:66];
    assign signal_select_449 = signal_inst_30[49:34];
    assign signal_select_450 = signal_inst_30[33:18];
    assign signal_select_451 = signal_inst_30[17:2];
    assign signal_select_452 = signal_inst_27[81:66];
    assign signal_select_453 = signal_inst_27[49:34];
    assign signal_select_454 = signal_inst_27[33:18];
    assign signal_select_455 = signal_inst_27[17:2];
    assign signal_select_456 = signal_inst_26[81:66];
    assign signal_select_457 = signal_inst_26[49:34];
    assign signal_select_458 = signal_inst_26[33:18];
    assign signal_select_459 = signal_inst_26[17:2];
    assign signal_select_460 = signal_inst_25[81:66];
    assign signal_select_461 = signal_inst_25[49:34];
    assign signal_select_462 = signal_inst_25[33:18];
    assign signal_select_463 = signal_inst_25[17:2];
    assign signal_select_464 = signal_inst_24[81:66];
    assign signal_select_465 = signal_inst_24[49:34];
    assign signal_select_466 = signal_inst_24[33:18];
    assign signal_select_467 = signal_inst_24[17:2];
    assign signal_select_468 = signal_inst_23[81:66];
    assign signal_select_469 = signal_inst_23[49:34];
    assign signal_select_470 = signal_inst_23[33:18];
    assign signal_select_471 = signal_inst_23[17:2];
    assign signal_select_472 = signal_inst_34[81:66];
    assign signal_select_473 = signal_inst_34[49:34];
    assign signal_select_474 = signal_inst_34[33:18];
    assign signal_select_475 = signal_inst_34[17:2];
    assign signal_select_476 = cfg_addr[4:0];
    always @* begin
        case (signal_select_476)
        0:
            signal_mux_180 <= signal_select_475;
        1:
            signal_mux_180 <= signal_select_474;
        2:
            signal_mux_180 <= signal_select_473;
        3:
            signal_mux_180 <= signal_select_472;
        4:
            signal_mux_180 <= signal_select_471;
        5:
            signal_mux_180 <= signal_select_470;
        6:
            signal_mux_180 <= signal_select_469;
        7:
            signal_mux_180 <= signal_select_468;
        8:
            signal_mux_180 <= signal_select_467;
        9:
            signal_mux_180 <= signal_select_466;
        10:
            signal_mux_180 <= signal_select_465;
        11:
            signal_mux_180 <= signal_select_464;
        12:
            signal_mux_180 <= signal_select_463;
        13:
            signal_mux_180 <= signal_select_462;
        14:
            signal_mux_180 <= signal_select_461;
        15:
            signal_mux_180 <= signal_select_460;
        16:
            signal_mux_180 <= signal_select_459;
        17:
            signal_mux_180 <= signal_select_458;
        18:
            signal_mux_180 <= signal_select_457;
        19:
            signal_mux_180 <= signal_select_456;
        20:
            signal_mux_180 <= signal_select_455;
        21:
            signal_mux_180 <= signal_select_454;
        22:
            signal_mux_180 <= signal_select_453;
        23:
            signal_mux_180 <= signal_select_452;
        24:
            signal_mux_180 <= signal_select_451;
        25:
            signal_mux_180 <= signal_select_450;
        26:
            signal_mux_180 <= signal_select_449;
        27:
            signal_mux_180 <= signal_select_448;
        28:
            signal_mux_180 <= signal_select_447;
        29:
            signal_mux_180 <= signal_select_446;
        30:
            signal_mux_180 <= signal_select_445;
        default:
            signal_mux_180 <= signal_select_444;
        endcase
    end
    assign signal_select_477 = signal_inst_16[36:32];
    assign signal_const_272 = 11'b00000000000;
    assign signal_cat_124 = { signal_const_272,
                              signal_select_477 };
    assign signal_select_478 = signal_inst_16[31:16];
    assign signal_and_463 = ex_run & signal_wire_10;
    assign signal_select_479 = cfg_addr[1:0];
    assign signal_const_273 = 1'b1;
    assign signal_select_480 = cfg_addr[2:2];
    assign signal_eq_253 = signal_select_480 == signal_const_273;
    assign signal_and_464 = cfg_write & signal_eq_262;
    assign signal_and_465 = signal_and_464 & signal_eq_253;
    crc_unit
        crc_1
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .write(signal_and_465),
          .write_reg(signal_select_479),
          .write_data(cfg_wdata),
          .serial(signal_and_463),
          .serial_from_out(signal_wire_9),
          .serial_bit(signal_wire_8),
          .serial_thread(ex_thread),
          .state$value(signal_inst_16[15:0]),
          .state$poly(signal_inst_16[31:16]),
          .state$ctrl(signal_inst_16[36:32]) );
    assign signal_select_481 = signal_inst_16[15:0];
    assign signal_select_482 = signal_inst_17[36:32];
    assign signal_cat_125 = { signal_const_272,
                              signal_select_482 };
    assign signal_select_483 = signal_inst_17[31:16];
    assign signal_select_484 = signal_inst_29[331:331];
    assign signal_wire_8 = signal_select_484;
    assign signal_select_485 = signal_inst_29[330:330];
    assign signal_wire_9 = signal_select_485;
    assign signal_select_486 = signal_inst_29[329:329];
    assign signal_wire_10 = signal_select_486;
    assign signal_and_466 = ex_run & signal_wire_10;
    assign signal_select_487 = cfg_addr[1:0];
    assign signal_select_488 = cfg_addr[2:2];
    assign signal_eq_254 = signal_select_488 == signal_const_28;
    assign signal_and_467 = cfg_write & signal_eq_262;
    assign signal_and_468 = signal_and_467 & signal_eq_254;
    crc_unit
        crc_0
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .write(signal_and_468),
          .write_reg(signal_select_487),
          .write_data(cfg_wdata),
          .serial(signal_and_466),
          .serial_from_out(signal_wire_9),
          .serial_bit(signal_wire_8),
          .serial_thread(ex_thread),
          .state$value(signal_inst_17[15:0]),
          .state$poly(signal_inst_17[31:16]),
          .state$ctrl(signal_inst_17[36:32]) );
    assign signal_select_489 = signal_inst_17[15:0];
    assign signal_select_490 = cfg_addr[2:0];
    always @* begin
        case (signal_select_490)
        0:
            signal_mux_181 <= signal_select_489;
        1:
            signal_mux_181 <= signal_select_483;
        2:
            signal_mux_181 <= signal_cat_125;
        3:
            signal_mux_181 <= signal_const_22;
        4:
            signal_mux_181 <= signal_select_481;
        5:
            signal_mux_181 <= signal_select_478;
        6:
            signal_mux_181 <= signal_cat_124;
        default:
            signal_mux_181 <= signal_const_22;
        endcase
    end
    assign signal_select_491 = signal_inst_32[86:82];
    assign signal_const_277 = 10'b0000000000;
    assign signal_cat_126 = { signal_const_277,
                              signal_select_491 };
    assign signal_select_492 = signal_inst_32[87:87];
    assign signal_cat_127 = { signal_select_492,
                              signal_cat_126 };
    assign signal_select_493 = signal_inst_30[86:82];
    assign signal_cat_128 = { signal_const_277,
                              signal_select_493 };
    assign signal_select_494 = signal_inst_30[87:87];
    assign signal_cat_129 = { signal_select_494,
                              signal_cat_128 };
    assign signal_select_495 = signal_inst_27[86:82];
    assign signal_cat_130 = { signal_const_277,
                              signal_select_495 };
    assign signal_select_496 = signal_inst_27[87:87];
    assign signal_cat_131 = { signal_select_496,
                              signal_cat_130 };
    assign signal_select_497 = signal_inst_26[86:82];
    assign signal_cat_132 = { signal_const_277,
                              signal_select_497 };
    assign signal_select_498 = signal_inst_26[87:87];
    assign signal_cat_133 = { signal_select_498,
                              signal_cat_132 };
    assign signal_select_499 = signal_inst_25[86:82];
    assign signal_cat_134 = { signal_const_277,
                              signal_select_499 };
    assign signal_select_500 = signal_inst_25[87:87];
    assign signal_cat_135 = { signal_select_500,
                              signal_cat_134 };
    assign signal_select_501 = signal_inst_24[86:82];
    assign signal_cat_136 = { signal_const_277,
                              signal_select_501 };
    assign signal_select_502 = signal_inst_24[87:87];
    assign signal_cat_137 = { signal_select_502,
                              signal_cat_136 };
    assign signal_select_503 = signal_inst_23[86:82];
    assign signal_cat_138 = { signal_const_277,
                              signal_select_503 };
    assign signal_select_504 = signal_inst_23[87:87];
    assign signal_cat_139 = { signal_select_504,
                              signal_cat_138 };
    assign signal_cat_140 = { signal_const_277,
                              signal_select_885 };
    assign signal_select_505 = signal_inst_34[87:87];
    assign signal_cat_141 = { signal_select_505,
                              signal_cat_140 };
    assign signal_select_506 = cfg_addr[2:0];
    always @* begin
        case (signal_select_506)
        0:
            signal_mux_182 <= signal_cat_141;
        1:
            signal_mux_182 <= signal_cat_139;
        2:
            signal_mux_182 <= signal_cat_137;
        3:
            signal_mux_182 <= signal_cat_135;
        4:
            signal_mux_182 <= signal_cat_133;
        5:
            signal_mux_182 <= signal_cat_131;
        6:
            signal_mux_182 <= signal_cat_129;
        default:
            signal_mux_182 <= signal_cat_127;
        endcase
    end
    assign signal_cat_142 = { signal_const_10,
                              open_drain };
    assign signal_cat_143 = { signal_const_10,
                              pin_oe_0 };
    assign signal_const_288 = 8'b00100101;
    assign signal_eq_255 = cfg_addr == signal_const_288;
    assign signal_const_289 = 8'b00100100;
    assign signal_eq_256 = cfg_addr == signal_const_289;
    assign signal_or_177 = signal_eq_256 | signal_eq_255;
    assign signal_mux_183 = signal_or_177 ? signal_cat_143 : signal_const_22;
    assign signal_const_290 = 8'b00100011;
    assign signal_eq_257 = cfg_addr == signal_const_290;
    assign signal_const_291 = 8'b00100010;
    assign signal_eq_258 = cfg_addr == signal_const_291;
    assign signal_or_178 = signal_eq_258 | signal_eq_257;
    assign signal_mux_184 = signal_or_178 ? pin_out_0 : signal_mux_183;
    assign signal_const_292 = 8'b00100001;
    assign signal_eq_259 = cfg_addr == signal_const_292;
    assign signal_mux_185 = signal_eq_259 ? pin_in : signal_mux_184;
    assign signal_eq_260 = cfg_addr == signal_const_241;
    assign signal_mux_186 = signal_eq_260 ? signal_cat_142 : signal_mux_185;
    assign signal_const_294 = 5'b00110;
    assign signal_select_507 = cfg_addr[7:3];
    assign signal_eq_261 = signal_select_507 == signal_const_294;
    assign signal_mux_187 = signal_eq_261 ? signal_mux_182 : signal_mux_186;
    assign signal_const_295 = 5'b00101;
    assign signal_select_508 = cfg_addr[7:3];
    assign signal_eq_262 = signal_select_508 == signal_const_295;
    assign signal_mux_188 = signal_eq_262 ? signal_mux_181 : signal_mux_187;
    assign cfg_rdata = signal_lt ? signal_mux_180 : signal_mux_188;
    assign signal_eq_263 = cfg_addr == signal_const_241;
    assign signal_and_469 = cfg_write & signal_eq_263;
    assign signal_select_509 = cfg_wdata[7:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            open_drain <= signal_const_10;
        else
            if (signal_and_469)
                open_drain <= signal_select_509;
    end
    assign signal_select_510 = cfg_wdata[7:0];
    assign signal_eq_264 = cfg_addr == signal_const_288;
    assign signal_and_470 = cfg_write & signal_eq_264;
    assign signal_mux_189 = signal_and_470 ? signal_select_510 : signal_const_10;
    assign signal_not_37 = ~ signal_mux_189;
    assign signal_select_511 = cfg_wdata[7:0];
    assign signal_eq_265 = cfg_addr == signal_const_289;
    assign signal_and_471 = cfg_write & signal_eq_265;
    assign signal_mux_190 = signal_and_471 ? signal_select_511 : signal_const_10;
    assign signal_mux_191 = signal_select_883 ? signal_select_563 : signal_wire_11;
    assign signal_and_472 = signal_mux_191 & signal_mux_192;
    assign signal_mux_192 = signal_select_883 ? signal_select_555 : signal_wire_12;
    assign signal_not_38 = ~ signal_mux_192;
    assign signal_and_473 = signal_mux_213 & signal_not_38;
    assign signal_or_179 = signal_and_473 | signal_and_472;
    assign signal_mux_193 = signal_select_523 ? signal_select_562 : signal_wire_11;
    assign signal_and_474 = signal_mux_193 & signal_mux_194;
    assign signal_mux_194 = signal_select_523 ? signal_select_554 : signal_wire_12;
    assign signal_not_39 = ~ signal_mux_194;
    assign signal_and_475 = signal_mux_212 & signal_not_39;
    assign signal_or_180 = signal_and_475 | signal_and_474;
    assign signal_mux_195 = signal_select_521 ? signal_select_561 : signal_wire_11;
    assign signal_and_476 = signal_mux_195 & signal_mux_196;
    assign signal_mux_196 = signal_select_521 ? signal_select_553 : signal_wire_12;
    assign signal_not_40 = ~ signal_mux_196;
    assign signal_and_477 = signal_mux_211 & signal_not_40;
    assign signal_or_181 = signal_and_477 | signal_and_476;
    assign signal_mux_197 = signal_select_520 ? signal_select_560 : signal_wire_11;
    assign signal_and_478 = signal_mux_197 & signal_mux_198;
    assign signal_mux_198 = signal_select_520 ? signal_select_552 : signal_wire_12;
    assign signal_not_41 = ~ signal_mux_198;
    assign signal_and_479 = signal_mux_210 & signal_not_41;
    assign signal_or_182 = signal_and_479 | signal_and_478;
    assign signal_mux_199 = signal_select_519 ? signal_select_559 : signal_wire_11;
    assign signal_and_480 = signal_mux_199 & signal_mux_200;
    assign signal_mux_200 = signal_select_519 ? signal_select_551 : signal_wire_12;
    assign signal_not_42 = ~ signal_mux_200;
    assign signal_and_481 = signal_mux_209 & signal_not_42;
    assign signal_or_183 = signal_and_481 | signal_and_480;
    assign signal_mux_201 = signal_select_518 ? signal_select_558 : signal_wire_11;
    assign signal_and_482 = signal_mux_201 & signal_mux_202;
    assign signal_mux_202 = signal_select_518 ? signal_select_550 : signal_wire_12;
    assign signal_not_43 = ~ signal_mux_202;
    assign signal_and_483 = signal_mux_208 & signal_not_43;
    assign signal_or_184 = signal_and_483 | signal_and_482;
    assign signal_mux_203 = signal_select_517 ? signal_select_557 : signal_wire_11;
    assign signal_and_484 = signal_mux_203 & signal_mux_204;
    assign signal_mux_204 = signal_select_517 ? signal_select_549 : signal_wire_12;
    assign signal_not_44 = ~ signal_mux_204;
    assign signal_and_485 = signal_mux_207 & signal_not_44;
    assign signal_or_185 = signal_and_485 | signal_and_484;
    assign signal_select_512 = signal_inst_29[244:237];
    assign signal_wire_11 = signal_select_512;
    assign signal_mux_205 = signal_select_516 ? signal_select_556 : signal_wire_11;
    assign signal_and_486 = signal_mux_205 & signal_mux_206;
    assign signal_select_513 = signal_inst_29[252:245];
    assign signal_wire_12 = signal_select_513;
    assign signal_mux_206 = signal_select_516 ? signal_select_548 : signal_wire_12;
    assign signal_not_45 = ~ signal_mux_206;
    assign signal_and_487 = pin_oe_0 & signal_not_45;
    assign signal_or_186 = signal_and_487 | signal_and_486;
    assign signal_mux_207 = signal_or_196 ? signal_or_186 : pin_oe_0;
    assign signal_mux_208 = signal_or_197 ? signal_or_185 : signal_mux_207;
    assign signal_mux_209 = signal_or_198 ? signal_or_184 : signal_mux_208;
    assign signal_mux_210 = signal_or_199 ? signal_or_183 : signal_mux_209;
    assign signal_mux_211 = signal_or_200 ? signal_or_182 : signal_mux_210;
    assign signal_mux_212 = signal_or_201 ? signal_or_181 : signal_mux_211;
    assign signal_mux_213 = signal_or_202 ? signal_or_180 : signal_mux_212;
    assign signal_mux_214 = signal_or_210 ? signal_or_179 : signal_mux_213;
    assign signal_or_187 = signal_mux_214 | signal_mux_190;
    assign signal_and_488 = signal_or_187 & signal_not_37;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_2 <= signal_const_10;
        else
            signal_reg_2 <= signal_and_488;
    end
    assign pin_oe_0 = signal_reg_2;
    assign signal_eq_266 = cfg_addr == signal_const_290;
    assign signal_and_489 = cfg_write & signal_eq_266;
    assign signal_mux_215 = signal_and_489 ? cfg_wdata : signal_const_22;
    assign signal_not_46 = ~ signal_mux_215;
    assign signal_eq_267 = cfg_addr == signal_const_291;
    assign signal_and_490 = cfg_write & signal_eq_267;
    assign signal_mux_216 = signal_and_490 ? cfg_wdata : signal_const_22;
    assign signal_mux_217 = signal_select_883 ? signal_select_579 : signal_wire_13;
    assign signal_and_491 = signal_mux_217 & signal_mux_218;
    assign signal_mux_218 = signal_select_883 ? signal_select_571 : signal_wire_14;
    assign signal_not_47 = ~ signal_mux_218;
    assign signal_and_492 = signal_mux_239 & signal_not_47;
    assign signal_or_188 = signal_and_492 | signal_and_491;
    assign signal_mux_219 = signal_select_523 ? signal_select_578 : signal_wire_13;
    assign signal_and_493 = signal_mux_219 & signal_mux_220;
    assign signal_mux_220 = signal_select_523 ? signal_select_570 : signal_wire_14;
    assign signal_not_48 = ~ signal_mux_220;
    assign signal_and_494 = signal_mux_238 & signal_not_48;
    assign signal_or_189 = signal_and_494 | signal_and_493;
    assign signal_mux_221 = signal_select_521 ? signal_select_577 : signal_wire_13;
    assign signal_and_495 = signal_mux_221 & signal_mux_222;
    assign signal_mux_222 = signal_select_521 ? signal_select_569 : signal_wire_14;
    assign signal_not_49 = ~ signal_mux_222;
    assign signal_and_496 = signal_mux_237 & signal_not_49;
    assign signal_or_190 = signal_and_496 | signal_and_495;
    assign signal_mux_223 = signal_select_520 ? signal_select_576 : signal_wire_13;
    assign signal_and_497 = signal_mux_223 & signal_mux_224;
    assign signal_mux_224 = signal_select_520 ? signal_select_568 : signal_wire_14;
    assign signal_not_50 = ~ signal_mux_224;
    assign signal_and_498 = signal_mux_236 & signal_not_50;
    assign signal_or_191 = signal_and_498 | signal_and_497;
    assign signal_mux_225 = signal_select_519 ? signal_select_575 : signal_wire_13;
    assign signal_and_499 = signal_mux_225 & signal_mux_226;
    assign signal_mux_226 = signal_select_519 ? signal_select_567 : signal_wire_14;
    assign signal_not_51 = ~ signal_mux_226;
    assign signal_and_500 = signal_mux_235 & signal_not_51;
    assign signal_or_192 = signal_and_500 | signal_and_499;
    assign signal_mux_227 = signal_select_518 ? signal_select_574 : signal_wire_13;
    assign signal_and_501 = signal_mux_227 & signal_mux_228;
    assign signal_mux_228 = signal_select_518 ? signal_select_566 : signal_wire_14;
    assign signal_not_52 = ~ signal_mux_228;
    assign signal_and_502 = signal_mux_234 & signal_not_52;
    assign signal_or_193 = signal_and_502 | signal_and_501;
    assign signal_mux_229 = signal_select_517 ? signal_select_573 : signal_wire_13;
    assign signal_and_503 = signal_mux_229 & signal_mux_230;
    assign signal_mux_230 = signal_select_517 ? signal_select_565 : signal_wire_14;
    assign signal_not_53 = ~ signal_mux_230;
    assign signal_and_504 = signal_mux_233 & signal_not_53;
    assign signal_or_194 = signal_and_504 | signal_and_503;
    assign signal_select_514 = signal_inst_29[220:205];
    assign signal_wire_13 = signal_select_514;
    assign signal_mux_231 = signal_select_516 ? signal_select_572 : signal_wire_13;
    assign signal_and_505 = signal_mux_231 & signal_mux_232;
    assign signal_select_515 = signal_inst_29[236:221];
    assign signal_wire_14 = signal_select_515;
    assign signal_mux_232 = signal_select_516 ? signal_select_564 : signal_wire_14;
    assign signal_not_54 = ~ signal_mux_232;
    assign signal_and_506 = pin_out_0 & signal_not_54;
    assign signal_or_195 = signal_and_506 | signal_and_505;
    assign signal_eq_268 = ex_thread == signal_const_18;
    assign signal_and_507 = ex_run & signal_eq_268;
    assign signal_and_508 = signal_and_507 & signal_wire_15;
    assign signal_select_516 = signal_inst_18[408:408];
    assign signal_or_196 = signal_select_516 | signal_and_508;
    assign signal_mux_233 = signal_or_196 ? signal_or_195 : pin_out_0;
    assign signal_eq_269 = ex_thread == signal_const_17;
    assign signal_and_509 = ex_run & signal_eq_269;
    assign signal_and_510 = signal_and_509 & signal_wire_15;
    assign signal_select_517 = signal_inst_19[408:408];
    assign signal_or_197 = signal_select_517 | signal_and_510;
    assign signal_mux_234 = signal_or_197 ? signal_or_194 : signal_mux_233;
    assign signal_eq_270 = ex_thread == signal_const_16;
    assign signal_and_511 = ex_run & signal_eq_270;
    assign signal_and_512 = signal_and_511 & signal_wire_15;
    assign signal_select_518 = signal_inst_20[408:408];
    assign signal_or_198 = signal_select_518 | signal_and_512;
    assign signal_mux_235 = signal_or_198 ? signal_or_193 : signal_mux_234;
    assign signal_eq_271 = ex_thread == signal_const_15;
    assign signal_and_513 = ex_run & signal_eq_271;
    assign signal_and_514 = signal_and_513 & signal_wire_15;
    assign signal_select_519 = signal_inst_21[408:408];
    assign signal_or_199 = signal_select_519 | signal_and_514;
    assign signal_mux_236 = signal_or_199 ? signal_or_192 : signal_mux_235;
    assign signal_eq_272 = ex_thread == signal_const_14;
    assign signal_and_515 = ex_run & signal_eq_272;
    assign signal_and_516 = signal_and_515 & signal_wire_15;
    assign signal_select_520 = signal_inst_22[408:408];
    assign signal_or_200 = signal_select_520 | signal_and_516;
    assign signal_mux_237 = signal_or_200 ? signal_or_191 : signal_mux_236;
    assign signal_eq_273 = ex_thread == signal_const_13;
    assign signal_and_517 = ex_run & signal_eq_273;
    assign signal_and_518 = signal_and_517 & signal_wire_15;
    assign signal_select_521 = signal_inst_28[408:408];
    assign signal_or_201 = signal_select_521 | signal_and_518;
    assign signal_mux_238 = signal_or_201 ? signal_or_190 : signal_mux_237;
    assign signal_select_522 = signal_inst_29[204:204];
    assign signal_wire_15 = signal_select_522;
    assign signal_eq_274 = ex_thread == signal_const_12;
    assign signal_and_519 = ex_run & signal_eq_274;
    assign signal_and_520 = signal_and_519 & signal_wire_15;
    assign signal_select_523 = signal_inst_31[408:408];
    assign signal_or_202 = signal_select_523 | signal_and_520;
    assign signal_mux_239 = signal_or_202 ? signal_or_189 : signal_mux_238;
    assign signal_mux_240 = signal_or_210 ? signal_or_188 : signal_mux_239;
    assign signal_or_203 = signal_mux_240 | signal_mux_216;
    assign signal_and_521 = signal_or_203 & signal_not_46;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_3 <= signal_const_22;
        else
            signal_reg_3 <= signal_and_521;
    end
    assign pin_out_0 = signal_reg_3;
    assign signal_select_524 = signal_inst_18[203:203];
    assign signal_select_525 = signal_inst_19[203:203];
    assign signal_select_526 = signal_inst_20[203:203];
    assign signal_select_527 = signal_inst_21[203:203];
    assign signal_select_528 = signal_inst_22[203:203];
    assign signal_select_529 = signal_inst_28[203:203];
    assign signal_select_530 = signal_inst_31[203:203];
    assign signal_select_531 = signal_inst_33[203:203];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_241 <= signal_select_531;
        1:
            signal_mux_241 <= signal_select_530;
        2:
            signal_mux_241 <= signal_select_529;
        3:
            signal_mux_241 <= signal_select_528;
        4:
            signal_mux_241 <= signal_select_527;
        5:
            signal_mux_241 <= signal_select_526;
        6:
            signal_mux_241 <= signal_select_525;
        default:
            signal_mux_241 <= signal_select_524;
        endcase
    end
    assign signal_select_532 = signal_inst_18[202:200];
    assign signal_select_533 = signal_inst_19[202:200];
    assign signal_select_534 = signal_inst_20[202:200];
    assign signal_select_535 = signal_inst_21[202:200];
    assign signal_select_536 = signal_inst_22[202:200];
    assign signal_select_537 = signal_inst_28[202:200];
    assign signal_select_538 = signal_inst_31[202:200];
    assign signal_select_539 = signal_inst_33[202:200];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_242 <= signal_select_539;
        1:
            signal_mux_242 <= signal_select_538;
        2:
            signal_mux_242 <= signal_select_537;
        3:
            signal_mux_242 <= signal_select_536;
        4:
            signal_mux_242 <= signal_select_535;
        5:
            signal_mux_242 <= signal_select_534;
        6:
            signal_mux_242 <= signal_select_533;
        default:
            signal_mux_242 <= signal_select_532;
        endcase
    end
    assign signal_select_540 = signal_inst_18[199:199];
    assign signal_select_541 = signal_inst_19[199:199];
    assign signal_select_542 = signal_inst_20[199:199];
    assign signal_select_543 = signal_inst_21[199:199];
    assign signal_select_544 = signal_inst_22[199:199];
    assign signal_select_545 = signal_inst_28[199:199];
    assign signal_select_546 = signal_inst_31[199:199];
    assign signal_select_547 = signal_inst_33[199:199];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_243 <= signal_select_547;
        1:
            signal_mux_243 <= signal_select_546;
        2:
            signal_mux_243 <= signal_select_545;
        3:
            signal_mux_243 <= signal_select_544;
        4:
            signal_mux_243 <= signal_select_543;
        5:
            signal_mux_243 <= signal_select_542;
        6:
            signal_mux_243 <= signal_select_541;
        default:
            signal_mux_243 <= signal_select_540;
        endcase
    end
    assign signal_select_548 = signal_inst_18[198:191];
    assign signal_select_549 = signal_inst_19[198:191];
    assign signal_select_550 = signal_inst_20[198:191];
    assign signal_select_551 = signal_inst_21[198:191];
    assign signal_select_552 = signal_inst_22[198:191];
    assign signal_select_553 = signal_inst_28[198:191];
    assign signal_select_554 = signal_inst_31[198:191];
    assign signal_select_555 = signal_inst_33[198:191];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_244 <= signal_select_555;
        1:
            signal_mux_244 <= signal_select_554;
        2:
            signal_mux_244 <= signal_select_553;
        3:
            signal_mux_244 <= signal_select_552;
        4:
            signal_mux_244 <= signal_select_551;
        5:
            signal_mux_244 <= signal_select_550;
        6:
            signal_mux_244 <= signal_select_549;
        default:
            signal_mux_244 <= signal_select_548;
        endcase
    end
    assign signal_select_556 = signal_inst_18[190:183];
    assign signal_select_557 = signal_inst_19[190:183];
    assign signal_select_558 = signal_inst_20[190:183];
    assign signal_select_559 = signal_inst_21[190:183];
    assign signal_select_560 = signal_inst_22[190:183];
    assign signal_select_561 = signal_inst_28[190:183];
    assign signal_select_562 = signal_inst_31[190:183];
    assign signal_select_563 = signal_inst_33[190:183];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_245 <= signal_select_563;
        1:
            signal_mux_245 <= signal_select_562;
        2:
            signal_mux_245 <= signal_select_561;
        3:
            signal_mux_245 <= signal_select_560;
        4:
            signal_mux_245 <= signal_select_559;
        5:
            signal_mux_245 <= signal_select_558;
        6:
            signal_mux_245 <= signal_select_557;
        default:
            signal_mux_245 <= signal_select_556;
        endcase
    end
    assign signal_select_564 = signal_inst_18[182:167];
    assign signal_select_565 = signal_inst_19[182:167];
    assign signal_select_566 = signal_inst_20[182:167];
    assign signal_select_567 = signal_inst_21[182:167];
    assign signal_select_568 = signal_inst_22[182:167];
    assign signal_select_569 = signal_inst_28[182:167];
    assign signal_select_570 = signal_inst_31[182:167];
    assign signal_select_571 = signal_inst_33[182:167];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_246 <= signal_select_571;
        1:
            signal_mux_246 <= signal_select_570;
        2:
            signal_mux_246 <= signal_select_569;
        3:
            signal_mux_246 <= signal_select_568;
        4:
            signal_mux_246 <= signal_select_567;
        5:
            signal_mux_246 <= signal_select_566;
        6:
            signal_mux_246 <= signal_select_565;
        default:
            signal_mux_246 <= signal_select_564;
        endcase
    end
    assign signal_select_572 = signal_inst_18[166:151];
    assign signal_select_573 = signal_inst_19[166:151];
    assign signal_select_574 = signal_inst_20[166:151];
    assign signal_select_575 = signal_inst_21[166:151];
    assign signal_select_576 = signal_inst_22[166:151];
    assign signal_select_577 = signal_inst_28[166:151];
    assign signal_select_578 = signal_inst_31[166:151];
    assign signal_select_579 = signal_inst_33[166:151];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_247 <= signal_select_579;
        1:
            signal_mux_247 <= signal_select_578;
        2:
            signal_mux_247 <= signal_select_577;
        3:
            signal_mux_247 <= signal_select_576;
        4:
            signal_mux_247 <= signal_select_575;
        5:
            signal_mux_247 <= signal_select_574;
        6:
            signal_mux_247 <= signal_select_573;
        default:
            signal_mux_247 <= signal_select_572;
        endcase
    end
    assign signal_select_580 = signal_inst_18[354:339];
    assign signal_select_581 = signal_inst_19[354:339];
    assign signal_select_582 = signal_inst_20[354:339];
    assign signal_select_583 = signal_inst_21[354:339];
    assign signal_select_584 = signal_inst_22[354:339];
    assign signal_select_585 = signal_inst_28[354:339];
    assign signal_select_586 = signal_inst_31[354:339];
    assign signal_select_587 = signal_inst_33[354:339];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_248 <= signal_select_587;
        1:
            signal_mux_248 <= signal_select_586;
        2:
            signal_mux_248 <= signal_select_585;
        3:
            signal_mux_248 <= signal_select_584;
        4:
            signal_mux_248 <= signal_select_583;
        5:
            signal_mux_248 <= signal_select_582;
        6:
            signal_mux_248 <= signal_select_581;
        default:
            signal_mux_248 <= signal_select_580;
        endcase
    end
    assign signal_select_588 = signal_inst_18[338:338];
    assign signal_select_589 = signal_inst_19[338:338];
    assign signal_select_590 = signal_inst_20[338:338];
    assign signal_select_591 = signal_inst_21[338:338];
    assign signal_select_592 = signal_inst_22[338:338];
    assign signal_select_593 = signal_inst_28[338:338];
    assign signal_select_594 = signal_inst_31[338:338];
    assign signal_select_595 = signal_inst_33[338:338];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_249 <= signal_select_595;
        1:
            signal_mux_249 <= signal_select_594;
        2:
            signal_mux_249 <= signal_select_593;
        3:
            signal_mux_249 <= signal_select_592;
        4:
            signal_mux_249 <= signal_select_591;
        5:
            signal_mux_249 <= signal_select_590;
        6:
            signal_mux_249 <= signal_select_589;
        default:
            signal_mux_249 <= signal_select_588;
        endcase
    end
    assign signal_select_596 = signal_inst_18[133:133];
    assign signal_select_597 = signal_inst_19[133:133];
    assign signal_select_598 = signal_inst_20[133:133];
    assign signal_select_599 = signal_inst_21[133:133];
    assign signal_select_600 = signal_inst_22[133:133];
    assign signal_select_601 = signal_inst_28[133:133];
    assign signal_select_602 = signal_inst_31[133:133];
    assign signal_select_603 = signal_inst_33[133:133];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_250 <= signal_select_603;
        1:
            signal_mux_250 <= signal_select_602;
        2:
            signal_mux_250 <= signal_select_601;
        3:
            signal_mux_250 <= signal_select_600;
        4:
            signal_mux_250 <= signal_select_599;
        5:
            signal_mux_250 <= signal_select_598;
        6:
            signal_mux_250 <= signal_select_597;
        default:
            signal_mux_250 <= signal_select_596;
        endcase
    end
    assign signal_select_604 = signal_inst_18[336:336];
    assign signal_select_605 = signal_inst_19[336:336];
    assign signal_select_606 = signal_inst_20[336:336];
    assign signal_select_607 = signal_inst_21[336:336];
    assign signal_select_608 = signal_inst_22[336:336];
    assign signal_select_609 = signal_inst_28[336:336];
    assign signal_select_610 = signal_inst_31[336:336];
    assign signal_select_611 = signal_inst_33[336:336];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_251 <= signal_select_611;
        1:
            signal_mux_251 <= signal_select_610;
        2:
            signal_mux_251 <= signal_select_609;
        3:
            signal_mux_251 <= signal_select_608;
        4:
            signal_mux_251 <= signal_select_607;
        5:
            signal_mux_251 <= signal_select_606;
        6:
            signal_mux_251 <= signal_select_605;
        default:
            signal_mux_251 <= signal_select_604;
        endcase
    end
    assign signal_select_612 = signal_inst_18[335:335];
    assign signal_select_613 = signal_inst_19[335:335];
    assign signal_select_614 = signal_inst_20[335:335];
    assign signal_select_615 = signal_inst_21[335:335];
    assign signal_select_616 = signal_inst_22[335:335];
    assign signal_select_617 = signal_inst_28[335:335];
    assign signal_select_618 = signal_inst_31[335:335];
    assign signal_select_619 = signal_inst_33[335:335];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_252 <= signal_select_619;
        1:
            signal_mux_252 <= signal_select_618;
        2:
            signal_mux_252 <= signal_select_617;
        3:
            signal_mux_252 <= signal_select_616;
        4:
            signal_mux_252 <= signal_select_615;
        5:
            signal_mux_252 <= signal_select_614;
        6:
            signal_mux_252 <= signal_select_613;
        default:
            signal_mux_252 <= signal_select_612;
        endcase
    end
    assign signal_select_620 = signal_inst_18[130:115];
    assign signal_select_621 = signal_inst_19[130:115];
    assign signal_select_622 = signal_inst_20[130:115];
    assign signal_select_623 = signal_inst_21[130:115];
    assign signal_select_624 = signal_inst_22[130:115];
    assign signal_select_625 = signal_inst_28[130:115];
    assign signal_select_626 = signal_inst_31[130:115];
    assign signal_select_627 = signal_inst_33[130:115];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_253 <= signal_select_627;
        1:
            signal_mux_253 <= signal_select_626;
        2:
            signal_mux_253 <= signal_select_625;
        3:
            signal_mux_253 <= signal_select_624;
        4:
            signal_mux_253 <= signal_select_623;
        5:
            signal_mux_253 <= signal_select_622;
        6:
            signal_mux_253 <= signal_select_621;
        default:
            signal_mux_253 <= signal_select_620;
        endcase
    end
    assign signal_select_628 = signal_inst_18[114:114];
    assign signal_select_629 = signal_inst_19[114:114];
    assign signal_select_630 = signal_inst_20[114:114];
    assign signal_select_631 = signal_inst_21[114:114];
    assign signal_select_632 = signal_inst_22[114:114];
    assign signal_select_633 = signal_inst_28[114:114];
    assign signal_select_634 = signal_inst_31[114:114];
    assign signal_select_635 = signal_inst_33[114:114];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_254 <= signal_select_635;
        1:
            signal_mux_254 <= signal_select_634;
        2:
            signal_mux_254 <= signal_select_633;
        3:
            signal_mux_254 <= signal_select_632;
        4:
            signal_mux_254 <= signal_select_631;
        5:
            signal_mux_254 <= signal_select_630;
        6:
            signal_mux_254 <= signal_select_629;
        default:
            signal_mux_254 <= signal_select_628;
        endcase
    end
    assign signal_select_636 = signal_inst_18[113:113];
    assign signal_select_637 = signal_inst_19[113:113];
    assign signal_select_638 = signal_inst_20[113:113];
    assign signal_select_639 = signal_inst_21[113:113];
    assign signal_select_640 = signal_inst_22[113:113];
    assign signal_select_641 = signal_inst_28[113:113];
    assign signal_select_642 = signal_inst_31[113:113];
    assign signal_select_643 = signal_inst_33[113:113];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_255 <= signal_select_643;
        1:
            signal_mux_255 <= signal_select_642;
        2:
            signal_mux_255 <= signal_select_641;
        3:
            signal_mux_255 <= signal_select_640;
        4:
            signal_mux_255 <= signal_select_639;
        5:
            signal_mux_255 <= signal_select_638;
        6:
            signal_mux_255 <= signal_select_637;
        default:
            signal_mux_255 <= signal_select_636;
        endcase
    end
    assign signal_select_644 = signal_inst_18[316:316];
    assign signal_select_645 = signal_inst_19[316:316];
    assign signal_select_646 = signal_inst_20[316:316];
    assign signal_select_647 = signal_inst_21[316:316];
    assign signal_select_648 = signal_inst_22[316:316];
    assign signal_select_649 = signal_inst_28[316:316];
    assign signal_select_650 = signal_inst_31[316:316];
    assign signal_select_651 = signal_inst_33[316:316];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_256 <= signal_select_651;
        1:
            signal_mux_256 <= signal_select_650;
        2:
            signal_mux_256 <= signal_select_649;
        3:
            signal_mux_256 <= signal_select_648;
        4:
            signal_mux_256 <= signal_select_647;
        5:
            signal_mux_256 <= signal_select_646;
        6:
            signal_mux_256 <= signal_select_645;
        default:
            signal_mux_256 <= signal_select_644;
        endcase
    end
    assign signal_select_652 = signal_inst_18[111:96];
    assign signal_select_653 = signal_inst_19[111:96];
    assign signal_select_654 = signal_inst_20[111:96];
    assign signal_select_655 = signal_inst_21[111:96];
    assign signal_select_656 = signal_inst_22[111:96];
    assign signal_select_657 = signal_inst_28[111:96];
    assign signal_select_658 = signal_inst_31[111:96];
    assign signal_select_659 = signal_inst_33[111:96];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_257 <= signal_select_659;
        1:
            signal_mux_257 <= signal_select_658;
        2:
            signal_mux_257 <= signal_select_657;
        3:
            signal_mux_257 <= signal_select_656;
        4:
            signal_mux_257 <= signal_select_655;
        5:
            signal_mux_257 <= signal_select_654;
        6:
            signal_mux_257 <= signal_select_653;
        default:
            signal_mux_257 <= signal_select_652;
        endcase
    end
    assign signal_select_660 = signal_inst_18[299:284];
    assign signal_select_661 = signal_inst_19[299:284];
    assign signal_select_662 = signal_inst_20[299:284];
    assign signal_select_663 = signal_inst_21[299:284];
    assign signal_select_664 = signal_inst_22[299:284];
    assign signal_select_665 = signal_inst_28[299:284];
    assign signal_select_666 = signal_inst_31[299:284];
    assign signal_select_667 = signal_inst_33[299:284];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_258 <= signal_select_667;
        1:
            signal_mux_258 <= signal_select_666;
        2:
            signal_mux_258 <= signal_select_665;
        3:
            signal_mux_258 <= signal_select_664;
        4:
            signal_mux_258 <= signal_select_663;
        5:
            signal_mux_258 <= signal_select_662;
        6:
            signal_mux_258 <= signal_select_661;
        default:
            signal_mux_258 <= signal_select_660;
        endcase
    end
    assign signal_select_668 = signal_inst_18[79:77];
    assign signal_select_669 = signal_inst_19[79:77];
    assign signal_select_670 = signal_inst_20[79:77];
    assign signal_select_671 = signal_inst_21[79:77];
    assign signal_select_672 = signal_inst_22[79:77];
    assign signal_select_673 = signal_inst_28[79:77];
    assign signal_select_674 = signal_inst_31[79:77];
    assign signal_select_675 = signal_inst_33[79:77];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_259 <= signal_select_675;
        1:
            signal_mux_259 <= signal_select_674;
        2:
            signal_mux_259 <= signal_select_673;
        3:
            signal_mux_259 <= signal_select_672;
        4:
            signal_mux_259 <= signal_select_671;
        5:
            signal_mux_259 <= signal_select_670;
        6:
            signal_mux_259 <= signal_select_669;
        default:
            signal_mux_259 <= signal_select_668;
        endcase
    end
    assign signal_select_676 = signal_inst_18[76:61];
    assign signal_select_677 = signal_inst_19[76:61];
    assign signal_select_678 = signal_inst_20[76:61];
    assign signal_select_679 = signal_inst_21[76:61];
    assign signal_select_680 = signal_inst_22[76:61];
    assign signal_select_681 = signal_inst_28[76:61];
    assign signal_select_682 = signal_inst_31[76:61];
    assign signal_select_683 = signal_inst_33[76:61];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_260 <= signal_select_683;
        1:
            signal_mux_260 <= signal_select_682;
        2:
            signal_mux_260 <= signal_select_681;
        3:
            signal_mux_260 <= signal_select_680;
        4:
            signal_mux_260 <= signal_select_679;
        5:
            signal_mux_260 <= signal_select_678;
        6:
            signal_mux_260 <= signal_select_677;
        default:
            signal_mux_260 <= signal_select_676;
        endcase
    end
    assign signal_select_684 = signal_inst_18[60:45];
    assign signal_select_685 = signal_inst_19[60:45];
    assign signal_select_686 = signal_inst_20[60:45];
    assign signal_select_687 = signal_inst_21[60:45];
    assign signal_select_688 = signal_inst_22[60:45];
    assign signal_select_689 = signal_inst_28[60:45];
    assign signal_select_690 = signal_inst_31[60:45];
    assign signal_select_691 = signal_inst_33[60:45];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_261 <= signal_select_691;
        1:
            signal_mux_261 <= signal_select_690;
        2:
            signal_mux_261 <= signal_select_689;
        3:
            signal_mux_261 <= signal_select_688;
        4:
            signal_mux_261 <= signal_select_687;
        5:
            signal_mux_261 <= signal_select_686;
        6:
            signal_mux_261 <= signal_select_685;
        default:
            signal_mux_261 <= signal_select_684;
        endcase
    end
    assign signal_select_692 = signal_inst_18[44:29];
    assign signal_select_693 = signal_inst_19[44:29];
    assign signal_select_694 = signal_inst_20[44:29];
    assign signal_select_695 = signal_inst_21[44:29];
    assign signal_select_696 = signal_inst_22[44:29];
    assign signal_select_697 = signal_inst_28[44:29];
    assign signal_select_698 = signal_inst_31[44:29];
    assign signal_select_699 = signal_inst_33[44:29];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_262 <= signal_select_699;
        1:
            signal_mux_262 <= signal_select_698;
        2:
            signal_mux_262 <= signal_select_697;
        3:
            signal_mux_262 <= signal_select_696;
        4:
            signal_mux_262 <= signal_select_695;
        5:
            signal_mux_262 <= signal_select_694;
        6:
            signal_mux_262 <= signal_select_693;
        default:
            signal_mux_262 <= signal_select_692;
        endcase
    end
    assign signal_select_700 = signal_inst_18[28:13];
    assign signal_select_701 = signal_inst_19[28:13];
    assign signal_select_702 = signal_inst_20[28:13];
    assign signal_select_703 = signal_inst_21[28:13];
    assign signal_select_704 = signal_inst_22[28:13];
    assign signal_select_705 = signal_inst_28[28:13];
    assign signal_select_706 = signal_inst_31[28:13];
    assign signal_select_707 = signal_inst_33[28:13];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_263 <= signal_select_707;
        1:
            signal_mux_263 <= signal_select_706;
        2:
            signal_mux_263 <= signal_select_705;
        3:
            signal_mux_263 <= signal_select_704;
        4:
            signal_mux_263 <= signal_select_703;
        5:
            signal_mux_263 <= signal_select_702;
        6:
            signal_mux_263 <= signal_select_701;
        default:
            signal_mux_263 <= signal_select_700;
        endcase
    end
    assign signal_select_708 = signal_inst_18[12:3];
    assign signal_select_709 = signal_inst_19[12:3];
    assign signal_select_710 = signal_inst_20[12:3];
    assign signal_select_711 = signal_inst_21[12:3];
    assign signal_select_712 = signal_inst_22[12:3];
    assign signal_select_713 = signal_inst_28[12:3];
    assign signal_select_714 = signal_inst_31[12:3];
    assign signal_select_715 = signal_inst_33[12:3];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_264 <= signal_select_715;
        1:
            signal_mux_264 <= signal_select_714;
        2:
            signal_mux_264 <= signal_select_713;
        3:
            signal_mux_264 <= signal_select_712;
        4:
            signal_mux_264 <= signal_select_711;
        5:
            signal_mux_264 <= signal_select_710;
        6:
            signal_mux_264 <= signal_select_709;
        default:
            signal_mux_264 <= signal_select_708;
        endcase
    end
    assign signal_select_716 = signal_inst_18[2:2];
    assign signal_select_717 = signal_inst_19[2:2];
    assign signal_select_718 = signal_inst_20[2:2];
    assign signal_select_719 = signal_inst_21[2:2];
    assign signal_select_720 = signal_inst_22[2:2];
    assign signal_select_721 = signal_inst_28[2:2];
    assign signal_select_722 = signal_inst_31[2:2];
    assign signal_select_723 = signal_inst_33[2:2];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_265 <= signal_select_723;
        1:
            signal_mux_265 <= signal_select_722;
        2:
            signal_mux_265 <= signal_select_721;
        3:
            signal_mux_265 <= signal_select_720;
        4:
            signal_mux_265 <= signal_select_719;
        5:
            signal_mux_265 <= signal_select_718;
        6:
            signal_mux_265 <= signal_select_717;
        default:
            signal_mux_265 <= signal_select_716;
        endcase
    end
    assign signal_select_724 = signal_inst_18[1:1];
    assign signal_select_725 = signal_inst_19[1:1];
    assign signal_select_726 = signal_inst_20[1:1];
    assign signal_select_727 = signal_inst_21[1:1];
    assign signal_select_728 = signal_inst_22[1:1];
    assign signal_select_729 = signal_inst_28[1:1];
    assign signal_select_730 = signal_inst_31[1:1];
    assign signal_select_731 = signal_inst_33[1:1];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_266 <= signal_select_731;
        1:
            signal_mux_266 <= signal_select_730;
        2:
            signal_mux_266 <= signal_select_729;
        3:
            signal_mux_266 <= signal_select_728;
        4:
            signal_mux_266 <= signal_select_727;
        5:
            signal_mux_266 <= signal_select_726;
        6:
            signal_mux_266 <= signal_select_725;
        default:
            signal_mux_266 <= signal_select_724;
        endcase
    end
    assign signal_select_732 = signal_wire_16[31:16];
    assign signal_select_733 = signal_wire_16[15:0];
    assign signal_mux_267 = signal_wire_18 ? signal_select_732 : signal_select_733;
    assign signal_eq_275 = signal_wire_21 == signal_const_18;
    assign signal_and_522 = signal_wire_24 & signal_eq_275;
    assign signal_eq_276 = signal_select_784 == signal_const_18;
    assign signal_and_523 = host_thread_base & signal_wire_58;
    assign signal_and_524 = signal_and_523 & signal_eq_276;
    assign signal_select_734 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_4 <= signal_const_268;
        else
            if (signal_and_524)
                signal_reg_4 <= signal_select_734;
    end
    assign signal_select_735 = signal_reg_4[6:4];
    assign signal_select_736 = signal_wire_59[9:0];
    assign signal_eq_277 = signal_select_784 == signal_const_18;
    assign signal_and_525 = signal_and_573 & signal_eq_277;
    assign signal_mux_268 = signal_and_525 ? signal_select_736 : signal_wire_25;
    assign signal_select_737 = signal_wire_59[15:15];
    assign signal_eq_278 = signal_select_784 == signal_const_18;
    assign signal_and_526 = signal_and_573 & signal_eq_278;
    assign signal_mux_269 = signal_and_526 ? signal_select_737 : signal_wire_26;
    assign signal_eq_279 = thread_changed == signal_const_18;
    assign signal_and_527 = thread_changes_thread & signal_eq_279;
    assign signal_eq_280 = signal_select_784 == signal_const_18;
    assign signal_and_528 = signal_and_573 & signal_eq_280;
    assign signal_or_204 = signal_and_528 | signal_and_527;
    assign signal_eq_281 = ex_thread == signal_const_18;
    assign signal_and_529 = ex_run & signal_eq_281;
    assign signal_cat_144 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_cat_145 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_7
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_145),
          .ticks_from_edge(signal_cat_144),
          .pin_in(pin_in),
          .execute(signal_and_529),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_204),
          .ctrl_run(signal_mux_269),
          .ctrl_pc(signal_mux_268),
          .clock_base(signal_select_735),
          .load(signal_and_522),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_267),
          .state$enabled(signal_inst_18[0:0]),
          .state$halted(signal_inst_18[1:1]),
          .state$fault(signal_inst_18[2:2]),
          .state$pc(signal_inst_18[12:3]),
          .state$regs_0(signal_inst_18[28:13]),
          .state$regs_1(signal_inst_18[44:29]),
          .state$regs_2(signal_inst_18[60:45]),
          .state$regs_3(signal_inst_18[76:61]),
          .state$clock(signal_inst_18[79:77]),
          .state$elapsed(signal_inst_18[95:80]),
          .state$target(signal_inst_18[111:96]),
          .state$armed(signal_inst_18[112:112]),
          .state$sealed(signal_inst_18[113:113]),
          .state$next_valid(signal_inst_18[114:114]),
          .state$next_dur(signal_inst_18[130:115]),
          .state$fresh(signal_inst_18[131:131]),
          .state$relaxed(signal_inst_18[132:132]),
          .state$overrun(signal_inst_18[133:133]),
          .state$ev(signal_inst_18[134:134]),
          .state$snapshot(signal_inst_18[150:135]),
          .state$staged$value(signal_inst_18[166:151]),
          .state$staged$mask(signal_inst_18[182:167]),
          .state$staged$oe(signal_inst_18[190:183]),
          .state$staged$oe_mask(signal_inst_18[198:191]),
          .state$staged$clock_valid(signal_inst_18[199:199]),
          .state$staged$clock(signal_inst_18[202:200]),
          .state$staged$restart(signal_inst_18[203:203]),
          .after_deadline$enabled(signal_inst_18[204:204]),
          .after_deadline$halted(signal_inst_18[205:205]),
          .after_deadline$fault(signal_inst_18[206:206]),
          .after_deadline$pc(signal_inst_18[216:207]),
          .after_deadline$regs_0(signal_inst_18[232:217]),
          .after_deadline$regs_1(signal_inst_18[248:233]),
          .after_deadline$regs_2(signal_inst_18[264:249]),
          .after_deadline$regs_3(signal_inst_18[280:265]),
          .after_deadline$clock(signal_inst_18[283:281]),
          .after_deadline$elapsed(signal_inst_18[299:284]),
          .after_deadline$target(signal_inst_18[315:300]),
          .after_deadline$armed(signal_inst_18[316:316]),
          .after_deadline$sealed(signal_inst_18[317:317]),
          .after_deadline$next_valid(signal_inst_18[318:318]),
          .after_deadline$next_dur(signal_inst_18[334:319]),
          .after_deadline$fresh(signal_inst_18[335:335]),
          .after_deadline$relaxed(signal_inst_18[336:336]),
          .after_deadline$overrun(signal_inst_18[337:337]),
          .after_deadline$ev(signal_inst_18[338:338]),
          .after_deadline$snapshot(signal_inst_18[354:339]),
          .after_deadline$staged$value(signal_inst_18[370:355]),
          .after_deadline$staged$mask(signal_inst_18[386:371]),
          .after_deadline$staged$oe(signal_inst_18[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_18[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_18[403:403]),
          .after_deadline$staged$clock(signal_inst_18[406:404]),
          .after_deadline$staged$restart(signal_inst_18[407:407]),
          .commit(signal_inst_18[408:408]),
          .deadline_now(signal_inst_18[409:409]) );
    assign signal_select_738 = signal_inst_18[0:0];
    assign signal_select_739 = signal_wire_16[31:16];
    assign signal_select_740 = signal_wire_16[15:0];
    assign signal_mux_270 = signal_wire_18 ? signal_select_739 : signal_select_740;
    assign signal_eq_282 = signal_wire_21 == signal_const_17;
    assign signal_and_530 = signal_wire_24 & signal_eq_282;
    assign signal_eq_283 = signal_select_784 == signal_const_17;
    assign signal_and_531 = host_thread_base & signal_wire_58;
    assign signal_and_532 = signal_and_531 & signal_eq_283;
    assign signal_select_741 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_5 <= signal_const_268;
        else
            if (signal_and_532)
                signal_reg_5 <= signal_select_741;
    end
    assign signal_select_742 = signal_reg_5[6:4];
    assign signal_select_743 = signal_wire_59[9:0];
    assign signal_eq_284 = signal_select_784 == signal_const_17;
    assign signal_and_533 = signal_and_573 & signal_eq_284;
    assign signal_mux_271 = signal_and_533 ? signal_select_743 : signal_wire_25;
    assign signal_select_744 = signal_wire_59[15:15];
    assign signal_eq_285 = signal_select_784 == signal_const_17;
    assign signal_and_534 = signal_and_573 & signal_eq_285;
    assign signal_mux_272 = signal_and_534 ? signal_select_744 : signal_wire_26;
    assign signal_eq_286 = thread_changed == signal_const_17;
    assign signal_and_535 = thread_changes_thread & signal_eq_286;
    assign signal_eq_287 = signal_select_784 == signal_const_17;
    assign signal_and_536 = signal_and_573 & signal_eq_287;
    assign signal_or_205 = signal_and_536 | signal_and_535;
    assign signal_eq_288 = ex_thread == signal_const_17;
    assign signal_and_537 = ex_run & signal_eq_288;
    assign signal_cat_146 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_cat_147 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_6
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_147),
          .ticks_from_edge(signal_cat_146),
          .pin_in(pin_in),
          .execute(signal_and_537),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_205),
          .ctrl_run(signal_mux_272),
          .ctrl_pc(signal_mux_271),
          .clock_base(signal_select_742),
          .load(signal_and_530),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_270),
          .state$enabled(signal_inst_19[0:0]),
          .state$halted(signal_inst_19[1:1]),
          .state$fault(signal_inst_19[2:2]),
          .state$pc(signal_inst_19[12:3]),
          .state$regs_0(signal_inst_19[28:13]),
          .state$regs_1(signal_inst_19[44:29]),
          .state$regs_2(signal_inst_19[60:45]),
          .state$regs_3(signal_inst_19[76:61]),
          .state$clock(signal_inst_19[79:77]),
          .state$elapsed(signal_inst_19[95:80]),
          .state$target(signal_inst_19[111:96]),
          .state$armed(signal_inst_19[112:112]),
          .state$sealed(signal_inst_19[113:113]),
          .state$next_valid(signal_inst_19[114:114]),
          .state$next_dur(signal_inst_19[130:115]),
          .state$fresh(signal_inst_19[131:131]),
          .state$relaxed(signal_inst_19[132:132]),
          .state$overrun(signal_inst_19[133:133]),
          .state$ev(signal_inst_19[134:134]),
          .state$snapshot(signal_inst_19[150:135]),
          .state$staged$value(signal_inst_19[166:151]),
          .state$staged$mask(signal_inst_19[182:167]),
          .state$staged$oe(signal_inst_19[190:183]),
          .state$staged$oe_mask(signal_inst_19[198:191]),
          .state$staged$clock_valid(signal_inst_19[199:199]),
          .state$staged$clock(signal_inst_19[202:200]),
          .state$staged$restart(signal_inst_19[203:203]),
          .after_deadline$enabled(signal_inst_19[204:204]),
          .after_deadline$halted(signal_inst_19[205:205]),
          .after_deadline$fault(signal_inst_19[206:206]),
          .after_deadline$pc(signal_inst_19[216:207]),
          .after_deadline$regs_0(signal_inst_19[232:217]),
          .after_deadline$regs_1(signal_inst_19[248:233]),
          .after_deadline$regs_2(signal_inst_19[264:249]),
          .after_deadline$regs_3(signal_inst_19[280:265]),
          .after_deadline$clock(signal_inst_19[283:281]),
          .after_deadline$elapsed(signal_inst_19[299:284]),
          .after_deadline$target(signal_inst_19[315:300]),
          .after_deadline$armed(signal_inst_19[316:316]),
          .after_deadline$sealed(signal_inst_19[317:317]),
          .after_deadline$next_valid(signal_inst_19[318:318]),
          .after_deadline$next_dur(signal_inst_19[334:319]),
          .after_deadline$fresh(signal_inst_19[335:335]),
          .after_deadline$relaxed(signal_inst_19[336:336]),
          .after_deadline$overrun(signal_inst_19[337:337]),
          .after_deadline$ev(signal_inst_19[338:338]),
          .after_deadline$snapshot(signal_inst_19[354:339]),
          .after_deadline$staged$value(signal_inst_19[370:355]),
          .after_deadline$staged$mask(signal_inst_19[386:371]),
          .after_deadline$staged$oe(signal_inst_19[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_19[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_19[403:403]),
          .after_deadline$staged$clock(signal_inst_19[406:404]),
          .after_deadline$staged$restart(signal_inst_19[407:407]),
          .commit(signal_inst_19[408:408]),
          .deadline_now(signal_inst_19[409:409]) );
    assign signal_select_745 = signal_inst_19[0:0];
    assign signal_select_746 = signal_wire_16[31:16];
    assign signal_select_747 = signal_wire_16[15:0];
    assign signal_mux_273 = signal_wire_18 ? signal_select_746 : signal_select_747;
    assign signal_eq_289 = signal_wire_21 == signal_const_16;
    assign signal_and_538 = signal_wire_24 & signal_eq_289;
    assign signal_eq_290 = signal_select_784 == signal_const_16;
    assign signal_and_539 = host_thread_base & signal_wire_58;
    assign signal_and_540 = signal_and_539 & signal_eq_290;
    assign signal_select_748 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_6 <= signal_const_268;
        else
            if (signal_and_540)
                signal_reg_6 <= signal_select_748;
    end
    assign signal_select_749 = signal_reg_6[6:4];
    assign signal_select_750 = signal_wire_59[9:0];
    assign signal_eq_291 = signal_select_784 == signal_const_16;
    assign signal_and_541 = signal_and_573 & signal_eq_291;
    assign signal_mux_274 = signal_and_541 ? signal_select_750 : signal_wire_25;
    assign signal_select_751 = signal_wire_59[15:15];
    assign signal_eq_292 = signal_select_784 == signal_const_16;
    assign signal_and_542 = signal_and_573 & signal_eq_292;
    assign signal_mux_275 = signal_and_542 ? signal_select_751 : signal_wire_26;
    assign signal_eq_293 = thread_changed == signal_const_16;
    assign signal_and_543 = thread_changes_thread & signal_eq_293;
    assign signal_eq_294 = signal_select_784 == signal_const_16;
    assign signal_and_544 = signal_and_573 & signal_eq_294;
    assign signal_or_206 = signal_and_544 | signal_and_543;
    assign signal_eq_295 = ex_thread == signal_const_16;
    assign signal_and_545 = ex_run & signal_eq_295;
    assign signal_cat_148 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_cat_149 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_5
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_149),
          .ticks_from_edge(signal_cat_148),
          .pin_in(pin_in),
          .execute(signal_and_545),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_206),
          .ctrl_run(signal_mux_275),
          .ctrl_pc(signal_mux_274),
          .clock_base(signal_select_749),
          .load(signal_and_538),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_273),
          .state$enabled(signal_inst_20[0:0]),
          .state$halted(signal_inst_20[1:1]),
          .state$fault(signal_inst_20[2:2]),
          .state$pc(signal_inst_20[12:3]),
          .state$regs_0(signal_inst_20[28:13]),
          .state$regs_1(signal_inst_20[44:29]),
          .state$regs_2(signal_inst_20[60:45]),
          .state$regs_3(signal_inst_20[76:61]),
          .state$clock(signal_inst_20[79:77]),
          .state$elapsed(signal_inst_20[95:80]),
          .state$target(signal_inst_20[111:96]),
          .state$armed(signal_inst_20[112:112]),
          .state$sealed(signal_inst_20[113:113]),
          .state$next_valid(signal_inst_20[114:114]),
          .state$next_dur(signal_inst_20[130:115]),
          .state$fresh(signal_inst_20[131:131]),
          .state$relaxed(signal_inst_20[132:132]),
          .state$overrun(signal_inst_20[133:133]),
          .state$ev(signal_inst_20[134:134]),
          .state$snapshot(signal_inst_20[150:135]),
          .state$staged$value(signal_inst_20[166:151]),
          .state$staged$mask(signal_inst_20[182:167]),
          .state$staged$oe(signal_inst_20[190:183]),
          .state$staged$oe_mask(signal_inst_20[198:191]),
          .state$staged$clock_valid(signal_inst_20[199:199]),
          .state$staged$clock(signal_inst_20[202:200]),
          .state$staged$restart(signal_inst_20[203:203]),
          .after_deadline$enabled(signal_inst_20[204:204]),
          .after_deadline$halted(signal_inst_20[205:205]),
          .after_deadline$fault(signal_inst_20[206:206]),
          .after_deadline$pc(signal_inst_20[216:207]),
          .after_deadline$regs_0(signal_inst_20[232:217]),
          .after_deadline$regs_1(signal_inst_20[248:233]),
          .after_deadline$regs_2(signal_inst_20[264:249]),
          .after_deadline$regs_3(signal_inst_20[280:265]),
          .after_deadline$clock(signal_inst_20[283:281]),
          .after_deadline$elapsed(signal_inst_20[299:284]),
          .after_deadline$target(signal_inst_20[315:300]),
          .after_deadline$armed(signal_inst_20[316:316]),
          .after_deadline$sealed(signal_inst_20[317:317]),
          .after_deadline$next_valid(signal_inst_20[318:318]),
          .after_deadline$next_dur(signal_inst_20[334:319]),
          .after_deadline$fresh(signal_inst_20[335:335]),
          .after_deadline$relaxed(signal_inst_20[336:336]),
          .after_deadline$overrun(signal_inst_20[337:337]),
          .after_deadline$ev(signal_inst_20[338:338]),
          .after_deadline$snapshot(signal_inst_20[354:339]),
          .after_deadline$staged$value(signal_inst_20[370:355]),
          .after_deadline$staged$mask(signal_inst_20[386:371]),
          .after_deadline$staged$oe(signal_inst_20[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_20[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_20[403:403]),
          .after_deadline$staged$clock(signal_inst_20[406:404]),
          .after_deadline$staged$restart(signal_inst_20[407:407]),
          .commit(signal_inst_20[408:408]),
          .deadline_now(signal_inst_20[409:409]) );
    assign signal_select_752 = signal_inst_20[0:0];
    assign signal_select_753 = signal_wire_16[31:16];
    assign signal_select_754 = signal_wire_16[15:0];
    assign signal_mux_276 = signal_wire_18 ? signal_select_753 : signal_select_754;
    assign signal_eq_296 = signal_wire_21 == signal_const_15;
    assign signal_and_546 = signal_wire_24 & signal_eq_296;
    assign signal_eq_297 = signal_select_784 == signal_const_15;
    assign signal_and_547 = host_thread_base & signal_wire_58;
    assign signal_and_548 = signal_and_547 & signal_eq_297;
    assign signal_select_755 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_7 <= signal_const_268;
        else
            if (signal_and_548)
                signal_reg_7 <= signal_select_755;
    end
    assign signal_select_756 = signal_reg_7[6:4];
    assign signal_select_757 = signal_wire_59[9:0];
    assign signal_eq_298 = signal_select_784 == signal_const_15;
    assign signal_and_549 = signal_and_573 & signal_eq_298;
    assign signal_mux_277 = signal_and_549 ? signal_select_757 : signal_wire_25;
    assign signal_select_758 = signal_wire_59[15:15];
    assign signal_eq_299 = signal_select_784 == signal_const_15;
    assign signal_and_550 = signal_and_573 & signal_eq_299;
    assign signal_mux_278 = signal_and_550 ? signal_select_758 : signal_wire_26;
    assign signal_eq_300 = thread_changed == signal_const_15;
    assign signal_and_551 = thread_changes_thread & signal_eq_300;
    assign signal_eq_301 = signal_select_784 == signal_const_15;
    assign signal_and_552 = signal_and_573 & signal_eq_301;
    assign signal_or_207 = signal_and_552 | signal_and_551;
    assign signal_eq_302 = ex_thread == signal_const_15;
    assign signal_and_553 = ex_run & signal_eq_302;
    assign signal_cat_150 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_cat_151 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_4
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_151),
          .ticks_from_edge(signal_cat_150),
          .pin_in(pin_in),
          .execute(signal_and_553),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_207),
          .ctrl_run(signal_mux_278),
          .ctrl_pc(signal_mux_277),
          .clock_base(signal_select_756),
          .load(signal_and_546),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_276),
          .state$enabled(signal_inst_21[0:0]),
          .state$halted(signal_inst_21[1:1]),
          .state$fault(signal_inst_21[2:2]),
          .state$pc(signal_inst_21[12:3]),
          .state$regs_0(signal_inst_21[28:13]),
          .state$regs_1(signal_inst_21[44:29]),
          .state$regs_2(signal_inst_21[60:45]),
          .state$regs_3(signal_inst_21[76:61]),
          .state$clock(signal_inst_21[79:77]),
          .state$elapsed(signal_inst_21[95:80]),
          .state$target(signal_inst_21[111:96]),
          .state$armed(signal_inst_21[112:112]),
          .state$sealed(signal_inst_21[113:113]),
          .state$next_valid(signal_inst_21[114:114]),
          .state$next_dur(signal_inst_21[130:115]),
          .state$fresh(signal_inst_21[131:131]),
          .state$relaxed(signal_inst_21[132:132]),
          .state$overrun(signal_inst_21[133:133]),
          .state$ev(signal_inst_21[134:134]),
          .state$snapshot(signal_inst_21[150:135]),
          .state$staged$value(signal_inst_21[166:151]),
          .state$staged$mask(signal_inst_21[182:167]),
          .state$staged$oe(signal_inst_21[190:183]),
          .state$staged$oe_mask(signal_inst_21[198:191]),
          .state$staged$clock_valid(signal_inst_21[199:199]),
          .state$staged$clock(signal_inst_21[202:200]),
          .state$staged$restart(signal_inst_21[203:203]),
          .after_deadline$enabled(signal_inst_21[204:204]),
          .after_deadline$halted(signal_inst_21[205:205]),
          .after_deadline$fault(signal_inst_21[206:206]),
          .after_deadline$pc(signal_inst_21[216:207]),
          .after_deadline$regs_0(signal_inst_21[232:217]),
          .after_deadline$regs_1(signal_inst_21[248:233]),
          .after_deadline$regs_2(signal_inst_21[264:249]),
          .after_deadline$regs_3(signal_inst_21[280:265]),
          .after_deadline$clock(signal_inst_21[283:281]),
          .after_deadline$elapsed(signal_inst_21[299:284]),
          .after_deadline$target(signal_inst_21[315:300]),
          .after_deadline$armed(signal_inst_21[316:316]),
          .after_deadline$sealed(signal_inst_21[317:317]),
          .after_deadline$next_valid(signal_inst_21[318:318]),
          .after_deadline$next_dur(signal_inst_21[334:319]),
          .after_deadline$fresh(signal_inst_21[335:335]),
          .after_deadline$relaxed(signal_inst_21[336:336]),
          .after_deadline$overrun(signal_inst_21[337:337]),
          .after_deadline$ev(signal_inst_21[338:338]),
          .after_deadline$snapshot(signal_inst_21[354:339]),
          .after_deadline$staged$value(signal_inst_21[370:355]),
          .after_deadline$staged$mask(signal_inst_21[386:371]),
          .after_deadline$staged$oe(signal_inst_21[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_21[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_21[403:403]),
          .after_deadline$staged$clock(signal_inst_21[406:404]),
          .after_deadline$staged$restart(signal_inst_21[407:407]),
          .commit(signal_inst_21[408:408]),
          .deadline_now(signal_inst_21[409:409]) );
    assign signal_select_759 = signal_inst_21[0:0];
    assign signal_select_760 = signal_wire_16[31:16];
    assign signal_select_761 = signal_wire_16[15:0];
    assign signal_mux_279 = signal_wire_18 ? signal_select_760 : signal_select_761;
    assign signal_eq_303 = signal_wire_21 == signal_const_14;
    assign signal_and_554 = signal_wire_24 & signal_eq_303;
    assign signal_eq_304 = signal_select_784 == signal_const_14;
    assign signal_and_555 = host_thread_base & signal_wire_58;
    assign signal_and_556 = signal_and_555 & signal_eq_304;
    assign signal_select_762 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_8 <= signal_const_268;
        else
            if (signal_and_556)
                signal_reg_8 <= signal_select_762;
    end
    assign signal_select_763 = signal_reg_8[6:4];
    assign signal_select_764 = signal_wire_59[9:0];
    assign signal_eq_305 = signal_select_784 == signal_const_14;
    assign signal_and_557 = signal_and_573 & signal_eq_305;
    assign signal_mux_280 = signal_and_557 ? signal_select_764 : signal_wire_25;
    assign signal_select_765 = signal_wire_59[15:15];
    assign signal_eq_306 = signal_select_784 == signal_const_14;
    assign signal_and_558 = signal_and_573 & signal_eq_306;
    assign signal_mux_281 = signal_and_558 ? signal_select_765 : signal_wire_26;
    assign signal_eq_307 = thread_changed == signal_const_14;
    assign signal_and_559 = thread_changes_thread & signal_eq_307;
    assign signal_eq_308 = signal_select_784 == signal_const_14;
    assign signal_and_560 = signal_and_573 & signal_eq_308;
    assign signal_or_208 = signal_and_560 | signal_and_559;
    assign signal_eq_309 = ex_thread == signal_const_14;
    assign signal_and_561 = ex_run & signal_eq_309;
    assign signal_cat_152 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_cat_153 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_3
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_153),
          .ticks_from_edge(signal_cat_152),
          .pin_in(pin_in),
          .execute(signal_and_561),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_208),
          .ctrl_run(signal_mux_281),
          .ctrl_pc(signal_mux_280),
          .clock_base(signal_select_763),
          .load(signal_and_554),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_279),
          .state$enabled(signal_inst_22[0:0]),
          .state$halted(signal_inst_22[1:1]),
          .state$fault(signal_inst_22[2:2]),
          .state$pc(signal_inst_22[12:3]),
          .state$regs_0(signal_inst_22[28:13]),
          .state$regs_1(signal_inst_22[44:29]),
          .state$regs_2(signal_inst_22[60:45]),
          .state$regs_3(signal_inst_22[76:61]),
          .state$clock(signal_inst_22[79:77]),
          .state$elapsed(signal_inst_22[95:80]),
          .state$target(signal_inst_22[111:96]),
          .state$armed(signal_inst_22[112:112]),
          .state$sealed(signal_inst_22[113:113]),
          .state$next_valid(signal_inst_22[114:114]),
          .state$next_dur(signal_inst_22[130:115]),
          .state$fresh(signal_inst_22[131:131]),
          .state$relaxed(signal_inst_22[132:132]),
          .state$overrun(signal_inst_22[133:133]),
          .state$ev(signal_inst_22[134:134]),
          .state$snapshot(signal_inst_22[150:135]),
          .state$staged$value(signal_inst_22[166:151]),
          .state$staged$mask(signal_inst_22[182:167]),
          .state$staged$oe(signal_inst_22[190:183]),
          .state$staged$oe_mask(signal_inst_22[198:191]),
          .state$staged$clock_valid(signal_inst_22[199:199]),
          .state$staged$clock(signal_inst_22[202:200]),
          .state$staged$restart(signal_inst_22[203:203]),
          .after_deadline$enabled(signal_inst_22[204:204]),
          .after_deadline$halted(signal_inst_22[205:205]),
          .after_deadline$fault(signal_inst_22[206:206]),
          .after_deadline$pc(signal_inst_22[216:207]),
          .after_deadline$regs_0(signal_inst_22[232:217]),
          .after_deadline$regs_1(signal_inst_22[248:233]),
          .after_deadline$regs_2(signal_inst_22[264:249]),
          .after_deadline$regs_3(signal_inst_22[280:265]),
          .after_deadline$clock(signal_inst_22[283:281]),
          .after_deadline$elapsed(signal_inst_22[299:284]),
          .after_deadline$target(signal_inst_22[315:300]),
          .after_deadline$armed(signal_inst_22[316:316]),
          .after_deadline$sealed(signal_inst_22[317:317]),
          .after_deadline$next_valid(signal_inst_22[318:318]),
          .after_deadline$next_dur(signal_inst_22[334:319]),
          .after_deadline$fresh(signal_inst_22[335:335]),
          .after_deadline$relaxed(signal_inst_22[336:336]),
          .after_deadline$overrun(signal_inst_22[337:337]),
          .after_deadline$ev(signal_inst_22[338:338]),
          .after_deadline$snapshot(signal_inst_22[354:339]),
          .after_deadline$staged$value(signal_inst_22[370:355]),
          .after_deadline$staged$mask(signal_inst_22[386:371]),
          .after_deadline$staged$oe(signal_inst_22[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_22[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_22[403:403]),
          .after_deadline$staged$clock(signal_inst_22[406:404]),
          .after_deadline$staged$restart(signal_inst_22[407:407]),
          .commit(signal_inst_22[408:408]),
          .deadline_now(signal_inst_22[409:409]) );
    assign signal_select_766 = signal_inst_22[0:0];
    assign signal_select_767 = signal_wire_16[31:16];
    assign signal_wire_16 = program_rdata;
    assign signal_select_768 = signal_wire_16[15:0];
    assign signal_select_769 = signal_inst_29[311:303];
    assign signal_wire_17 = signal_select_769;
    assign signal_select_770 = signal_wire_17[0:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_9 <= signal_const_28;
        else
            signal_reg_9 <= signal_select_770;
    end
    assign signal_wire_18 = signal_reg_9;
    assign signal_mux_282 = signal_wire_18 ? signal_select_767 : signal_select_768;
    assign signal_select_771 = signal_inst_29[313:312];
    assign signal_wire_19 = signal_select_771;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_10 <= signal_const;
        else
            signal_reg_10 <= signal_wire_19;
    end
    assign signal_wire_20 = signal_reg_10;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_11 <= signal_const_1;
        else
            signal_reg_11 <= ex_thread;
    end
    assign signal_wire_21 = signal_reg_11;
    assign signal_eq_310 = signal_wire_21 == signal_const_13;
    assign signal_eq_311 = signal_select_784 == ex_thread;
    assign signal_and_562 = signal_and_573 & signal_eq_311;
    assign signal_not_55 = ~ signal_and_562;
    assign signal_select_772 = signal_inst_29[302:302];
    assign signal_wire_22 = signal_select_772;
    assign signal_not_56 = ~ signal_wire_22;
    assign signal_const_360 = 2'b01;
    assign signal_select_773 = signal_wire_61[11:10];
    assign signal_eq_312 = signal_select_773 == signal_const_360;
    assign host_program = signal_wire_62 & signal_eq_312;
    assign signal_not_57 = ~ host_program;
    assign signal_select_774 = signal_inst_29[301:301];
    assign signal_wire_23 = signal_select_774;
    assign memory_select = ex_run & signal_wire_23;
    assign signal_and_563 = memory_select & signal_not_57;
    assign signal_and_564 = signal_and_563 & signal_not_56;
    assign signal_and_565 = signal_and_564 & signal_not_55;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_12 <= signal_const_28;
        else
            signal_reg_12 <= signal_and_565;
    end
    assign signal_wire_24 = signal_reg_12;
    assign signal_and_566 = signal_wire_24 & signal_eq_310;
    assign signal_eq_313 = signal_select_784 == signal_const_13;
    assign signal_const_362 = 9'b000100001;
    assign signal_select_775 = signal_wire_61[11:3];
    assign signal_eq_314 = signal_select_775 == signal_const_362;
    assign host_thread_base = signal_wire_62 & signal_eq_314;
    assign signal_and_567 = host_thread_base & signal_wire_58;
    assign signal_and_568 = signal_and_567 & signal_eq_313;
    assign signal_select_776 = signal_wire_59[6:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_13 <= signal_const_268;
        else
            if (signal_and_568)
                signal_reg_13 <= signal_select_776;
    end
    assign signal_select_777 = signal_reg_13[6:4];
    assign signal_select_778 = signal_wire_59[9:0];
    assign signal_select_779 = signal_inst_29[328:319];
    assign signal_wire_25 = signal_select_779;
    assign signal_eq_315 = signal_select_784 == signal_const_13;
    assign signal_and_569 = signal_and_573 & signal_eq_315;
    assign signal_mux_283 = signal_and_569 ? signal_select_778 : signal_wire_25;
    assign signal_select_780 = signal_wire_59[15:15];
    assign signal_select_781 = signal_inst_29[318:318];
    assign signal_wire_26 = signal_select_781;
    assign signal_eq_316 = signal_select_784 == signal_const_13;
    assign signal_and_570 = signal_and_573 & signal_eq_316;
    assign signal_mux_284 = signal_and_570 ? signal_select_780 : signal_wire_26;
    assign signal_select_782 = signal_inst_29[317:315];
    assign signal_wire_27 = signal_select_782;
    assign thread_changed = ex_thread + signal_wire_27;
    assign signal_eq_317 = thread_changed == signal_const_13;
    assign signal_select_783 = signal_inst_29[314:314];
    assign signal_wire_28 = signal_select_783;
    assign thread_changes_thread = ex_run & signal_wire_28;
    assign signal_and_571 = thread_changes_thread & signal_eq_317;
    assign signal_select_784 = signal_wire_61[2:0];
    assign signal_eq_318 = signal_select_784 == signal_const_13;
    assign signal_select_785 = signal_wire_59[13:13];
    assign signal_not_58 = ~ signal_select_785;
    assign signal_const_368 = 9'b000100000;
    assign signal_select_786 = signal_wire_61[11:3];
    assign signal_eq_319 = signal_select_786 == signal_const_368;
    assign host_thread_ctrl = signal_wire_62 & signal_eq_319;
    assign signal_and_572 = host_thread_ctrl & signal_wire_58;
    assign signal_and_573 = signal_and_572 & signal_not_58;
    assign signal_and_574 = signal_and_573 & signal_eq_318;
    assign signal_or_209 = signal_and_574 | signal_and_571;
    assign signal_select_787 = signal_inst_29[203:203];
    assign signal_wire_29 = signal_select_787;
    assign signal_select_788 = signal_inst_29[202:200];
    assign signal_wire_30 = signal_select_788;
    assign signal_select_789 = signal_inst_29[199:199];
    assign signal_wire_31 = signal_select_789;
    assign signal_select_790 = signal_inst_29[198:191];
    assign signal_wire_32 = signal_select_790;
    assign signal_select_791 = signal_inst_29[190:183];
    assign signal_wire_33 = signal_select_791;
    assign signal_select_792 = signal_inst_29[182:167];
    assign signal_wire_34 = signal_select_792;
    assign signal_select_793 = signal_inst_29[166:151];
    assign signal_wire_35 = signal_select_793;
    assign signal_select_794 = signal_inst_29[150:135];
    assign signal_wire_36 = signal_select_794;
    assign signal_select_795 = signal_inst_29[134:134];
    assign signal_wire_37 = signal_select_795;
    assign signal_select_796 = signal_inst_29[133:133];
    assign signal_wire_38 = signal_select_796;
    assign signal_select_797 = signal_inst_29[132:132];
    assign signal_wire_39 = signal_select_797;
    assign signal_select_798 = signal_inst_29[131:131];
    assign signal_wire_40 = signal_select_798;
    assign signal_select_799 = signal_inst_29[130:115];
    assign signal_wire_41 = signal_select_799;
    assign signal_select_800 = signal_inst_29[114:114];
    assign signal_wire_42 = signal_select_800;
    assign signal_select_801 = signal_inst_29[113:113];
    assign signal_wire_43 = signal_select_801;
    assign signal_select_802 = signal_inst_29[112:112];
    assign signal_wire_44 = signal_select_802;
    assign signal_select_803 = signal_inst_29[111:96];
    assign signal_wire_45 = signal_select_803;
    assign signal_select_804 = signal_inst_29[95:80];
    assign signal_wire_46 = signal_select_804;
    assign signal_select_805 = signal_inst_29[79:77];
    assign signal_wire_47 = signal_select_805;
    assign signal_select_806 = signal_inst_29[76:61];
    assign signal_wire_48 = signal_select_806;
    assign signal_select_807 = signal_inst_29[60:45];
    assign signal_wire_49 = signal_select_807;
    assign signal_select_808 = signal_inst_29[44:29];
    assign signal_wire_50 = signal_select_808;
    assign signal_select_809 = signal_inst_29[28:13];
    assign signal_wire_51 = signal_select_809;
    assign signal_select_810 = signal_inst_29[12:3];
    assign signal_wire_52 = signal_select_810;
    assign signal_select_811 = signal_inst_29[2:2];
    assign signal_wire_53 = signal_select_811;
    assign signal_select_812 = signal_inst_29[1:1];
    assign signal_wire_54 = signal_select_812;
    assign signal_select_813 = signal_inst_29[0:0];
    assign signal_wire_55 = signal_select_813;
    assign signal_eq_320 = ex_thread == signal_const_13;
    assign signal_and_575 = ex_run & signal_eq_320;
    assign signal_select_814 = signal_inst_34[1:1];
    assign signal_select_815 = signal_inst_23[1:1];
    assign signal_select_816 = signal_inst_24[1:1];
    assign signal_select_817 = signal_inst_25[1:1];
    assign signal_select_818 = signal_inst_26[1:1];
    assign signal_select_819 = signal_inst_27[1:1];
    assign signal_select_820 = signal_inst_30[1:1];
    assign signal_select_821 = signal_inst_32[1:1];
    assign signal_cat_154 = { signal_select_821,
                              signal_select_820,
                              signal_select_819,
                              signal_select_818,
                              signal_select_817,
                              signal_select_816,
                              signal_select_815,
                              signal_select_814 };
    assign signal_select_822 = signal_inst_34[0:0];
    assign signal_const_370 = 8'b00110001;
    assign signal_eq_321 = cfg_addr == signal_const_370;
    assign signal_and_576 = cfg_write & signal_eq_321;
    assign signal_select_823 = cfg_addr[1:0];
    assign signal_eq_322 = signal_select_838 == signal_const_12;
    assign signal_and_577 = cfg_write & signal_lt;
    assign signal_and_578 = signal_and_577 & signal_eq_322;
    assign signal_select_824 = signal_wire_63[1:1];
    clock_unit
        clock_1
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_824),
          .write(signal_and_578),
          .write_reg(signal_select_823),
          .write_out(signal_and_576),
          .write_data(cfg_wdata),
          .tick(signal_inst_23[0:0]),
          .tick_from_edge(signal_inst_23[1:1]),
          .state$limit(signal_inst_23[17:2]),
          .state$ctrl(signal_inst_23[33:18]),
          .state$phase(signal_inst_23[49:34]),
          .state$count(signal_inst_23[65:50]),
          .state$capture(signal_inst_23[81:66]),
          .state$out(signal_inst_23[86:82]),
          .state$level(signal_inst_23[87:87]) );
    assign signal_select_825 = signal_inst_23[0:0];
    assign signal_const_372 = 8'b00110010;
    assign signal_eq_323 = cfg_addr == signal_const_372;
    assign signal_and_579 = cfg_write & signal_eq_323;
    assign signal_select_826 = cfg_addr[1:0];
    assign signal_eq_324 = signal_select_838 == signal_const_13;
    assign signal_and_580 = cfg_write & signal_lt;
    assign signal_and_581 = signal_and_580 & signal_eq_324;
    assign signal_select_827 = signal_wire_63[2:2];
    clock_unit
        clock_2
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_827),
          .write(signal_and_581),
          .write_reg(signal_select_826),
          .write_out(signal_and_579),
          .write_data(cfg_wdata),
          .tick(signal_inst_24[0:0]),
          .tick_from_edge(signal_inst_24[1:1]),
          .state$limit(signal_inst_24[17:2]),
          .state$ctrl(signal_inst_24[33:18]),
          .state$phase(signal_inst_24[49:34]),
          .state$count(signal_inst_24[65:50]),
          .state$capture(signal_inst_24[81:66]),
          .state$out(signal_inst_24[86:82]),
          .state$level(signal_inst_24[87:87]) );
    assign signal_select_828 = signal_inst_24[0:0];
    assign signal_const_374 = 8'b00110011;
    assign signal_eq_325 = cfg_addr == signal_const_374;
    assign signal_and_582 = cfg_write & signal_eq_325;
    assign signal_select_829 = cfg_addr[1:0];
    assign signal_eq_326 = signal_select_838 == signal_const_14;
    assign signal_and_583 = cfg_write & signal_lt;
    assign signal_and_584 = signal_and_583 & signal_eq_326;
    assign signal_select_830 = signal_wire_63[3:3];
    clock_unit
        clock_3
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_830),
          .write(signal_and_584),
          .write_reg(signal_select_829),
          .write_out(signal_and_582),
          .write_data(cfg_wdata),
          .tick(signal_inst_25[0:0]),
          .tick_from_edge(signal_inst_25[1:1]),
          .state$limit(signal_inst_25[17:2]),
          .state$ctrl(signal_inst_25[33:18]),
          .state$phase(signal_inst_25[49:34]),
          .state$count(signal_inst_25[65:50]),
          .state$capture(signal_inst_25[81:66]),
          .state$out(signal_inst_25[86:82]),
          .state$level(signal_inst_25[87:87]) );
    assign signal_select_831 = signal_inst_25[0:0];
    assign signal_const_376 = 8'b00110100;
    assign signal_eq_327 = cfg_addr == signal_const_376;
    assign signal_and_585 = cfg_write & signal_eq_327;
    assign signal_select_832 = cfg_addr[1:0];
    assign signal_eq_328 = signal_select_838 == signal_const_15;
    assign signal_and_586 = cfg_write & signal_lt;
    assign signal_and_587 = signal_and_586 & signal_eq_328;
    assign signal_select_833 = signal_wire_63[4:4];
    clock_unit
        clock_4
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_833),
          .write(signal_and_587),
          .write_reg(signal_select_832),
          .write_out(signal_and_585),
          .write_data(cfg_wdata),
          .tick(signal_inst_26[0:0]),
          .tick_from_edge(signal_inst_26[1:1]),
          .state$limit(signal_inst_26[17:2]),
          .state$ctrl(signal_inst_26[33:18]),
          .state$phase(signal_inst_26[49:34]),
          .state$count(signal_inst_26[65:50]),
          .state$capture(signal_inst_26[81:66]),
          .state$out(signal_inst_26[86:82]),
          .state$level(signal_inst_26[87:87]) );
    assign signal_select_834 = signal_inst_26[0:0];
    assign signal_select_835 = signal_wire_59[15:0];
    assign signal_select_836 = signal_inst_29[282:267];
    assign signal_wire_56 = signal_select_836;
    assign cfg_wdata = host_cfg ? signal_select_835 : signal_wire_56;
    assign signal_const_378 = 8'b00110101;
    assign signal_eq_329 = cfg_addr == signal_const_378;
    assign signal_and_588 = cfg_write & signal_eq_329;
    assign signal_select_837 = cfg_addr[1:0];
    assign signal_select_838 = cfg_addr[4:2];
    assign signal_eq_330 = signal_select_838 == signal_const_16;
    assign signal_and_589 = cfg_write & signal_lt;
    assign signal_and_590 = signal_and_589 & signal_eq_330;
    assign signal_select_839 = signal_wire_63[5:5];
    clock_unit
        clock_5
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_839),
          .write(signal_and_590),
          .write_reg(signal_select_837),
          .write_out(signal_and_588),
          .write_data(cfg_wdata),
          .tick(signal_inst_27[0:0]),
          .tick_from_edge(signal_inst_27[1:1]),
          .state$limit(signal_inst_27[17:2]),
          .state$ctrl(signal_inst_27[33:18]),
          .state$phase(signal_inst_27[49:34]),
          .state$count(signal_inst_27[65:50]),
          .state$capture(signal_inst_27[81:66]),
          .state$out(signal_inst_27[86:82]),
          .state$level(signal_inst_27[87:87]) );
    assign signal_select_840 = signal_inst_27[0:0];
    assign signal_cat_155 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_2
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_155),
          .ticks_from_edge(signal_cat_154),
          .pin_in(pin_in),
          .execute(signal_and_575),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_209),
          .ctrl_run(signal_mux_284),
          .ctrl_pc(signal_mux_283),
          .clock_base(signal_select_777),
          .load(signal_and_566),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_282),
          .state$enabled(signal_inst_28[0:0]),
          .state$halted(signal_inst_28[1:1]),
          .state$fault(signal_inst_28[2:2]),
          .state$pc(signal_inst_28[12:3]),
          .state$regs_0(signal_inst_28[28:13]),
          .state$regs_1(signal_inst_28[44:29]),
          .state$regs_2(signal_inst_28[60:45]),
          .state$regs_3(signal_inst_28[76:61]),
          .state$clock(signal_inst_28[79:77]),
          .state$elapsed(signal_inst_28[95:80]),
          .state$target(signal_inst_28[111:96]),
          .state$armed(signal_inst_28[112:112]),
          .state$sealed(signal_inst_28[113:113]),
          .state$next_valid(signal_inst_28[114:114]),
          .state$next_dur(signal_inst_28[130:115]),
          .state$fresh(signal_inst_28[131:131]),
          .state$relaxed(signal_inst_28[132:132]),
          .state$overrun(signal_inst_28[133:133]),
          .state$ev(signal_inst_28[134:134]),
          .state$snapshot(signal_inst_28[150:135]),
          .state$staged$value(signal_inst_28[166:151]),
          .state$staged$mask(signal_inst_28[182:167]),
          .state$staged$oe(signal_inst_28[190:183]),
          .state$staged$oe_mask(signal_inst_28[198:191]),
          .state$staged$clock_valid(signal_inst_28[199:199]),
          .state$staged$clock(signal_inst_28[202:200]),
          .state$staged$restart(signal_inst_28[203:203]),
          .after_deadline$enabled(signal_inst_28[204:204]),
          .after_deadline$halted(signal_inst_28[205:205]),
          .after_deadline$fault(signal_inst_28[206:206]),
          .after_deadline$pc(signal_inst_28[216:207]),
          .after_deadline$regs_0(signal_inst_28[232:217]),
          .after_deadline$regs_1(signal_inst_28[248:233]),
          .after_deadline$regs_2(signal_inst_28[264:249]),
          .after_deadline$regs_3(signal_inst_28[280:265]),
          .after_deadline$clock(signal_inst_28[283:281]),
          .after_deadline$elapsed(signal_inst_28[299:284]),
          .after_deadline$target(signal_inst_28[315:300]),
          .after_deadline$armed(signal_inst_28[316:316]),
          .after_deadline$sealed(signal_inst_28[317:317]),
          .after_deadline$next_valid(signal_inst_28[318:318]),
          .after_deadline$next_dur(signal_inst_28[334:319]),
          .after_deadline$fresh(signal_inst_28[335:335]),
          .after_deadline$relaxed(signal_inst_28[336:336]),
          .after_deadline$overrun(signal_inst_28[337:337]),
          .after_deadline$ev(signal_inst_28[338:338]),
          .after_deadline$snapshot(signal_inst_28[354:339]),
          .after_deadline$staged$value(signal_inst_28[370:355]),
          .after_deadline$staged$mask(signal_inst_28[386:371]),
          .after_deadline$staged$oe(signal_inst_28[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_28[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_28[403:403]),
          .after_deadline$staged$clock(signal_inst_28[406:404]),
          .after_deadline$staged$restart(signal_inst_28[407:407]),
          .commit(signal_inst_28[408:408]),
          .deadline_now(signal_inst_28[409:409]) );
    assign signal_select_841 = signal_inst_28[0:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_14 <= signal_const_1;
        else
            signal_reg_14 <= fetch_thread;
    end
    assign ex_thread = signal_reg_14;
    always @* begin
        case (ex_thread)
        0:
            signal_mux_285 <= signal_select_846;
        1:
            signal_mux_285 <= signal_select_845;
        2:
            signal_mux_285 <= signal_select_841;
        3:
            signal_mux_285 <= signal_select_766;
        4:
            signal_mux_285 <= signal_select_759;
        5:
            signal_mux_285 <= signal_select_752;
        6:
            signal_mux_285 <= signal_select_745;
        default:
            signal_mux_285 <= signal_select_738;
        endcase
    end
    execute
        execute
        ( .th$enabled(signal_mux_285),
          .th$halted(signal_mux_266),
          .th$fault(signal_mux_265),
          .th$pc(signal_mux_264),
          .th$regs_0(signal_mux_263),
          .th$regs_1(signal_mux_262),
          .th$regs_2(signal_mux_261),
          .th$regs_3(signal_mux_260),
          .th$clock(signal_mux_259),
          .th$elapsed(signal_mux_258),
          .th$target(signal_mux_257),
          .th$armed(signal_mux_256),
          .th$sealed(signal_mux_255),
          .th$next_valid(signal_mux_254),
          .th$next_dur(signal_mux_253),
          .th$fresh(signal_mux_252),
          .th$relaxed(signal_mux_251),
          .th$overrun(signal_mux_250),
          .th$ev(signal_mux_249),
          .th$snapshot(signal_mux_248),
          .th$staged$value(signal_mux_247),
          .th$staged$mask(signal_mux_246),
          .th$staged$oe(signal_mux_245),
          .th$staged$oe_mask(signal_mux_244),
          .th$staged$clock_valid(signal_mux_243),
          .th$staged$clock(signal_mux_242),
          .th$staged$restart(signal_mux_241),
          .instr(signal_wire_16),
          .pin_in(pin_in),
          .pin_out(pin_out_0),
          .pin_oe(pin_oe_0),
          .open_drain(open_drain),
          .cfg_rdata(cfg_rdata),
          .cfg_busy(host_cfg),
          .program_busy(host_program),
          .deadline_now(signal_mux_179),
          .pin_base(signal_select_435),
          .clock_base(signal_select_432),
          .pull_data(signal_mux_177),
          .pull_empty(signal_mux_176),
          .push_full(signal_mux_175),
          .next$enabled(signal_inst_29[0:0]),
          .next$halted(signal_inst_29[1:1]),
          .next$fault(signal_inst_29[2:2]),
          .next$pc(signal_inst_29[12:3]),
          .next$regs_0(signal_inst_29[28:13]),
          .next$regs_1(signal_inst_29[44:29]),
          .next$regs_2(signal_inst_29[60:45]),
          .next$regs_3(signal_inst_29[76:61]),
          .next$clock(signal_inst_29[79:77]),
          .next$elapsed(signal_inst_29[95:80]),
          .next$target(signal_inst_29[111:96]),
          .next$armed(signal_inst_29[112:112]),
          .next$sealed(signal_inst_29[113:113]),
          .next$next_valid(signal_inst_29[114:114]),
          .next$next_dur(signal_inst_29[130:115]),
          .next$fresh(signal_inst_29[131:131]),
          .next$relaxed(signal_inst_29[132:132]),
          .next$overrun(signal_inst_29[133:133]),
          .next$ev(signal_inst_29[134:134]),
          .next$snapshot(signal_inst_29[150:135]),
          .next$staged$value(signal_inst_29[166:151]),
          .next$staged$mask(signal_inst_29[182:167]),
          .next$staged$oe(signal_inst_29[190:183]),
          .next$staged$oe_mask(signal_inst_29[198:191]),
          .next$staged$clock_valid(signal_inst_29[199:199]),
          .next$staged$clock(signal_inst_29[202:200]),
          .next$staged$restart(signal_inst_29[203:203]),
          .commit(signal_inst_29[204:204]),
          .committed$value(signal_inst_29[220:205]),
          .committed$mask(signal_inst_29[236:221]),
          .committed$oe(signal_inst_29[244:237]),
          .committed$oe_mask(signal_inst_29[252:245]),
          .committed$clock_valid(signal_inst_29[253:253]),
          .committed$clock(signal_inst_29[256:254]),
          .committed$restart(signal_inst_29[257:257]),
          .cfg_addr(signal_inst_29[265:258]),
          .cfg_write(signal_inst_29[266:266]),
          .cfg_wdata(signal_inst_29[282:267]),
          .push(signal_inst_29[283:283]),
          .push_data(signal_inst_29[299:284]),
          .pull(signal_inst_29[300:300]),
          .uses_memory(signal_inst_29[301:301]),
          .memory_store(signal_inst_29[302:302]),
          .memory_cell(signal_inst_29[311:303]),
          .memory_reg(signal_inst_29[313:312]),
          .thread_ctrl(signal_inst_29[314:314]),
          .thread_offset(signal_inst_29[317:315]),
          .thread_run(signal_inst_29[318:318]),
          .thread_pc(signal_inst_29[328:319]),
          .serial(signal_inst_29[329:329]),
          .serial_from_out(signal_inst_29[330:330]),
          .serial_bit(signal_inst_29[331:331]) );
    assign signal_select_842 = signal_inst_29[265:258];
    assign signal_wire_57 = signal_select_842;
    assign cfg_addr = host_cfg ? signal_select_395 : signal_wire_57;
    assign signal_lt = cfg_addr < signal_const_241;
    assign signal_and_591 = cfg_write & signal_lt;
    assign signal_and_592 = signal_and_591 & signal_eq_225;
    assign signal_select_843 = signal_wire_63[6:6];
    clock_unit
        clock_6
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_843),
          .write(signal_and_592),
          .write_reg(signal_select_394),
          .write_out(signal_and_378),
          .write_data(cfg_wdata),
          .tick(signal_inst_30[0:0]),
          .tick_from_edge(signal_inst_30[1:1]),
          .state$limit(signal_inst_30[17:2]),
          .state$ctrl(signal_inst_30[33:18]),
          .state$phase(signal_inst_30[49:34]),
          .state$count(signal_inst_30[65:50]),
          .state$capture(signal_inst_30[81:66]),
          .state$out(signal_inst_30[86:82]),
          .state$level(signal_inst_30[87:87]) );
    assign signal_select_844 = signal_inst_30[0:0];
    assign signal_cat_156 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_1
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_156),
          .ticks_from_edge(signal_cat_123),
          .pin_in(pin_in),
          .execute(signal_and_377),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_176),
          .ctrl_run(signal_mux_174),
          .ctrl_pc(signal_mux_173),
          .clock_base(signal_select_391),
          .load(signal_and_372),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_172),
          .state$enabled(signal_inst_31[0:0]),
          .state$halted(signal_inst_31[1:1]),
          .state$fault(signal_inst_31[2:2]),
          .state$pc(signal_inst_31[12:3]),
          .state$regs_0(signal_inst_31[28:13]),
          .state$regs_1(signal_inst_31[44:29]),
          .state$regs_2(signal_inst_31[60:45]),
          .state$regs_3(signal_inst_31[76:61]),
          .state$clock(signal_inst_31[79:77]),
          .state$elapsed(signal_inst_31[95:80]),
          .state$target(signal_inst_31[111:96]),
          .state$armed(signal_inst_31[112:112]),
          .state$sealed(signal_inst_31[113:113]),
          .state$next_valid(signal_inst_31[114:114]),
          .state$next_dur(signal_inst_31[130:115]),
          .state$fresh(signal_inst_31[131:131]),
          .state$relaxed(signal_inst_31[132:132]),
          .state$overrun(signal_inst_31[133:133]),
          .state$ev(signal_inst_31[134:134]),
          .state$snapshot(signal_inst_31[150:135]),
          .state$staged$value(signal_inst_31[166:151]),
          .state$staged$mask(signal_inst_31[182:167]),
          .state$staged$oe(signal_inst_31[190:183]),
          .state$staged$oe_mask(signal_inst_31[198:191]),
          .state$staged$clock_valid(signal_inst_31[199:199]),
          .state$staged$clock(signal_inst_31[202:200]),
          .state$staged$restart(signal_inst_31[203:203]),
          .after_deadline$enabled(signal_inst_31[204:204]),
          .after_deadline$halted(signal_inst_31[205:205]),
          .after_deadline$fault(signal_inst_31[206:206]),
          .after_deadline$pc(signal_inst_31[216:207]),
          .after_deadline$regs_0(signal_inst_31[232:217]),
          .after_deadline$regs_1(signal_inst_31[248:233]),
          .after_deadline$regs_2(signal_inst_31[264:249]),
          .after_deadline$regs_3(signal_inst_31[280:265]),
          .after_deadline$clock(signal_inst_31[283:281]),
          .after_deadline$elapsed(signal_inst_31[299:284]),
          .after_deadline$target(signal_inst_31[315:300]),
          .after_deadline$armed(signal_inst_31[316:316]),
          .after_deadline$sealed(signal_inst_31[317:317]),
          .after_deadline$next_valid(signal_inst_31[318:318]),
          .after_deadline$next_dur(signal_inst_31[334:319]),
          .after_deadline$fresh(signal_inst_31[335:335]),
          .after_deadline$relaxed(signal_inst_31[336:336]),
          .after_deadline$overrun(signal_inst_31[337:337]),
          .after_deadline$ev(signal_inst_31[338:338]),
          .after_deadline$snapshot(signal_inst_31[354:339]),
          .after_deadline$staged$value(signal_inst_31[370:355]),
          .after_deadline$staged$mask(signal_inst_31[386:371]),
          .after_deadline$staged$oe(signal_inst_31[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_31[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_31[403:403]),
          .after_deadline$staged$clock(signal_inst_31[406:404]),
          .after_deadline$staged$restart(signal_inst_31[407:407]),
          .commit(signal_inst_31[408:408]),
          .deadline_now(signal_inst_31[409:409]) );
    assign signal_select_845 = signal_inst_31[0:0];
    assign signal_select_846 = signal_inst_33[0:0];
    assign signal_select_847 = signal_wire_61[3:0];
    assign signal_eq_331 = signal_select_847 == signal_const_149;
    assign signal_and_593 = host_slot & signal_wire_58;
    assign signal_and_594 = signal_and_593 & signal_eq_331;
    assign signal_select_848 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_15 <= signal_const_18;
        else
            if (signal_and_594)
                signal_reg_15 <= signal_select_848;
    end
    assign signal_select_849 = signal_wire_61[3:0];
    assign signal_eq_332 = signal_select_849 == signal_const_141;
    assign signal_and_595 = host_slot & signal_wire_58;
    assign signal_and_596 = signal_and_595 & signal_eq_332;
    assign signal_select_850 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_16 <= signal_const_17;
        else
            if (signal_and_596)
                signal_reg_16 <= signal_select_850;
    end
    assign signal_select_851 = signal_wire_61[3:0];
    assign signal_eq_333 = signal_select_851 == signal_const_133;
    assign signal_and_597 = host_slot & signal_wire_58;
    assign signal_and_598 = signal_and_597 & signal_eq_333;
    assign signal_select_852 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_17 <= signal_const_16;
        else
            if (signal_and_598)
                signal_reg_17 <= signal_select_852;
    end
    assign signal_select_853 = signal_wire_61[3:0];
    assign signal_eq_334 = signal_select_853 == signal_const_125;
    assign signal_and_599 = host_slot & signal_wire_58;
    assign signal_and_600 = signal_and_599 & signal_eq_334;
    assign signal_select_854 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_18 <= signal_const_15;
        else
            if (signal_and_600)
                signal_reg_18 <= signal_select_854;
    end
    assign signal_select_855 = signal_wire_61[3:0];
    assign signal_eq_335 = signal_select_855 == signal_const_117;
    assign signal_and_601 = host_slot & signal_wire_58;
    assign signal_and_602 = signal_and_601 & signal_eq_335;
    assign signal_select_856 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_19 <= signal_const_14;
        else
            if (signal_and_602)
                signal_reg_19 <= signal_select_856;
    end
    assign signal_select_857 = signal_wire_61[3:0];
    assign signal_eq_336 = signal_select_857 == signal_const_109;
    assign signal_and_603 = host_slot & signal_wire_58;
    assign signal_and_604 = signal_and_603 & signal_eq_336;
    assign signal_select_858 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_20 <= signal_const_13;
        else
            if (signal_and_604)
                signal_reg_20 <= signal_select_858;
    end
    assign signal_select_859 = signal_wire_61[3:0];
    assign signal_eq_337 = signal_select_859 == signal_const_101;
    assign signal_and_605 = host_slot & signal_wire_58;
    assign signal_and_606 = signal_and_605 & signal_eq_337;
    assign signal_select_860 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_21 <= signal_const_12;
        else
            if (signal_and_606)
                signal_reg_21 <= signal_select_860;
    end
    assign signal_select_861 = signal_wire_61[3:0];
    assign signal_eq_338 = signal_select_861 == signal_const_93;
    assign signal_and_607 = host_slot & signal_wire_58;
    assign signal_and_608 = signal_and_607 & signal_eq_338;
    assign signal_select_862 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_22 <= signal_const_1;
        else
            if (signal_and_608)
                signal_reg_22 <= signal_select_862;
    end
    assign signal_select_863 = signal_wire_61[3:0];
    assign signal_eq_339 = signal_select_863 == signal_const_85;
    assign signal_and_609 = host_slot & signal_wire_58;
    assign signal_and_610 = signal_and_609 & signal_eq_339;
    assign signal_select_864 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_23 <= signal_const_18;
        else
            if (signal_and_610)
                signal_reg_23 <= signal_select_864;
    end
    assign signal_select_865 = signal_wire_61[3:0];
    assign signal_eq_340 = signal_select_865 == signal_const_77;
    assign signal_and_611 = host_slot & signal_wire_58;
    assign signal_and_612 = signal_and_611 & signal_eq_340;
    assign signal_select_866 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_24 <= signal_const_17;
        else
            if (signal_and_612)
                signal_reg_24 <= signal_select_866;
    end
    assign signal_select_867 = signal_wire_61[3:0];
    assign signal_eq_341 = signal_select_867 == signal_const_69;
    assign signal_and_613 = host_slot & signal_wire_58;
    assign signal_and_614 = signal_and_613 & signal_eq_341;
    assign signal_select_868 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_25 <= signal_const_16;
        else
            if (signal_and_614)
                signal_reg_25 <= signal_select_868;
    end
    assign signal_select_869 = signal_wire_61[3:0];
    assign signal_eq_342 = signal_select_869 == signal_const_61;
    assign signal_and_615 = host_slot & signal_wire_58;
    assign signal_and_616 = signal_and_615 & signal_eq_342;
    assign signal_select_870 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_26 <= signal_const_15;
        else
            if (signal_and_616)
                signal_reg_26 <= signal_select_870;
    end
    assign signal_select_871 = signal_wire_61[3:0];
    assign signal_eq_343 = signal_select_871 == signal_const_53;
    assign signal_and_617 = host_slot & signal_wire_58;
    assign signal_and_618 = signal_and_617 & signal_eq_343;
    assign signal_select_872 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_27 <= signal_const_14;
        else
            if (signal_and_618)
                signal_reg_27 <= signal_select_872;
    end
    assign signal_select_873 = signal_wire_61[3:0];
    assign signal_eq_344 = signal_select_873 == signal_const_45;
    assign signal_and_619 = host_slot & signal_wire_58;
    assign signal_and_620 = signal_and_619 & signal_eq_344;
    assign signal_select_874 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_28 <= signal_const_13;
        else
            if (signal_and_620)
                signal_reg_28 <= signal_select_874;
    end
    assign signal_select_875 = signal_wire_61[3:0];
    assign signal_eq_345 = signal_select_875 == signal_const_37;
    assign signal_and_621 = host_slot & signal_wire_58;
    assign signal_and_622 = signal_and_621 & signal_eq_345;
    assign signal_select_876 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_29 <= signal_const_12;
        else
            if (signal_and_622)
                signal_reg_29 <= signal_select_876;
    end
    assign signal_select_877 = signal_wire_61[3:0];
    assign signal_eq_346 = signal_select_877 == signal_const_29;
    assign signal_wire_58 = host$write;
    assign signal_const_412 = 8'b00010010;
    assign signal_select_878 = signal_wire_61[11:4];
    assign signal_eq_347 = signal_select_878 == signal_const_412;
    assign host_slot = signal_wire_62 & signal_eq_347;
    assign signal_and_623 = host_slot & signal_wire_58;
    assign signal_and_624 = signal_and_623 & signal_eq_346;
    assign signal_wire_59 = host$wdata;
    assign signal_select_879 = signal_wire_59[2:0];
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_30 <= signal_const_1;
        else
            if (signal_and_624)
                signal_reg_30 <= signal_select_879;
    end
    assign signal_add = slot + signal_const_37;
    assign signal_wire_60 = signal_add;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            slot <= signal_const_29;
        else
            slot <= signal_wire_60;
    end
    always @* begin
        case (slot)
        0:
            fetch_thread <= signal_reg_30;
        1:
            fetch_thread <= signal_reg_29;
        2:
            fetch_thread <= signal_reg_28;
        3:
            fetch_thread <= signal_reg_27;
        4:
            fetch_thread <= signal_reg_26;
        5:
            fetch_thread <= signal_reg_25;
        6:
            fetch_thread <= signal_reg_24;
        7:
            fetch_thread <= signal_reg_23;
        8:
            fetch_thread <= signal_reg_22;
        9:
            fetch_thread <= signal_reg_21;
        10:
            fetch_thread <= signal_reg_20;
        11:
            fetch_thread <= signal_reg_19;
        12:
            fetch_thread <= signal_reg_18;
        13:
            fetch_thread <= signal_reg_17;
        14:
            fetch_thread <= signal_reg_16;
        default:
            fetch_thread <= signal_reg_15;
        endcase
    end
    always @* begin
        case (fetch_thread)
        0:
            signal_mux_286 <= signal_select_846;
        1:
            signal_mux_286 <= signal_select_845;
        2:
            signal_mux_286 <= signal_select_841;
        3:
            signal_mux_286 <= signal_select_766;
        4:
            signal_mux_286 <= signal_select_759;
        5:
            signal_mux_286 <= signal_select_752;
        6:
            signal_mux_286 <= signal_select_745;
        default:
            signal_mux_286 <= signal_select_738;
        endcase
    end
    assign signal_and_625 = signal_mux_286 & signal_not_28;
    assign signal_and_626 = signal_and_625 & signal_not_27;
    assign signal_and_627 = signal_and_626 & signal_not_26;
    assign signal_and_628 = signal_and_627 & signal_not_25;
    assign signal_and_629 = signal_and_628 & signal_not_24;
    assign fetch = signal_and_629 & signal_not_23;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            signal_reg_31 <= signal_const_28;
        else
            signal_reg_31 <= fetch;
    end
    assign ex_valid = signal_reg_31;
    assign signal_and_630 = ex_valid & signal_mux_285;
    assign signal_and_631 = signal_and_630 & signal_not_22;
    assign signal_and_632 = signal_and_631 & signal_not_21;
    assign ex_run = signal_and_632;
    assign signal_and_633 = ex_run & signal_wire_4;
    assign signal_wire_61 = host$addr;
    assign signal_select_880 = signal_wire_61[11:8];
    assign signal_eq_348 = signal_select_880 == signal_const_29;
    assign signal_wire_62 = host$valid;
    assign host_cfg = signal_wire_62 & signal_eq_348;
    assign cfg_write = host_cfg ? signal_wire_58 : signal_and_633;
    assign signal_and_634 = cfg_write & signal_lt;
    assign signal_and_635 = signal_and_634 & signal_eq_214;
    assign signal_select_881 = signal_wire_63[7:7];
    clock_unit
        clock_7
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_881),
          .write(signal_and_635),
          .write_reg(signal_select_387),
          .write_out(signal_and_368),
          .write_data(cfg_wdata),
          .tick(signal_inst_32[0:0]),
          .tick_from_edge(signal_inst_32[1:1]),
          .state$limit(signal_inst_32[17:2]),
          .state$ctrl(signal_inst_32[33:18]),
          .state$phase(signal_inst_32[49:34]),
          .state$count(signal_inst_32[65:50]),
          .state$capture(signal_inst_32[81:66]),
          .state$out(signal_inst_32[86:82]),
          .state$level(signal_inst_32[87:87]) );
    assign signal_select_882 = signal_inst_32[0:0];
    assign signal_cat_157 = { signal_select_882,
                              signal_select_844,
                              signal_select_840,
                              signal_select_834,
                              signal_select_831,
                              signal_select_828,
                              signal_select_825,
                              signal_select_822 };
    thread_unit
        thread_0
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .ticks(signal_cat_157),
          .ticks_from_edge(signal_cat_122),
          .pin_in(pin_in),
          .execute(signal_and_367),
          .executed$enabled(signal_wire_55),
          .executed$halted(signal_wire_54),
          .executed$fault(signal_wire_53),
          .executed$pc(signal_wire_52),
          .executed$regs_0(signal_wire_51),
          .executed$regs_1(signal_wire_50),
          .executed$regs_2(signal_wire_49),
          .executed$regs_3(signal_wire_48),
          .executed$clock(signal_wire_47),
          .executed$elapsed(signal_wire_46),
          .executed$target(signal_wire_45),
          .executed$armed(signal_wire_44),
          .executed$sealed(signal_wire_43),
          .executed$next_valid(signal_wire_42),
          .executed$next_dur(signal_wire_41),
          .executed$fresh(signal_wire_40),
          .executed$relaxed(signal_wire_39),
          .executed$overrun(signal_wire_38),
          .executed$ev(signal_wire_37),
          .executed$snapshot(signal_wire_36),
          .executed$staged$value(signal_wire_35),
          .executed$staged$mask(signal_wire_34),
          .executed$staged$oe(signal_wire_33),
          .executed$staged$oe_mask(signal_wire_32),
          .executed$staged$clock_valid(signal_wire_31),
          .executed$staged$clock(signal_wire_30),
          .executed$staged$restart(signal_wire_29),
          .ctrl_write(signal_or_175),
          .ctrl_run(signal_mux_170),
          .ctrl_pc(signal_mux_169),
          .clock_base(signal_select_384),
          .load(signal_and_362),
          .load_reg(signal_wire_20),
          .load_data(signal_mux_168),
          .state$enabled(signal_inst_33[0:0]),
          .state$halted(signal_inst_33[1:1]),
          .state$fault(signal_inst_33[2:2]),
          .state$pc(signal_inst_33[12:3]),
          .state$regs_0(signal_inst_33[28:13]),
          .state$regs_1(signal_inst_33[44:29]),
          .state$regs_2(signal_inst_33[60:45]),
          .state$regs_3(signal_inst_33[76:61]),
          .state$clock(signal_inst_33[79:77]),
          .state$elapsed(signal_inst_33[95:80]),
          .state$target(signal_inst_33[111:96]),
          .state$armed(signal_inst_33[112:112]),
          .state$sealed(signal_inst_33[113:113]),
          .state$next_valid(signal_inst_33[114:114]),
          .state$next_dur(signal_inst_33[130:115]),
          .state$fresh(signal_inst_33[131:131]),
          .state$relaxed(signal_inst_33[132:132]),
          .state$overrun(signal_inst_33[133:133]),
          .state$ev(signal_inst_33[134:134]),
          .state$snapshot(signal_inst_33[150:135]),
          .state$staged$value(signal_inst_33[166:151]),
          .state$staged$mask(signal_inst_33[182:167]),
          .state$staged$oe(signal_inst_33[190:183]),
          .state$staged$oe_mask(signal_inst_33[198:191]),
          .state$staged$clock_valid(signal_inst_33[199:199]),
          .state$staged$clock(signal_inst_33[202:200]),
          .state$staged$restart(signal_inst_33[203:203]),
          .after_deadline$enabled(signal_inst_33[204:204]),
          .after_deadline$halted(signal_inst_33[205:205]),
          .after_deadline$fault(signal_inst_33[206:206]),
          .after_deadline$pc(signal_inst_33[216:207]),
          .after_deadline$regs_0(signal_inst_33[232:217]),
          .after_deadline$regs_1(signal_inst_33[248:233]),
          .after_deadline$regs_2(signal_inst_33[264:249]),
          .after_deadline$regs_3(signal_inst_33[280:265]),
          .after_deadline$clock(signal_inst_33[283:281]),
          .after_deadline$elapsed(signal_inst_33[299:284]),
          .after_deadline$target(signal_inst_33[315:300]),
          .after_deadline$armed(signal_inst_33[316:316]),
          .after_deadline$sealed(signal_inst_33[317:317]),
          .after_deadline$next_valid(signal_inst_33[318:318]),
          .after_deadline$next_dur(signal_inst_33[334:319]),
          .after_deadline$fresh(signal_inst_33[335:335]),
          .after_deadline$relaxed(signal_inst_33[336:336]),
          .after_deadline$overrun(signal_inst_33[337:337]),
          .after_deadline$ev(signal_inst_33[338:338]),
          .after_deadline$snapshot(signal_inst_33[354:339]),
          .after_deadline$staged$value(signal_inst_33[370:355]),
          .after_deadline$staged$mask(signal_inst_33[386:371]),
          .after_deadline$staged$oe(signal_inst_33[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_33[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_33[403:403]),
          .after_deadline$staged$clock(signal_inst_33[406:404]),
          .after_deadline$staged$restart(signal_inst_33[407:407]),
          .commit(signal_inst_33[408:408]),
          .deadline_now(signal_inst_33[409:409]) );
    assign signal_select_883 = signal_inst_33[408:408];
    assign signal_or_210 = signal_select_883 | signal_and_361;
    assign signal_and_636 = signal_or_210 & signal_mux_167;
    assign signal_and_637 = signal_and_636 & signal_mux_166;
    assign signal_and_638 = signal_and_637 & signal_eq_205;
    assign signal_or_211 = signal_and_638 | signal_and_359;
    assign signal_or_212 = signal_or_211 | signal_and_356;
    assign signal_or_213 = signal_or_212 | signal_and_353;
    assign signal_or_214 = signal_or_213 | signal_and_350;
    assign signal_or_215 = signal_or_214 | signal_and_347;
    assign signal_or_216 = signal_or_215 | signal_and_344;
    assign signal_or_217 = signal_or_216 | signal_and_341;
    assign signal_cat_158 = { signal_or_217,
                              signal_or_174,
                              signal_or_167,
                              signal_or_160,
                              signal_or_153,
                              signal_or_146,
                              signal_or_139,
                              signal_or_132 };
    assign signal_wire_63 = signal_cat_158;
    assign signal_select_884 = signal_wire_63[0:0];
    assign signal_not_59 = ~ pin_in;
    assign signal_and_639 = signal_not_59 & prev_in;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            prev_in <= signal_const_22;
        else
            prev_in <= pin_in;
    end
    assign signal_not_60 = ~ prev_in;
    assign signal_and_640 = pin_in & signal_not_60;
    assign signal_wire_64 = pins;
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            sync0 <= signal_const_22;
        else
            sync0 <= signal_wire_64;
    end
    always @(posedge signal_wire_66 or posedge signal_wire_65) begin
        if (signal_wire_65)
            pin_in <= signal_const_22;
        else
            pin_in <= sync0;
    end
    assign signal_wire_65 = reset;
    assign signal_wire_66 = clock;
    clock_unit
        clock_0
        ( .clock(signal_wire_66),
          .reset(signal_wire_65),
          .pin_in(pin_in),
          .rise(signal_and_640),
          .fall(signal_and_639),
          .restart(signal_select_884),
          .write(signal_and_170),
          .write_reg(signal_select_378),
          .write_out(signal_and_168),
          .write_data(cfg_wdata),
          .tick(signal_inst_34[0:0]),
          .tick_from_edge(signal_inst_34[1:1]),
          .state$limit(signal_inst_34[17:2]),
          .state$ctrl(signal_inst_34[33:18]),
          .state$phase(signal_inst_34[49:34]),
          .state$count(signal_inst_34[65:50]),
          .state$capture(signal_inst_34[81:66]),
          .state$out(signal_inst_34[86:82]),
          .state$level(signal_inst_34[87:87]) );
    assign signal_select_885 = signal_inst_34[86:82];
    assign signal_select_886 = signal_select_885[4:4];
    assign signal_and_641 = signal_select_886 & signal_eq_139;
    assign signal_or_218 = signal_and_641 | signal_and_167;
    assign signal_or_219 = signal_or_218 | signal_or_125;
    assign signal_or_220 = signal_or_219 | signal_or_124;
    assign signal_mux_287 = signal_or_220 ? signal_mux_143 : signal_select_362;
    assign signal_cat_159 = { signal_mux_287,
                              signal_mux_136,
                              signal_mux_128,
                              signal_mux_120,
                              signal_mux_112,
                              signal_mux_104,
                              signal_mux_96,
                              signal_mux_88,
                              signal_mux_80,
                              signal_mux_72,
                              signal_mux_64,
                              signal_mux_56,
                              signal_mux_48,
                              signal_mux_40,
                              signal_mux_32,
                              signal_mux_24 };
    assign pin_out = signal_cat_159;
    assign pin_oe = signal_cat_121;
    assign host_rdata = signal_mux_16;
    assign program$addr = signal_mux_8;
    assign program$write = signal_mux_5;
    assign program$wdata = signal_mux_3;
    assign state$sync0 = sync0;
    assign state$pin_in = pin_in;
    assign state$prev_in = prev_in;
    assign state$pin_out = pin_out_0;
    assign state$pin_oe = pin_oe_0;
    assign state$open_drain = open_drain;
    assign state$slot = slot;
    assign state$slot_table_0 = signal_reg_30;
    assign state$slot_table_1 = signal_reg_29;
    assign state$slot_table_2 = signal_reg_28;
    assign state$slot_table_3 = signal_reg_27;
    assign state$slot_table_4 = signal_reg_26;
    assign state$slot_table_5 = signal_reg_25;
    assign state$slot_table_6 = signal_reg_24;
    assign state$slot_table_7 = signal_reg_23;
    assign state$slot_table_8 = signal_reg_22;
    assign state$slot_table_9 = signal_reg_21;
    assign state$slot_table_10 = signal_reg_20;
    assign state$slot_table_11 = signal_reg_19;
    assign state$slot_table_12 = signal_reg_18;
    assign state$slot_table_13 = signal_reg_17;
    assign state$slot_table_14 = signal_reg_16;
    assign state$slot_table_15 = signal_reg_15;
    assign state$ex_valid = ex_valid;
    assign state$ex_thread = ex_thread;
    assign state$ex_instr = signal_mux_2;
    assign state$clocks$limit_0 = signal_select_475;
    assign state$clocks$ctrl_0 = signal_select_474;
    assign state$clocks$phase_0 = signal_select_473;
    assign state$clocks$count_0 = signal_select_47;
    assign state$clocks$capture_0 = signal_select_472;
    assign state$clocks$out_0 = signal_select_885;
    assign state$clocks$level_0 = signal_select_505;
    assign state$clocks$limit_1 = signal_select_471;
    assign state$clocks$ctrl_1 = signal_select_470;
    assign state$clocks$phase_1 = signal_select_469;
    assign state$clocks$count_1 = signal_select_46;
    assign state$clocks$capture_1 = signal_select_468;
    assign state$clocks$out_1 = signal_select_503;
    assign state$clocks$level_1 = signal_select_504;
    assign state$clocks$limit_2 = signal_select_467;
    assign state$clocks$ctrl_2 = signal_select_466;
    assign state$clocks$phase_2 = signal_select_465;
    assign state$clocks$count_2 = signal_select_45;
    assign state$clocks$capture_2 = signal_select_464;
    assign state$clocks$out_2 = signal_select_501;
    assign state$clocks$level_2 = signal_select_502;
    assign state$clocks$limit_3 = signal_select_463;
    assign state$clocks$ctrl_3 = signal_select_462;
    assign state$clocks$phase_3 = signal_select_461;
    assign state$clocks$count_3 = signal_select_44;
    assign state$clocks$capture_3 = signal_select_460;
    assign state$clocks$out_3 = signal_select_499;
    assign state$clocks$level_3 = signal_select_500;
    assign state$clocks$limit_4 = signal_select_459;
    assign state$clocks$ctrl_4 = signal_select_458;
    assign state$clocks$phase_4 = signal_select_457;
    assign state$clocks$count_4 = signal_select_43;
    assign state$clocks$capture_4 = signal_select_456;
    assign state$clocks$out_4 = signal_select_497;
    assign state$clocks$level_4 = signal_select_498;
    assign state$clocks$limit_5 = signal_select_455;
    assign state$clocks$ctrl_5 = signal_select_454;
    assign state$clocks$phase_5 = signal_select_453;
    assign state$clocks$count_5 = signal_select_42;
    assign state$clocks$capture_5 = signal_select_452;
    assign state$clocks$out_5 = signal_select_495;
    assign state$clocks$level_5 = signal_select_496;
    assign state$clocks$limit_6 = signal_select_451;
    assign state$clocks$ctrl_6 = signal_select_450;
    assign state$clocks$phase_6 = signal_select_449;
    assign state$clocks$count_6 = signal_select_41;
    assign state$clocks$capture_6 = signal_select_448;
    assign state$clocks$out_6 = signal_select_493;
    assign state$clocks$level_6 = signal_select_494;
    assign state$clocks$limit_7 = signal_select_447;
    assign state$clocks$ctrl_7 = signal_select_446;
    assign state$clocks$phase_7 = signal_select_445;
    assign state$clocks$count_7 = signal_select_40;
    assign state$clocks$capture_7 = signal_select_444;
    assign state$clocks$out_7 = signal_select_491;
    assign state$clocks$level_7 = signal_select_492;
    assign state$crcs$value_0 = signal_select_489;
    assign state$crcs$poly_0 = signal_select_483;
    assign state$crcs$ctrl_0 = signal_select_482;
    assign state$crcs$value_1 = signal_select_481;
    assign state$crcs$poly_1 = signal_select_478;
    assign state$crcs$ctrl_1 = signal_select_477;
    assign state$threads$enabled_0 = signal_select_846;
    assign state$threads$halted_0 = signal_select_731;
    assign state$threads$fault_0 = signal_select_723;
    assign state$threads$pc_0 = signal_select_715;
    assign state$threads$regs_0_0 = signal_select_707;
    assign state$threads$regs_1_0 = signal_select_699;
    assign state$threads$regs_2_0 = signal_select_691;
    assign state$threads$regs_3_0 = signal_select_683;
    assign state$threads$clock_0 = signal_select_675;
    assign state$threads$elapsed_0 = signal_select_39;
    assign state$threads$target_0 = signal_select_659;
    assign state$threads$armed_0 = signal_select_98;
    assign state$threads$sealed_0 = signal_select_643;
    assign state$threads$next_valid_0 = signal_select_635;
    assign state$threads$next_dur_0 = signal_select_627;
    assign state$threads$fresh_0 = signal_select_38;
    assign state$threads$relaxed_0 = signal_select_37;
    assign state$threads$overrun_0 = signal_select_603;
    assign state$threads$ev_0 = signal_select_36;
    assign state$threads$snapshot_0 = signal_select_35;
    assign state$threads$staged$value_0 = signal_select_579;
    assign state$threads$staged$mask_0 = signal_select_571;
    assign state$threads$staged$oe_0 = signal_select_563;
    assign state$threads$staged$oe_mask_0 = signal_select_555;
    assign state$threads$staged$clock_valid_0 = signal_select_547;
    assign state$threads$staged$clock_0 = signal_select_539;
    assign state$threads$staged$restart_0 = signal_select_531;
    assign state$threads$enabled_1 = signal_select_845;
    assign state$threads$halted_1 = signal_select_730;
    assign state$threads$fault_1 = signal_select_722;
    assign state$threads$pc_1 = signal_select_714;
    assign state$threads$regs_0_1 = signal_select_706;
    assign state$threads$regs_1_1 = signal_select_698;
    assign state$threads$regs_2_1 = signal_select_690;
    assign state$threads$regs_3_1 = signal_select_682;
    assign state$threads$clock_1 = signal_select_674;
    assign state$threads$elapsed_1 = signal_select_34;
    assign state$threads$target_1 = signal_select_658;
    assign state$threads$armed_1 = signal_select_97;
    assign state$threads$sealed_1 = signal_select_642;
    assign state$threads$next_valid_1 = signal_select_634;
    assign state$threads$next_dur_1 = signal_select_626;
    assign state$threads$fresh_1 = signal_select_33;
    assign state$threads$relaxed_1 = signal_select_32;
    assign state$threads$overrun_1 = signal_select_602;
    assign state$threads$ev_1 = signal_select_31;
    assign state$threads$snapshot_1 = signal_select_30;
    assign state$threads$staged$value_1 = signal_select_578;
    assign state$threads$staged$mask_1 = signal_select_570;
    assign state$threads$staged$oe_1 = signal_select_562;
    assign state$threads$staged$oe_mask_1 = signal_select_554;
    assign state$threads$staged$clock_valid_1 = signal_select_546;
    assign state$threads$staged$clock_1 = signal_select_538;
    assign state$threads$staged$restart_1 = signal_select_530;
    assign state$threads$enabled_2 = signal_select_841;
    assign state$threads$halted_2 = signal_select_729;
    assign state$threads$fault_2 = signal_select_721;
    assign state$threads$pc_2 = signal_select_713;
    assign state$threads$regs_0_2 = signal_select_705;
    assign state$threads$regs_1_2 = signal_select_697;
    assign state$threads$regs_2_2 = signal_select_689;
    assign state$threads$regs_3_2 = signal_select_681;
    assign state$threads$clock_2 = signal_select_673;
    assign state$threads$elapsed_2 = signal_select_29;
    assign state$threads$target_2 = signal_select_657;
    assign state$threads$armed_2 = signal_select_96;
    assign state$threads$sealed_2 = signal_select_641;
    assign state$threads$next_valid_2 = signal_select_633;
    assign state$threads$next_dur_2 = signal_select_625;
    assign state$threads$fresh_2 = signal_select_28;
    assign state$threads$relaxed_2 = signal_select_27;
    assign state$threads$overrun_2 = signal_select_601;
    assign state$threads$ev_2 = signal_select_26;
    assign state$threads$snapshot_2 = signal_select_25;
    assign state$threads$staged$value_2 = signal_select_577;
    assign state$threads$staged$mask_2 = signal_select_569;
    assign state$threads$staged$oe_2 = signal_select_561;
    assign state$threads$staged$oe_mask_2 = signal_select_553;
    assign state$threads$staged$clock_valid_2 = signal_select_545;
    assign state$threads$staged$clock_2 = signal_select_537;
    assign state$threads$staged$restart_2 = signal_select_529;
    assign state$threads$enabled_3 = signal_select_766;
    assign state$threads$halted_3 = signal_select_728;
    assign state$threads$fault_3 = signal_select_720;
    assign state$threads$pc_3 = signal_select_712;
    assign state$threads$regs_0_3 = signal_select_704;
    assign state$threads$regs_1_3 = signal_select_696;
    assign state$threads$regs_2_3 = signal_select_688;
    assign state$threads$regs_3_3 = signal_select_680;
    assign state$threads$clock_3 = signal_select_672;
    assign state$threads$elapsed_3 = signal_select_24;
    assign state$threads$target_3 = signal_select_656;
    assign state$threads$armed_3 = signal_select_95;
    assign state$threads$sealed_3 = signal_select_640;
    assign state$threads$next_valid_3 = signal_select_632;
    assign state$threads$next_dur_3 = signal_select_624;
    assign state$threads$fresh_3 = signal_select_23;
    assign state$threads$relaxed_3 = signal_select_22;
    assign state$threads$overrun_3 = signal_select_600;
    assign state$threads$ev_3 = signal_select_21;
    assign state$threads$snapshot_3 = signal_select_20;
    assign state$threads$staged$value_3 = signal_select_576;
    assign state$threads$staged$mask_3 = signal_select_568;
    assign state$threads$staged$oe_3 = signal_select_560;
    assign state$threads$staged$oe_mask_3 = signal_select_552;
    assign state$threads$staged$clock_valid_3 = signal_select_544;
    assign state$threads$staged$clock_3 = signal_select_536;
    assign state$threads$staged$restart_3 = signal_select_528;
    assign state$threads$enabled_4 = signal_select_759;
    assign state$threads$halted_4 = signal_select_727;
    assign state$threads$fault_4 = signal_select_719;
    assign state$threads$pc_4 = signal_select_711;
    assign state$threads$regs_0_4 = signal_select_703;
    assign state$threads$regs_1_4 = signal_select_695;
    assign state$threads$regs_2_4 = signal_select_687;
    assign state$threads$regs_3_4 = signal_select_679;
    assign state$threads$clock_4 = signal_select_671;
    assign state$threads$elapsed_4 = signal_select_19;
    assign state$threads$target_4 = signal_select_655;
    assign state$threads$armed_4 = signal_select_94;
    assign state$threads$sealed_4 = signal_select_639;
    assign state$threads$next_valid_4 = signal_select_631;
    assign state$threads$next_dur_4 = signal_select_623;
    assign state$threads$fresh_4 = signal_select_18;
    assign state$threads$relaxed_4 = signal_select_17;
    assign state$threads$overrun_4 = signal_select_599;
    assign state$threads$ev_4 = signal_select_16;
    assign state$threads$snapshot_4 = signal_select_15;
    assign state$threads$staged$value_4 = signal_select_575;
    assign state$threads$staged$mask_4 = signal_select_567;
    assign state$threads$staged$oe_4 = signal_select_559;
    assign state$threads$staged$oe_mask_4 = signal_select_551;
    assign state$threads$staged$clock_valid_4 = signal_select_543;
    assign state$threads$staged$clock_4 = signal_select_535;
    assign state$threads$staged$restart_4 = signal_select_527;
    assign state$threads$enabled_5 = signal_select_752;
    assign state$threads$halted_5 = signal_select_726;
    assign state$threads$fault_5 = signal_select_718;
    assign state$threads$pc_5 = signal_select_710;
    assign state$threads$regs_0_5 = signal_select_702;
    assign state$threads$regs_1_5 = signal_select_694;
    assign state$threads$regs_2_5 = signal_select_686;
    assign state$threads$regs_3_5 = signal_select_678;
    assign state$threads$clock_5 = signal_select_670;
    assign state$threads$elapsed_5 = signal_select_14;
    assign state$threads$target_5 = signal_select_654;
    assign state$threads$armed_5 = signal_select_93;
    assign state$threads$sealed_5 = signal_select_638;
    assign state$threads$next_valid_5 = signal_select_630;
    assign state$threads$next_dur_5 = signal_select_622;
    assign state$threads$fresh_5 = signal_select_13;
    assign state$threads$relaxed_5 = signal_select_12;
    assign state$threads$overrun_5 = signal_select_598;
    assign state$threads$ev_5 = signal_select_11;
    assign state$threads$snapshot_5 = signal_select_10;
    assign state$threads$staged$value_5 = signal_select_574;
    assign state$threads$staged$mask_5 = signal_select_566;
    assign state$threads$staged$oe_5 = signal_select_558;
    assign state$threads$staged$oe_mask_5 = signal_select_550;
    assign state$threads$staged$clock_valid_5 = signal_select_542;
    assign state$threads$staged$clock_5 = signal_select_534;
    assign state$threads$staged$restart_5 = signal_select_526;
    assign state$threads$enabled_6 = signal_select_745;
    assign state$threads$halted_6 = signal_select_725;
    assign state$threads$fault_6 = signal_select_717;
    assign state$threads$pc_6 = signal_select_709;
    assign state$threads$regs_0_6 = signal_select_701;
    assign state$threads$regs_1_6 = signal_select_693;
    assign state$threads$regs_2_6 = signal_select_685;
    assign state$threads$regs_3_6 = signal_select_677;
    assign state$threads$clock_6 = signal_select_669;
    assign state$threads$elapsed_6 = signal_select_9;
    assign state$threads$target_6 = signal_select_653;
    assign state$threads$armed_6 = signal_select_92;
    assign state$threads$sealed_6 = signal_select_637;
    assign state$threads$next_valid_6 = signal_select_629;
    assign state$threads$next_dur_6 = signal_select_621;
    assign state$threads$fresh_6 = signal_select_8;
    assign state$threads$relaxed_6 = signal_select_7;
    assign state$threads$overrun_6 = signal_select_597;
    assign state$threads$ev_6 = signal_select_6;
    assign state$threads$snapshot_6 = signal_select_5;
    assign state$threads$staged$value_6 = signal_select_573;
    assign state$threads$staged$mask_6 = signal_select_565;
    assign state$threads$staged$oe_6 = signal_select_557;
    assign state$threads$staged$oe_mask_6 = signal_select_549;
    assign state$threads$staged$clock_valid_6 = signal_select_541;
    assign state$threads$staged$clock_6 = signal_select_533;
    assign state$threads$staged$restart_6 = signal_select_525;
    assign state$threads$enabled_7 = signal_select_738;
    assign state$threads$halted_7 = signal_select_724;
    assign state$threads$fault_7 = signal_select_716;
    assign state$threads$pc_7 = signal_select_708;
    assign state$threads$regs_0_7 = signal_select_700;
    assign state$threads$regs_1_7 = signal_select_692;
    assign state$threads$regs_2_7 = signal_select_684;
    assign state$threads$regs_3_7 = signal_select_676;
    assign state$threads$clock_7 = signal_select_668;
    assign state$threads$elapsed_7 = signal_select_4;
    assign state$threads$target_7 = signal_select_652;
    assign state$threads$armed_7 = signal_select_91;
    assign state$threads$sealed_7 = signal_select_636;
    assign state$threads$next_valid_7 = signal_select_628;
    assign state$threads$next_dur_7 = signal_select_620;
    assign state$threads$fresh_7 = signal_select_3;
    assign state$threads$relaxed_7 = signal_select_2;
    assign state$threads$overrun_7 = signal_select_596;
    assign state$threads$ev_7 = signal_select_1;
    assign state$threads$snapshot_7 = signal_select;
    assign state$threads$staged$value_7 = signal_select_572;
    assign state$threads$staged$mask_7 = signal_select_564;
    assign state$threads$staged$oe_7 = signal_select_556;
    assign state$threads$staged$oe_mask_7 = signal_select_548;
    assign state$threads$staged$clock_valid_7 = signal_select_540;
    assign state$threads$staged$clock_7 = signal_select_532;
    assign state$threads$staged$restart_7 = signal_select_524;
    assign state$to_thread_count_0 = signal_select_51;
    assign state$to_thread_count_1 = signal_select_52;
    assign state$to_thread_count_2 = signal_select_53;
    assign state$to_thread_count_3 = signal_select_54;
    assign state$to_thread_count_4 = signal_select_55;
    assign state$to_thread_count_5 = signal_select_56;
    assign state$to_thread_count_6 = signal_select_57;
    assign state$to_thread_count_7 = signal_select_58;
    assign state$to_host_count_0 = signal_select_59;
    assign state$to_host_count_1 = signal_select_60;
    assign state$to_host_count_2 = signal_select_61;
    assign state$to_host_count_3 = signal_select_62;
    assign state$to_host_count_4 = signal_select_63;
    assign state$to_host_count_5 = signal_select_64;
    assign state$to_host_count_6 = signal_select_65;
    assign state$to_host_count_7 = signal_select_66;
    assign state$lost = lost;
    assign state$bases_0 = signal_reg_1;
    assign state$bases_1 = signal_reg;
    assign state$bases_2 = signal_reg_13;
    assign state$bases_3 = signal_reg_8;
    assign state$bases_4 = signal_reg_7;
    assign state$bases_5 = signal_reg_6;
    assign state$bases_6 = signal_reg_5;
    assign state$bases_7 = signal_reg_4;
    assign state$load_valid = signal_wire_24;
    assign state$load_thread = signal_mux_1;
    assign state$load_reg = signal_mux;
    assign state$load_high_half = signal_and;

endmodule
module machine (
    clock,
    reset,
    pins,
    host$valid,
    host$write,
    host$addr,
    host$wdata,
    pin_out,
    pin_oe,
    host_rdata,
    state$sync0,
    state$pin_in,
    state$prev_in,
    state$pin_out,
    state$pin_oe,
    state$open_drain,
    state$slot,
    state$slot_table_0,
    state$slot_table_1,
    state$slot_table_2,
    state$slot_table_3,
    state$slot_table_4,
    state$slot_table_5,
    state$slot_table_6,
    state$slot_table_7,
    state$slot_table_8,
    state$slot_table_9,
    state$slot_table_10,
    state$slot_table_11,
    state$slot_table_12,
    state$slot_table_13,
    state$slot_table_14,
    state$slot_table_15,
    state$ex_valid,
    state$ex_thread,
    state$ex_instr,
    state$clocks$limit_0,
    state$clocks$ctrl_0,
    state$clocks$phase_0,
    state$clocks$count_0,
    state$clocks$capture_0,
    state$clocks$out_0,
    state$clocks$level_0,
    state$clocks$limit_1,
    state$clocks$ctrl_1,
    state$clocks$phase_1,
    state$clocks$count_1,
    state$clocks$capture_1,
    state$clocks$out_1,
    state$clocks$level_1,
    state$clocks$limit_2,
    state$clocks$ctrl_2,
    state$clocks$phase_2,
    state$clocks$count_2,
    state$clocks$capture_2,
    state$clocks$out_2,
    state$clocks$level_2,
    state$clocks$limit_3,
    state$clocks$ctrl_3,
    state$clocks$phase_3,
    state$clocks$count_3,
    state$clocks$capture_3,
    state$clocks$out_3,
    state$clocks$level_3,
    state$clocks$limit_4,
    state$clocks$ctrl_4,
    state$clocks$phase_4,
    state$clocks$count_4,
    state$clocks$capture_4,
    state$clocks$out_4,
    state$clocks$level_4,
    state$clocks$limit_5,
    state$clocks$ctrl_5,
    state$clocks$phase_5,
    state$clocks$count_5,
    state$clocks$capture_5,
    state$clocks$out_5,
    state$clocks$level_5,
    state$clocks$limit_6,
    state$clocks$ctrl_6,
    state$clocks$phase_6,
    state$clocks$count_6,
    state$clocks$capture_6,
    state$clocks$out_6,
    state$clocks$level_6,
    state$clocks$limit_7,
    state$clocks$ctrl_7,
    state$clocks$phase_7,
    state$clocks$count_7,
    state$clocks$capture_7,
    state$clocks$out_7,
    state$clocks$level_7,
    state$crcs$value_0,
    state$crcs$poly_0,
    state$crcs$ctrl_0,
    state$crcs$value_1,
    state$crcs$poly_1,
    state$crcs$ctrl_1,
    state$threads$enabled_0,
    state$threads$halted_0,
    state$threads$fault_0,
    state$threads$pc_0,
    state$threads$regs_0_0,
    state$threads$regs_1_0,
    state$threads$regs_2_0,
    state$threads$regs_3_0,
    state$threads$clock_0,
    state$threads$elapsed_0,
    state$threads$target_0,
    state$threads$armed_0,
    state$threads$sealed_0,
    state$threads$next_valid_0,
    state$threads$next_dur_0,
    state$threads$fresh_0,
    state$threads$relaxed_0,
    state$threads$overrun_0,
    state$threads$ev_0,
    state$threads$snapshot_0,
    state$threads$staged$value_0,
    state$threads$staged$mask_0,
    state$threads$staged$oe_0,
    state$threads$staged$oe_mask_0,
    state$threads$staged$clock_valid_0,
    state$threads$staged$clock_0,
    state$threads$staged$restart_0,
    state$threads$enabled_1,
    state$threads$halted_1,
    state$threads$fault_1,
    state$threads$pc_1,
    state$threads$regs_0_1,
    state$threads$regs_1_1,
    state$threads$regs_2_1,
    state$threads$regs_3_1,
    state$threads$clock_1,
    state$threads$elapsed_1,
    state$threads$target_1,
    state$threads$armed_1,
    state$threads$sealed_1,
    state$threads$next_valid_1,
    state$threads$next_dur_1,
    state$threads$fresh_1,
    state$threads$relaxed_1,
    state$threads$overrun_1,
    state$threads$ev_1,
    state$threads$snapshot_1,
    state$threads$staged$value_1,
    state$threads$staged$mask_1,
    state$threads$staged$oe_1,
    state$threads$staged$oe_mask_1,
    state$threads$staged$clock_valid_1,
    state$threads$staged$clock_1,
    state$threads$staged$restart_1,
    state$threads$enabled_2,
    state$threads$halted_2,
    state$threads$fault_2,
    state$threads$pc_2,
    state$threads$regs_0_2,
    state$threads$regs_1_2,
    state$threads$regs_2_2,
    state$threads$regs_3_2,
    state$threads$clock_2,
    state$threads$elapsed_2,
    state$threads$target_2,
    state$threads$armed_2,
    state$threads$sealed_2,
    state$threads$next_valid_2,
    state$threads$next_dur_2,
    state$threads$fresh_2,
    state$threads$relaxed_2,
    state$threads$overrun_2,
    state$threads$ev_2,
    state$threads$snapshot_2,
    state$threads$staged$value_2,
    state$threads$staged$mask_2,
    state$threads$staged$oe_2,
    state$threads$staged$oe_mask_2,
    state$threads$staged$clock_valid_2,
    state$threads$staged$clock_2,
    state$threads$staged$restart_2,
    state$threads$enabled_3,
    state$threads$halted_3,
    state$threads$fault_3,
    state$threads$pc_3,
    state$threads$regs_0_3,
    state$threads$regs_1_3,
    state$threads$regs_2_3,
    state$threads$regs_3_3,
    state$threads$clock_3,
    state$threads$elapsed_3,
    state$threads$target_3,
    state$threads$armed_3,
    state$threads$sealed_3,
    state$threads$next_valid_3,
    state$threads$next_dur_3,
    state$threads$fresh_3,
    state$threads$relaxed_3,
    state$threads$overrun_3,
    state$threads$ev_3,
    state$threads$snapshot_3,
    state$threads$staged$value_3,
    state$threads$staged$mask_3,
    state$threads$staged$oe_3,
    state$threads$staged$oe_mask_3,
    state$threads$staged$clock_valid_3,
    state$threads$staged$clock_3,
    state$threads$staged$restart_3,
    state$threads$enabled_4,
    state$threads$halted_4,
    state$threads$fault_4,
    state$threads$pc_4,
    state$threads$regs_0_4,
    state$threads$regs_1_4,
    state$threads$regs_2_4,
    state$threads$regs_3_4,
    state$threads$clock_4,
    state$threads$elapsed_4,
    state$threads$target_4,
    state$threads$armed_4,
    state$threads$sealed_4,
    state$threads$next_valid_4,
    state$threads$next_dur_4,
    state$threads$fresh_4,
    state$threads$relaxed_4,
    state$threads$overrun_4,
    state$threads$ev_4,
    state$threads$snapshot_4,
    state$threads$staged$value_4,
    state$threads$staged$mask_4,
    state$threads$staged$oe_4,
    state$threads$staged$oe_mask_4,
    state$threads$staged$clock_valid_4,
    state$threads$staged$clock_4,
    state$threads$staged$restart_4,
    state$threads$enabled_5,
    state$threads$halted_5,
    state$threads$fault_5,
    state$threads$pc_5,
    state$threads$regs_0_5,
    state$threads$regs_1_5,
    state$threads$regs_2_5,
    state$threads$regs_3_5,
    state$threads$clock_5,
    state$threads$elapsed_5,
    state$threads$target_5,
    state$threads$armed_5,
    state$threads$sealed_5,
    state$threads$next_valid_5,
    state$threads$next_dur_5,
    state$threads$fresh_5,
    state$threads$relaxed_5,
    state$threads$overrun_5,
    state$threads$ev_5,
    state$threads$snapshot_5,
    state$threads$staged$value_5,
    state$threads$staged$mask_5,
    state$threads$staged$oe_5,
    state$threads$staged$oe_mask_5,
    state$threads$staged$clock_valid_5,
    state$threads$staged$clock_5,
    state$threads$staged$restart_5,
    state$threads$enabled_6,
    state$threads$halted_6,
    state$threads$fault_6,
    state$threads$pc_6,
    state$threads$regs_0_6,
    state$threads$regs_1_6,
    state$threads$regs_2_6,
    state$threads$regs_3_6,
    state$threads$clock_6,
    state$threads$elapsed_6,
    state$threads$target_6,
    state$threads$armed_6,
    state$threads$sealed_6,
    state$threads$next_valid_6,
    state$threads$next_dur_6,
    state$threads$fresh_6,
    state$threads$relaxed_6,
    state$threads$overrun_6,
    state$threads$ev_6,
    state$threads$snapshot_6,
    state$threads$staged$value_6,
    state$threads$staged$mask_6,
    state$threads$staged$oe_6,
    state$threads$staged$oe_mask_6,
    state$threads$staged$clock_valid_6,
    state$threads$staged$clock_6,
    state$threads$staged$restart_6,
    state$threads$enabled_7,
    state$threads$halted_7,
    state$threads$fault_7,
    state$threads$pc_7,
    state$threads$regs_0_7,
    state$threads$regs_1_7,
    state$threads$regs_2_7,
    state$threads$regs_3_7,
    state$threads$clock_7,
    state$threads$elapsed_7,
    state$threads$target_7,
    state$threads$armed_7,
    state$threads$sealed_7,
    state$threads$next_valid_7,
    state$threads$next_dur_7,
    state$threads$fresh_7,
    state$threads$relaxed_7,
    state$threads$overrun_7,
    state$threads$ev_7,
    state$threads$snapshot_7,
    state$threads$staged$value_7,
    state$threads$staged$mask_7,
    state$threads$staged$oe_7,
    state$threads$staged$oe_mask_7,
    state$threads$staged$clock_valid_7,
    state$threads$staged$clock_7,
    state$threads$staged$restart_7,
    state$to_thread_count_0,
    state$to_thread_count_1,
    state$to_thread_count_2,
    state$to_thread_count_3,
    state$to_thread_count_4,
    state$to_thread_count_5,
    state$to_thread_count_6,
    state$to_thread_count_7,
    state$to_host_count_0,
    state$to_host_count_1,
    state$to_host_count_2,
    state$to_host_count_3,
    state$to_host_count_4,
    state$to_host_count_5,
    state$to_host_count_6,
    state$to_host_count_7,
    state$lost,
    state$bases_0,
    state$bases_1,
    state$bases_2,
    state$bases_3,
    state$bases_4,
    state$bases_5,
    state$bases_6,
    state$bases_7,
    state$load_valid,
    state$load_thread,
    state$load_reg,
    state$load_high_half
);

    input clock;
    input reset;
    input [15:0] pins;
    input host$valid;
    input host$write;
    input [11:0] host$addr;
    input [31:0] host$wdata;
    output [15:0] pin_out;
    output [7:0] pin_oe;
    output [31:0] host_rdata;
    output [15:0] state$sync0;
    output [15:0] state$pin_in;
    output [15:0] state$prev_in;
    output [15:0] state$pin_out;
    output [7:0] state$pin_oe;
    output [7:0] state$open_drain;
    output [3:0] state$slot;
    output [2:0] state$slot_table_0;
    output [2:0] state$slot_table_1;
    output [2:0] state$slot_table_2;
    output [2:0] state$slot_table_3;
    output [2:0] state$slot_table_4;
    output [2:0] state$slot_table_5;
    output [2:0] state$slot_table_6;
    output [2:0] state$slot_table_7;
    output [2:0] state$slot_table_8;
    output [2:0] state$slot_table_9;
    output [2:0] state$slot_table_10;
    output [2:0] state$slot_table_11;
    output [2:0] state$slot_table_12;
    output [2:0] state$slot_table_13;
    output [2:0] state$slot_table_14;
    output [2:0] state$slot_table_15;
    output state$ex_valid;
    output [2:0] state$ex_thread;
    output [31:0] state$ex_instr;
    output [15:0] state$clocks$limit_0;
    output [15:0] state$clocks$ctrl_0;
    output [15:0] state$clocks$phase_0;
    output [15:0] state$clocks$count_0;
    output [15:0] state$clocks$capture_0;
    output [4:0] state$clocks$out_0;
    output state$clocks$level_0;
    output [15:0] state$clocks$limit_1;
    output [15:0] state$clocks$ctrl_1;
    output [15:0] state$clocks$phase_1;
    output [15:0] state$clocks$count_1;
    output [15:0] state$clocks$capture_1;
    output [4:0] state$clocks$out_1;
    output state$clocks$level_1;
    output [15:0] state$clocks$limit_2;
    output [15:0] state$clocks$ctrl_2;
    output [15:0] state$clocks$phase_2;
    output [15:0] state$clocks$count_2;
    output [15:0] state$clocks$capture_2;
    output [4:0] state$clocks$out_2;
    output state$clocks$level_2;
    output [15:0] state$clocks$limit_3;
    output [15:0] state$clocks$ctrl_3;
    output [15:0] state$clocks$phase_3;
    output [15:0] state$clocks$count_3;
    output [15:0] state$clocks$capture_3;
    output [4:0] state$clocks$out_3;
    output state$clocks$level_3;
    output [15:0] state$clocks$limit_4;
    output [15:0] state$clocks$ctrl_4;
    output [15:0] state$clocks$phase_4;
    output [15:0] state$clocks$count_4;
    output [15:0] state$clocks$capture_4;
    output [4:0] state$clocks$out_4;
    output state$clocks$level_4;
    output [15:0] state$clocks$limit_5;
    output [15:0] state$clocks$ctrl_5;
    output [15:0] state$clocks$phase_5;
    output [15:0] state$clocks$count_5;
    output [15:0] state$clocks$capture_5;
    output [4:0] state$clocks$out_5;
    output state$clocks$level_5;
    output [15:0] state$clocks$limit_6;
    output [15:0] state$clocks$ctrl_6;
    output [15:0] state$clocks$phase_6;
    output [15:0] state$clocks$count_6;
    output [15:0] state$clocks$capture_6;
    output [4:0] state$clocks$out_6;
    output state$clocks$level_6;
    output [15:0] state$clocks$limit_7;
    output [15:0] state$clocks$ctrl_7;
    output [15:0] state$clocks$phase_7;
    output [15:0] state$clocks$count_7;
    output [15:0] state$clocks$capture_7;
    output [4:0] state$clocks$out_7;
    output state$clocks$level_7;
    output [15:0] state$crcs$value_0;
    output [15:0] state$crcs$poly_0;
    output [4:0] state$crcs$ctrl_0;
    output [15:0] state$crcs$value_1;
    output [15:0] state$crcs$poly_1;
    output [4:0] state$crcs$ctrl_1;
    output state$threads$enabled_0;
    output state$threads$halted_0;
    output state$threads$fault_0;
    output [9:0] state$threads$pc_0;
    output [15:0] state$threads$regs_0_0;
    output [15:0] state$threads$regs_1_0;
    output [15:0] state$threads$regs_2_0;
    output [15:0] state$threads$regs_3_0;
    output [2:0] state$threads$clock_0;
    output [15:0] state$threads$elapsed_0;
    output [15:0] state$threads$target_0;
    output state$threads$armed_0;
    output state$threads$sealed_0;
    output state$threads$next_valid_0;
    output [15:0] state$threads$next_dur_0;
    output state$threads$fresh_0;
    output state$threads$relaxed_0;
    output state$threads$overrun_0;
    output state$threads$ev_0;
    output [15:0] state$threads$snapshot_0;
    output [15:0] state$threads$staged$value_0;
    output [15:0] state$threads$staged$mask_0;
    output [7:0] state$threads$staged$oe_0;
    output [7:0] state$threads$staged$oe_mask_0;
    output state$threads$staged$clock_valid_0;
    output [2:0] state$threads$staged$clock_0;
    output state$threads$staged$restart_0;
    output state$threads$enabled_1;
    output state$threads$halted_1;
    output state$threads$fault_1;
    output [9:0] state$threads$pc_1;
    output [15:0] state$threads$regs_0_1;
    output [15:0] state$threads$regs_1_1;
    output [15:0] state$threads$regs_2_1;
    output [15:0] state$threads$regs_3_1;
    output [2:0] state$threads$clock_1;
    output [15:0] state$threads$elapsed_1;
    output [15:0] state$threads$target_1;
    output state$threads$armed_1;
    output state$threads$sealed_1;
    output state$threads$next_valid_1;
    output [15:0] state$threads$next_dur_1;
    output state$threads$fresh_1;
    output state$threads$relaxed_1;
    output state$threads$overrun_1;
    output state$threads$ev_1;
    output [15:0] state$threads$snapshot_1;
    output [15:0] state$threads$staged$value_1;
    output [15:0] state$threads$staged$mask_1;
    output [7:0] state$threads$staged$oe_1;
    output [7:0] state$threads$staged$oe_mask_1;
    output state$threads$staged$clock_valid_1;
    output [2:0] state$threads$staged$clock_1;
    output state$threads$staged$restart_1;
    output state$threads$enabled_2;
    output state$threads$halted_2;
    output state$threads$fault_2;
    output [9:0] state$threads$pc_2;
    output [15:0] state$threads$regs_0_2;
    output [15:0] state$threads$regs_1_2;
    output [15:0] state$threads$regs_2_2;
    output [15:0] state$threads$regs_3_2;
    output [2:0] state$threads$clock_2;
    output [15:0] state$threads$elapsed_2;
    output [15:0] state$threads$target_2;
    output state$threads$armed_2;
    output state$threads$sealed_2;
    output state$threads$next_valid_2;
    output [15:0] state$threads$next_dur_2;
    output state$threads$fresh_2;
    output state$threads$relaxed_2;
    output state$threads$overrun_2;
    output state$threads$ev_2;
    output [15:0] state$threads$snapshot_2;
    output [15:0] state$threads$staged$value_2;
    output [15:0] state$threads$staged$mask_2;
    output [7:0] state$threads$staged$oe_2;
    output [7:0] state$threads$staged$oe_mask_2;
    output state$threads$staged$clock_valid_2;
    output [2:0] state$threads$staged$clock_2;
    output state$threads$staged$restart_2;
    output state$threads$enabled_3;
    output state$threads$halted_3;
    output state$threads$fault_3;
    output [9:0] state$threads$pc_3;
    output [15:0] state$threads$regs_0_3;
    output [15:0] state$threads$regs_1_3;
    output [15:0] state$threads$regs_2_3;
    output [15:0] state$threads$regs_3_3;
    output [2:0] state$threads$clock_3;
    output [15:0] state$threads$elapsed_3;
    output [15:0] state$threads$target_3;
    output state$threads$armed_3;
    output state$threads$sealed_3;
    output state$threads$next_valid_3;
    output [15:0] state$threads$next_dur_3;
    output state$threads$fresh_3;
    output state$threads$relaxed_3;
    output state$threads$overrun_3;
    output state$threads$ev_3;
    output [15:0] state$threads$snapshot_3;
    output [15:0] state$threads$staged$value_3;
    output [15:0] state$threads$staged$mask_3;
    output [7:0] state$threads$staged$oe_3;
    output [7:0] state$threads$staged$oe_mask_3;
    output state$threads$staged$clock_valid_3;
    output [2:0] state$threads$staged$clock_3;
    output state$threads$staged$restart_3;
    output state$threads$enabled_4;
    output state$threads$halted_4;
    output state$threads$fault_4;
    output [9:0] state$threads$pc_4;
    output [15:0] state$threads$regs_0_4;
    output [15:0] state$threads$regs_1_4;
    output [15:0] state$threads$regs_2_4;
    output [15:0] state$threads$regs_3_4;
    output [2:0] state$threads$clock_4;
    output [15:0] state$threads$elapsed_4;
    output [15:0] state$threads$target_4;
    output state$threads$armed_4;
    output state$threads$sealed_4;
    output state$threads$next_valid_4;
    output [15:0] state$threads$next_dur_4;
    output state$threads$fresh_4;
    output state$threads$relaxed_4;
    output state$threads$overrun_4;
    output state$threads$ev_4;
    output [15:0] state$threads$snapshot_4;
    output [15:0] state$threads$staged$value_4;
    output [15:0] state$threads$staged$mask_4;
    output [7:0] state$threads$staged$oe_4;
    output [7:0] state$threads$staged$oe_mask_4;
    output state$threads$staged$clock_valid_4;
    output [2:0] state$threads$staged$clock_4;
    output state$threads$staged$restart_4;
    output state$threads$enabled_5;
    output state$threads$halted_5;
    output state$threads$fault_5;
    output [9:0] state$threads$pc_5;
    output [15:0] state$threads$regs_0_5;
    output [15:0] state$threads$regs_1_5;
    output [15:0] state$threads$regs_2_5;
    output [15:0] state$threads$regs_3_5;
    output [2:0] state$threads$clock_5;
    output [15:0] state$threads$elapsed_5;
    output [15:0] state$threads$target_5;
    output state$threads$armed_5;
    output state$threads$sealed_5;
    output state$threads$next_valid_5;
    output [15:0] state$threads$next_dur_5;
    output state$threads$fresh_5;
    output state$threads$relaxed_5;
    output state$threads$overrun_5;
    output state$threads$ev_5;
    output [15:0] state$threads$snapshot_5;
    output [15:0] state$threads$staged$value_5;
    output [15:0] state$threads$staged$mask_5;
    output [7:0] state$threads$staged$oe_5;
    output [7:0] state$threads$staged$oe_mask_5;
    output state$threads$staged$clock_valid_5;
    output [2:0] state$threads$staged$clock_5;
    output state$threads$staged$restart_5;
    output state$threads$enabled_6;
    output state$threads$halted_6;
    output state$threads$fault_6;
    output [9:0] state$threads$pc_6;
    output [15:0] state$threads$regs_0_6;
    output [15:0] state$threads$regs_1_6;
    output [15:0] state$threads$regs_2_6;
    output [15:0] state$threads$regs_3_6;
    output [2:0] state$threads$clock_6;
    output [15:0] state$threads$elapsed_6;
    output [15:0] state$threads$target_6;
    output state$threads$armed_6;
    output state$threads$sealed_6;
    output state$threads$next_valid_6;
    output [15:0] state$threads$next_dur_6;
    output state$threads$fresh_6;
    output state$threads$relaxed_6;
    output state$threads$overrun_6;
    output state$threads$ev_6;
    output [15:0] state$threads$snapshot_6;
    output [15:0] state$threads$staged$value_6;
    output [15:0] state$threads$staged$mask_6;
    output [7:0] state$threads$staged$oe_6;
    output [7:0] state$threads$staged$oe_mask_6;
    output state$threads$staged$clock_valid_6;
    output [2:0] state$threads$staged$clock_6;
    output state$threads$staged$restart_6;
    output state$threads$enabled_7;
    output state$threads$halted_7;
    output state$threads$fault_7;
    output [9:0] state$threads$pc_7;
    output [15:0] state$threads$regs_0_7;
    output [15:0] state$threads$regs_1_7;
    output [15:0] state$threads$regs_2_7;
    output [15:0] state$threads$regs_3_7;
    output [2:0] state$threads$clock_7;
    output [15:0] state$threads$elapsed_7;
    output [15:0] state$threads$target_7;
    output state$threads$armed_7;
    output state$threads$sealed_7;
    output state$threads$next_valid_7;
    output [15:0] state$threads$next_dur_7;
    output state$threads$fresh_7;
    output state$threads$relaxed_7;
    output state$threads$overrun_7;
    output state$threads$ev_7;
    output [15:0] state$threads$snapshot_7;
    output [15:0] state$threads$staged$value_7;
    output [15:0] state$threads$staged$mask_7;
    output [7:0] state$threads$staged$oe_7;
    output [7:0] state$threads$staged$oe_mask_7;
    output state$threads$staged$clock_valid_7;
    output [2:0] state$threads$staged$clock_7;
    output state$threads$staged$restart_7;
    output [2:0] state$to_thread_count_0;
    output [2:0] state$to_thread_count_1;
    output [2:0] state$to_thread_count_2;
    output [2:0] state$to_thread_count_3;
    output [2:0] state$to_thread_count_4;
    output [2:0] state$to_thread_count_5;
    output [2:0] state$to_thread_count_6;
    output [2:0] state$to_thread_count_7;
    output [2:0] state$to_host_count_0;
    output [2:0] state$to_host_count_1;
    output [2:0] state$to_host_count_2;
    output [2:0] state$to_host_count_3;
    output [2:0] state$to_host_count_4;
    output [2:0] state$to_host_count_5;
    output [2:0] state$to_host_count_6;
    output [2:0] state$to_host_count_7;
    output [7:0] state$lost;
    output [6:0] state$bases_0;
    output [6:0] state$bases_1;
    output [6:0] state$bases_2;
    output [6:0] state$bases_3;
    output [6:0] state$bases_4;
    output [6:0] state$bases_5;
    output [6:0] state$bases_6;
    output [6:0] state$bases_7;
    output state$load_valid;
    output [2:0] state$load_thread;
    output [1:0] state$load_reg;
    output state$load_high_half;

    wire signal_select;
    wire [1:0] signal_select_1;
    wire [2:0] signal_select_2;
    wire signal_select_3;
    wire [6:0] signal_select_4;
    wire [6:0] signal_select_5;
    wire [6:0] signal_select_6;
    wire [6:0] signal_select_7;
    wire [6:0] signal_select_8;
    wire [6:0] signal_select_9;
    wire [6:0] signal_select_10;
    wire [6:0] signal_select_11;
    wire [7:0] signal_select_12;
    wire [2:0] signal_select_13;
    wire [2:0] signal_select_14;
    wire [2:0] signal_select_15;
    wire [2:0] signal_select_16;
    wire [2:0] signal_select_17;
    wire [2:0] signal_select_18;
    wire [2:0] signal_select_19;
    wire [2:0] signal_select_20;
    wire [2:0] signal_select_21;
    wire [2:0] signal_select_22;
    wire [2:0] signal_select_23;
    wire [2:0] signal_select_24;
    wire [2:0] signal_select_25;
    wire [2:0] signal_select_26;
    wire [2:0] signal_select_27;
    wire [2:0] signal_select_28;
    wire signal_select_29;
    wire [2:0] signal_select_30;
    wire signal_select_31;
    wire [7:0] signal_select_32;
    wire [7:0] signal_select_33;
    wire [15:0] signal_select_34;
    wire [15:0] signal_select_35;
    wire [15:0] signal_select_36;
    wire signal_select_37;
    wire signal_select_38;
    wire signal_select_39;
    wire signal_select_40;
    wire [15:0] signal_select_41;
    wire signal_select_42;
    wire signal_select_43;
    wire signal_select_44;
    wire [15:0] signal_select_45;
    wire [15:0] signal_select_46;
    wire [2:0] signal_select_47;
    wire [15:0] signal_select_48;
    wire [15:0] signal_select_49;
    wire [15:0] signal_select_50;
    wire [15:0] signal_select_51;
    wire [9:0] signal_select_52;
    wire signal_select_53;
    wire signal_select_54;
    wire signal_select_55;
    wire signal_select_56;
    wire [2:0] signal_select_57;
    wire signal_select_58;
    wire [7:0] signal_select_59;
    wire [7:0] signal_select_60;
    wire [15:0] signal_select_61;
    wire [15:0] signal_select_62;
    wire [15:0] signal_select_63;
    wire signal_select_64;
    wire signal_select_65;
    wire signal_select_66;
    wire signal_select_67;
    wire [15:0] signal_select_68;
    wire signal_select_69;
    wire signal_select_70;
    wire signal_select_71;
    wire [15:0] signal_select_72;
    wire [15:0] signal_select_73;
    wire [2:0] signal_select_74;
    wire [15:0] signal_select_75;
    wire [15:0] signal_select_76;
    wire [15:0] signal_select_77;
    wire [15:0] signal_select_78;
    wire [9:0] signal_select_79;
    wire signal_select_80;
    wire signal_select_81;
    wire signal_select_82;
    wire signal_select_83;
    wire [2:0] signal_select_84;
    wire signal_select_85;
    wire [7:0] signal_select_86;
    wire [7:0] signal_select_87;
    wire [15:0] signal_select_88;
    wire [15:0] signal_select_89;
    wire [15:0] signal_select_90;
    wire signal_select_91;
    wire signal_select_92;
    wire signal_select_93;
    wire signal_select_94;
    wire [15:0] signal_select_95;
    wire signal_select_96;
    wire signal_select_97;
    wire signal_select_98;
    wire [15:0] signal_select_99;
    wire [15:0] signal_select_100;
    wire [2:0] signal_select_101;
    wire [15:0] signal_select_102;
    wire [15:0] signal_select_103;
    wire [15:0] signal_select_104;
    wire [15:0] signal_select_105;
    wire [9:0] signal_select_106;
    wire signal_select_107;
    wire signal_select_108;
    wire signal_select_109;
    wire signal_select_110;
    wire [2:0] signal_select_111;
    wire signal_select_112;
    wire [7:0] signal_select_113;
    wire [7:0] signal_select_114;
    wire [15:0] signal_select_115;
    wire [15:0] signal_select_116;
    wire [15:0] signal_select_117;
    wire signal_select_118;
    wire signal_select_119;
    wire signal_select_120;
    wire signal_select_121;
    wire [15:0] signal_select_122;
    wire signal_select_123;
    wire signal_select_124;
    wire signal_select_125;
    wire [15:0] signal_select_126;
    wire [15:0] signal_select_127;
    wire [2:0] signal_select_128;
    wire [15:0] signal_select_129;
    wire [15:0] signal_select_130;
    wire [15:0] signal_select_131;
    wire [15:0] signal_select_132;
    wire [9:0] signal_select_133;
    wire signal_select_134;
    wire signal_select_135;
    wire signal_select_136;
    wire signal_select_137;
    wire [2:0] signal_select_138;
    wire signal_select_139;
    wire [7:0] signal_select_140;
    wire [7:0] signal_select_141;
    wire [15:0] signal_select_142;
    wire [15:0] signal_select_143;
    wire [15:0] signal_select_144;
    wire signal_select_145;
    wire signal_select_146;
    wire signal_select_147;
    wire signal_select_148;
    wire [15:0] signal_select_149;
    wire signal_select_150;
    wire signal_select_151;
    wire signal_select_152;
    wire [15:0] signal_select_153;
    wire [15:0] signal_select_154;
    wire [2:0] signal_select_155;
    wire [15:0] signal_select_156;
    wire [15:0] signal_select_157;
    wire [15:0] signal_select_158;
    wire [15:0] signal_select_159;
    wire [9:0] signal_select_160;
    wire signal_select_161;
    wire signal_select_162;
    wire signal_select_163;
    wire signal_select_164;
    wire [2:0] signal_select_165;
    wire signal_select_166;
    wire [7:0] signal_select_167;
    wire [7:0] signal_select_168;
    wire [15:0] signal_select_169;
    wire [15:0] signal_select_170;
    wire [15:0] signal_select_171;
    wire signal_select_172;
    wire signal_select_173;
    wire signal_select_174;
    wire signal_select_175;
    wire [15:0] signal_select_176;
    wire signal_select_177;
    wire signal_select_178;
    wire signal_select_179;
    wire [15:0] signal_select_180;
    wire [15:0] signal_select_181;
    wire [2:0] signal_select_182;
    wire [15:0] signal_select_183;
    wire [15:0] signal_select_184;
    wire [15:0] signal_select_185;
    wire [15:0] signal_select_186;
    wire [9:0] signal_select_187;
    wire signal_select_188;
    wire signal_select_189;
    wire signal_select_190;
    wire signal_select_191;
    wire [2:0] signal_select_192;
    wire signal_select_193;
    wire [7:0] signal_select_194;
    wire [7:0] signal_select_195;
    wire [15:0] signal_select_196;
    wire [15:0] signal_select_197;
    wire [15:0] signal_select_198;
    wire signal_select_199;
    wire signal_select_200;
    wire signal_select_201;
    wire signal_select_202;
    wire [15:0] signal_select_203;
    wire signal_select_204;
    wire signal_select_205;
    wire signal_select_206;
    wire [15:0] signal_select_207;
    wire [15:0] signal_select_208;
    wire [2:0] signal_select_209;
    wire [15:0] signal_select_210;
    wire [15:0] signal_select_211;
    wire [15:0] signal_select_212;
    wire [15:0] signal_select_213;
    wire [9:0] signal_select_214;
    wire signal_select_215;
    wire signal_select_216;
    wire signal_select_217;
    wire signal_select_218;
    wire [2:0] signal_select_219;
    wire signal_select_220;
    wire [7:0] signal_select_221;
    wire [7:0] signal_select_222;
    wire [15:0] signal_select_223;
    wire [15:0] signal_select_224;
    wire [15:0] signal_select_225;
    wire signal_select_226;
    wire signal_select_227;
    wire signal_select_228;
    wire signal_select_229;
    wire [15:0] signal_select_230;
    wire signal_select_231;
    wire signal_select_232;
    wire signal_select_233;
    wire [15:0] signal_select_234;
    wire [15:0] signal_select_235;
    wire [2:0] signal_select_236;
    wire [15:0] signal_select_237;
    wire [15:0] signal_select_238;
    wire [15:0] signal_select_239;
    wire [15:0] signal_select_240;
    wire [9:0] signal_select_241;
    wire signal_select_242;
    wire signal_select_243;
    wire signal_select_244;
    wire [4:0] signal_select_245;
    wire [15:0] signal_select_246;
    wire [15:0] signal_select_247;
    wire [4:0] signal_select_248;
    wire [15:0] signal_select_249;
    wire [15:0] signal_select_250;
    wire signal_select_251;
    wire [4:0] signal_select_252;
    wire [15:0] signal_select_253;
    wire [15:0] signal_select_254;
    wire [15:0] signal_select_255;
    wire [15:0] signal_select_256;
    wire [15:0] signal_select_257;
    wire signal_select_258;
    wire [4:0] signal_select_259;
    wire [15:0] signal_select_260;
    wire [15:0] signal_select_261;
    wire [15:0] signal_select_262;
    wire [15:0] signal_select_263;
    wire [15:0] signal_select_264;
    wire signal_select_265;
    wire [4:0] signal_select_266;
    wire [15:0] signal_select_267;
    wire [15:0] signal_select_268;
    wire [15:0] signal_select_269;
    wire [15:0] signal_select_270;
    wire [15:0] signal_select_271;
    wire signal_select_272;
    wire [4:0] signal_select_273;
    wire [15:0] signal_select_274;
    wire [15:0] signal_select_275;
    wire [15:0] signal_select_276;
    wire [15:0] signal_select_277;
    wire [15:0] signal_select_278;
    wire signal_select_279;
    wire [4:0] signal_select_280;
    wire [15:0] signal_select_281;
    wire [15:0] signal_select_282;
    wire [15:0] signal_select_283;
    wire [15:0] signal_select_284;
    wire [15:0] signal_select_285;
    wire signal_select_286;
    wire [4:0] signal_select_287;
    wire [15:0] signal_select_288;
    wire [15:0] signal_select_289;
    wire [15:0] signal_select_290;
    wire [15:0] signal_select_291;
    wire [15:0] signal_select_292;
    wire signal_select_293;
    wire [4:0] signal_select_294;
    wire [15:0] signal_select_295;
    wire [15:0] signal_select_296;
    wire [15:0] signal_select_297;
    wire [15:0] signal_select_298;
    wire [15:0] signal_select_299;
    wire signal_select_300;
    wire [4:0] signal_select_301;
    wire [15:0] signal_select_302;
    wire [15:0] signal_select_303;
    wire [15:0] signal_select_304;
    wire [15:0] signal_select_305;
    wire [15:0] signal_select_306;
    wire [31:0] signal_select_307;
    wire [2:0] signal_select_308;
    wire signal_select_309;
    wire [2:0] signal_select_310;
    wire [2:0] signal_select_311;
    wire [2:0] signal_select_312;
    wire [2:0] signal_select_313;
    wire [2:0] signal_select_314;
    wire [2:0] signal_select_315;
    wire [2:0] signal_select_316;
    wire [2:0] signal_select_317;
    wire [2:0] signal_select_318;
    wire [2:0] signal_select_319;
    wire [2:0] signal_select_320;
    wire [2:0] signal_select_321;
    wire [2:0] signal_select_322;
    wire [2:0] signal_select_323;
    wire [2:0] signal_select_324;
    wire [2:0] signal_select_325;
    wire [3:0] signal_select_326;
    wire [7:0] signal_select_327;
    wire [7:0] signal_select_328;
    wire [15:0] signal_select_329;
    wire [15:0] signal_select_330;
    wire [15:0] signal_select_331;
    wire [15:0] signal_select_332;
    wire [31:0] signal_select_333;
    wire [7:0] signal_select_334;
    wire signal_select_335;
    wire signal_and;
    wire [15:0] signal_select_336;
    reg [15:0] program_flops_0[0:15];
    wire [15:0] signal_mem_read_port;
    wire signal_select_337;
    wire signal_and_1;
    wire [15:0] signal_select_338;
    reg [15:0] program_flops_1[0:15];
    wire [3:0] signal_select_339;
    wire [15:0] signal_mem_read_port_1;
    wire [31:0] signal_cat;
    wire [15:0] signal_const;
    wire [7:0] signal_const_2;
    wire signal_const_3;
    wire [15:0] signal_const_8;
    wire [15:0] signal_select_340;
    wire signal_not;
    wire signal_select_341;
    wire [15:0] signal_inst;
    wire [15:0] signal_wire;
    wire [31:0] signal_select_342;
    wire [15:0] signal_select_343;
    wire signal_not_1;
    wire [1:0] signal_select_344;
    wire signal_select_345;
    wire vdd;
    wire block_clock;
    wire [15:0] signal_inst_1;
    wire [15:0] signal_wire_1;
    wire [31:0] block_word;
    wire [3:0] signal_const_18;
    wire [9:0] signal_select_346;
    wire [7:0] address;
    wire [3:0] signal_select_347;
    wire in_flops;
    wire [31:0] signal_mux;
    reg [31:0] signal_reg;
    wire [31:0] signal_wire_2;
    wire [31:0] signal_wire_3;
    wire [11:0] signal_wire_4;
    wire signal_wire_5;
    wire signal_wire_6;
    wire [15:0] signal_wire_7;
    wire signal_wire_8;
    wire signal_wire_9;
    wire [2780:0] signal_inst_2;
    wire [15:0] signal_select_348;
    assign signal_select = signal_inst_2[2780:2780];
    assign signal_select_1 = signal_inst_2[2779:2778];
    assign signal_select_2 = signal_inst_2[2777:2775];
    assign signal_select_3 = signal_inst_2[2774:2774];
    assign signal_select_4 = signal_inst_2[2773:2767];
    assign signal_select_5 = signal_inst_2[2766:2760];
    assign signal_select_6 = signal_inst_2[2759:2753];
    assign signal_select_7 = signal_inst_2[2752:2746];
    assign signal_select_8 = signal_inst_2[2745:2739];
    assign signal_select_9 = signal_inst_2[2738:2732];
    assign signal_select_10 = signal_inst_2[2731:2725];
    assign signal_select_11 = signal_inst_2[2724:2718];
    assign signal_select_12 = signal_inst_2[2717:2710];
    assign signal_select_13 = signal_inst_2[2709:2707];
    assign signal_select_14 = signal_inst_2[2706:2704];
    assign signal_select_15 = signal_inst_2[2703:2701];
    assign signal_select_16 = signal_inst_2[2700:2698];
    assign signal_select_17 = signal_inst_2[2697:2695];
    assign signal_select_18 = signal_inst_2[2694:2692];
    assign signal_select_19 = signal_inst_2[2691:2689];
    assign signal_select_20 = signal_inst_2[2688:2686];
    assign signal_select_21 = signal_inst_2[2685:2683];
    assign signal_select_22 = signal_inst_2[2682:2680];
    assign signal_select_23 = signal_inst_2[2679:2677];
    assign signal_select_24 = signal_inst_2[2676:2674];
    assign signal_select_25 = signal_inst_2[2673:2671];
    assign signal_select_26 = signal_inst_2[2670:2668];
    assign signal_select_27 = signal_inst_2[2667:2665];
    assign signal_select_28 = signal_inst_2[2664:2662];
    assign signal_select_29 = signal_inst_2[2661:2661];
    assign signal_select_30 = signal_inst_2[2660:2658];
    assign signal_select_31 = signal_inst_2[2657:2657];
    assign signal_select_32 = signal_inst_2[2656:2649];
    assign signal_select_33 = signal_inst_2[2648:2641];
    assign signal_select_34 = signal_inst_2[2640:2625];
    assign signal_select_35 = signal_inst_2[2624:2609];
    assign signal_select_36 = signal_inst_2[2608:2593];
    assign signal_select_37 = signal_inst_2[2592:2592];
    assign signal_select_38 = signal_inst_2[2591:2591];
    assign signal_select_39 = signal_inst_2[2590:2590];
    assign signal_select_40 = signal_inst_2[2589:2589];
    assign signal_select_41 = signal_inst_2[2588:2573];
    assign signal_select_42 = signal_inst_2[2572:2572];
    assign signal_select_43 = signal_inst_2[2571:2571];
    assign signal_select_44 = signal_inst_2[2570:2570];
    assign signal_select_45 = signal_inst_2[2569:2554];
    assign signal_select_46 = signal_inst_2[2553:2538];
    assign signal_select_47 = signal_inst_2[2537:2535];
    assign signal_select_48 = signal_inst_2[2534:2519];
    assign signal_select_49 = signal_inst_2[2518:2503];
    assign signal_select_50 = signal_inst_2[2502:2487];
    assign signal_select_51 = signal_inst_2[2486:2471];
    assign signal_select_52 = signal_inst_2[2470:2461];
    assign signal_select_53 = signal_inst_2[2460:2460];
    assign signal_select_54 = signal_inst_2[2459:2459];
    assign signal_select_55 = signal_inst_2[2458:2458];
    assign signal_select_56 = signal_inst_2[2457:2457];
    assign signal_select_57 = signal_inst_2[2456:2454];
    assign signal_select_58 = signal_inst_2[2453:2453];
    assign signal_select_59 = signal_inst_2[2452:2445];
    assign signal_select_60 = signal_inst_2[2444:2437];
    assign signal_select_61 = signal_inst_2[2436:2421];
    assign signal_select_62 = signal_inst_2[2420:2405];
    assign signal_select_63 = signal_inst_2[2404:2389];
    assign signal_select_64 = signal_inst_2[2388:2388];
    assign signal_select_65 = signal_inst_2[2387:2387];
    assign signal_select_66 = signal_inst_2[2386:2386];
    assign signal_select_67 = signal_inst_2[2385:2385];
    assign signal_select_68 = signal_inst_2[2384:2369];
    assign signal_select_69 = signal_inst_2[2368:2368];
    assign signal_select_70 = signal_inst_2[2367:2367];
    assign signal_select_71 = signal_inst_2[2366:2366];
    assign signal_select_72 = signal_inst_2[2365:2350];
    assign signal_select_73 = signal_inst_2[2349:2334];
    assign signal_select_74 = signal_inst_2[2333:2331];
    assign signal_select_75 = signal_inst_2[2330:2315];
    assign signal_select_76 = signal_inst_2[2314:2299];
    assign signal_select_77 = signal_inst_2[2298:2283];
    assign signal_select_78 = signal_inst_2[2282:2267];
    assign signal_select_79 = signal_inst_2[2266:2257];
    assign signal_select_80 = signal_inst_2[2256:2256];
    assign signal_select_81 = signal_inst_2[2255:2255];
    assign signal_select_82 = signal_inst_2[2254:2254];
    assign signal_select_83 = signal_inst_2[2253:2253];
    assign signal_select_84 = signal_inst_2[2252:2250];
    assign signal_select_85 = signal_inst_2[2249:2249];
    assign signal_select_86 = signal_inst_2[2248:2241];
    assign signal_select_87 = signal_inst_2[2240:2233];
    assign signal_select_88 = signal_inst_2[2232:2217];
    assign signal_select_89 = signal_inst_2[2216:2201];
    assign signal_select_90 = signal_inst_2[2200:2185];
    assign signal_select_91 = signal_inst_2[2184:2184];
    assign signal_select_92 = signal_inst_2[2183:2183];
    assign signal_select_93 = signal_inst_2[2182:2182];
    assign signal_select_94 = signal_inst_2[2181:2181];
    assign signal_select_95 = signal_inst_2[2180:2165];
    assign signal_select_96 = signal_inst_2[2164:2164];
    assign signal_select_97 = signal_inst_2[2163:2163];
    assign signal_select_98 = signal_inst_2[2162:2162];
    assign signal_select_99 = signal_inst_2[2161:2146];
    assign signal_select_100 = signal_inst_2[2145:2130];
    assign signal_select_101 = signal_inst_2[2129:2127];
    assign signal_select_102 = signal_inst_2[2126:2111];
    assign signal_select_103 = signal_inst_2[2110:2095];
    assign signal_select_104 = signal_inst_2[2094:2079];
    assign signal_select_105 = signal_inst_2[2078:2063];
    assign signal_select_106 = signal_inst_2[2062:2053];
    assign signal_select_107 = signal_inst_2[2052:2052];
    assign signal_select_108 = signal_inst_2[2051:2051];
    assign signal_select_109 = signal_inst_2[2050:2050];
    assign signal_select_110 = signal_inst_2[2049:2049];
    assign signal_select_111 = signal_inst_2[2048:2046];
    assign signal_select_112 = signal_inst_2[2045:2045];
    assign signal_select_113 = signal_inst_2[2044:2037];
    assign signal_select_114 = signal_inst_2[2036:2029];
    assign signal_select_115 = signal_inst_2[2028:2013];
    assign signal_select_116 = signal_inst_2[2012:1997];
    assign signal_select_117 = signal_inst_2[1996:1981];
    assign signal_select_118 = signal_inst_2[1980:1980];
    assign signal_select_119 = signal_inst_2[1979:1979];
    assign signal_select_120 = signal_inst_2[1978:1978];
    assign signal_select_121 = signal_inst_2[1977:1977];
    assign signal_select_122 = signal_inst_2[1976:1961];
    assign signal_select_123 = signal_inst_2[1960:1960];
    assign signal_select_124 = signal_inst_2[1959:1959];
    assign signal_select_125 = signal_inst_2[1958:1958];
    assign signal_select_126 = signal_inst_2[1957:1942];
    assign signal_select_127 = signal_inst_2[1941:1926];
    assign signal_select_128 = signal_inst_2[1925:1923];
    assign signal_select_129 = signal_inst_2[1922:1907];
    assign signal_select_130 = signal_inst_2[1906:1891];
    assign signal_select_131 = signal_inst_2[1890:1875];
    assign signal_select_132 = signal_inst_2[1874:1859];
    assign signal_select_133 = signal_inst_2[1858:1849];
    assign signal_select_134 = signal_inst_2[1848:1848];
    assign signal_select_135 = signal_inst_2[1847:1847];
    assign signal_select_136 = signal_inst_2[1846:1846];
    assign signal_select_137 = signal_inst_2[1845:1845];
    assign signal_select_138 = signal_inst_2[1844:1842];
    assign signal_select_139 = signal_inst_2[1841:1841];
    assign signal_select_140 = signal_inst_2[1840:1833];
    assign signal_select_141 = signal_inst_2[1832:1825];
    assign signal_select_142 = signal_inst_2[1824:1809];
    assign signal_select_143 = signal_inst_2[1808:1793];
    assign signal_select_144 = signal_inst_2[1792:1777];
    assign signal_select_145 = signal_inst_2[1776:1776];
    assign signal_select_146 = signal_inst_2[1775:1775];
    assign signal_select_147 = signal_inst_2[1774:1774];
    assign signal_select_148 = signal_inst_2[1773:1773];
    assign signal_select_149 = signal_inst_2[1772:1757];
    assign signal_select_150 = signal_inst_2[1756:1756];
    assign signal_select_151 = signal_inst_2[1755:1755];
    assign signal_select_152 = signal_inst_2[1754:1754];
    assign signal_select_153 = signal_inst_2[1753:1738];
    assign signal_select_154 = signal_inst_2[1737:1722];
    assign signal_select_155 = signal_inst_2[1721:1719];
    assign signal_select_156 = signal_inst_2[1718:1703];
    assign signal_select_157 = signal_inst_2[1702:1687];
    assign signal_select_158 = signal_inst_2[1686:1671];
    assign signal_select_159 = signal_inst_2[1670:1655];
    assign signal_select_160 = signal_inst_2[1654:1645];
    assign signal_select_161 = signal_inst_2[1644:1644];
    assign signal_select_162 = signal_inst_2[1643:1643];
    assign signal_select_163 = signal_inst_2[1642:1642];
    assign signal_select_164 = signal_inst_2[1641:1641];
    assign signal_select_165 = signal_inst_2[1640:1638];
    assign signal_select_166 = signal_inst_2[1637:1637];
    assign signal_select_167 = signal_inst_2[1636:1629];
    assign signal_select_168 = signal_inst_2[1628:1621];
    assign signal_select_169 = signal_inst_2[1620:1605];
    assign signal_select_170 = signal_inst_2[1604:1589];
    assign signal_select_171 = signal_inst_2[1588:1573];
    assign signal_select_172 = signal_inst_2[1572:1572];
    assign signal_select_173 = signal_inst_2[1571:1571];
    assign signal_select_174 = signal_inst_2[1570:1570];
    assign signal_select_175 = signal_inst_2[1569:1569];
    assign signal_select_176 = signal_inst_2[1568:1553];
    assign signal_select_177 = signal_inst_2[1552:1552];
    assign signal_select_178 = signal_inst_2[1551:1551];
    assign signal_select_179 = signal_inst_2[1550:1550];
    assign signal_select_180 = signal_inst_2[1549:1534];
    assign signal_select_181 = signal_inst_2[1533:1518];
    assign signal_select_182 = signal_inst_2[1517:1515];
    assign signal_select_183 = signal_inst_2[1514:1499];
    assign signal_select_184 = signal_inst_2[1498:1483];
    assign signal_select_185 = signal_inst_2[1482:1467];
    assign signal_select_186 = signal_inst_2[1466:1451];
    assign signal_select_187 = signal_inst_2[1450:1441];
    assign signal_select_188 = signal_inst_2[1440:1440];
    assign signal_select_189 = signal_inst_2[1439:1439];
    assign signal_select_190 = signal_inst_2[1438:1438];
    assign signal_select_191 = signal_inst_2[1437:1437];
    assign signal_select_192 = signal_inst_2[1436:1434];
    assign signal_select_193 = signal_inst_2[1433:1433];
    assign signal_select_194 = signal_inst_2[1432:1425];
    assign signal_select_195 = signal_inst_2[1424:1417];
    assign signal_select_196 = signal_inst_2[1416:1401];
    assign signal_select_197 = signal_inst_2[1400:1385];
    assign signal_select_198 = signal_inst_2[1384:1369];
    assign signal_select_199 = signal_inst_2[1368:1368];
    assign signal_select_200 = signal_inst_2[1367:1367];
    assign signal_select_201 = signal_inst_2[1366:1366];
    assign signal_select_202 = signal_inst_2[1365:1365];
    assign signal_select_203 = signal_inst_2[1364:1349];
    assign signal_select_204 = signal_inst_2[1348:1348];
    assign signal_select_205 = signal_inst_2[1347:1347];
    assign signal_select_206 = signal_inst_2[1346:1346];
    assign signal_select_207 = signal_inst_2[1345:1330];
    assign signal_select_208 = signal_inst_2[1329:1314];
    assign signal_select_209 = signal_inst_2[1313:1311];
    assign signal_select_210 = signal_inst_2[1310:1295];
    assign signal_select_211 = signal_inst_2[1294:1279];
    assign signal_select_212 = signal_inst_2[1278:1263];
    assign signal_select_213 = signal_inst_2[1262:1247];
    assign signal_select_214 = signal_inst_2[1246:1237];
    assign signal_select_215 = signal_inst_2[1236:1236];
    assign signal_select_216 = signal_inst_2[1235:1235];
    assign signal_select_217 = signal_inst_2[1234:1234];
    assign signal_select_218 = signal_inst_2[1233:1233];
    assign signal_select_219 = signal_inst_2[1232:1230];
    assign signal_select_220 = signal_inst_2[1229:1229];
    assign signal_select_221 = signal_inst_2[1228:1221];
    assign signal_select_222 = signal_inst_2[1220:1213];
    assign signal_select_223 = signal_inst_2[1212:1197];
    assign signal_select_224 = signal_inst_2[1196:1181];
    assign signal_select_225 = signal_inst_2[1180:1165];
    assign signal_select_226 = signal_inst_2[1164:1164];
    assign signal_select_227 = signal_inst_2[1163:1163];
    assign signal_select_228 = signal_inst_2[1162:1162];
    assign signal_select_229 = signal_inst_2[1161:1161];
    assign signal_select_230 = signal_inst_2[1160:1145];
    assign signal_select_231 = signal_inst_2[1144:1144];
    assign signal_select_232 = signal_inst_2[1143:1143];
    assign signal_select_233 = signal_inst_2[1142:1142];
    assign signal_select_234 = signal_inst_2[1141:1126];
    assign signal_select_235 = signal_inst_2[1125:1110];
    assign signal_select_236 = signal_inst_2[1109:1107];
    assign signal_select_237 = signal_inst_2[1106:1091];
    assign signal_select_238 = signal_inst_2[1090:1075];
    assign signal_select_239 = signal_inst_2[1074:1059];
    assign signal_select_240 = signal_inst_2[1058:1043];
    assign signal_select_241 = signal_inst_2[1042:1033];
    assign signal_select_242 = signal_inst_2[1032:1032];
    assign signal_select_243 = signal_inst_2[1031:1031];
    assign signal_select_244 = signal_inst_2[1030:1030];
    assign signal_select_245 = signal_inst_2[1029:1025];
    assign signal_select_246 = signal_inst_2[1024:1009];
    assign signal_select_247 = signal_inst_2[1008:993];
    assign signal_select_248 = signal_inst_2[992:988];
    assign signal_select_249 = signal_inst_2[987:972];
    assign signal_select_250 = signal_inst_2[971:956];
    assign signal_select_251 = signal_inst_2[955:955];
    assign signal_select_252 = signal_inst_2[954:950];
    assign signal_select_253 = signal_inst_2[949:934];
    assign signal_select_254 = signal_inst_2[933:918];
    assign signal_select_255 = signal_inst_2[917:902];
    assign signal_select_256 = signal_inst_2[901:886];
    assign signal_select_257 = signal_inst_2[885:870];
    assign signal_select_258 = signal_inst_2[869:869];
    assign signal_select_259 = signal_inst_2[868:864];
    assign signal_select_260 = signal_inst_2[863:848];
    assign signal_select_261 = signal_inst_2[847:832];
    assign signal_select_262 = signal_inst_2[831:816];
    assign signal_select_263 = signal_inst_2[815:800];
    assign signal_select_264 = signal_inst_2[799:784];
    assign signal_select_265 = signal_inst_2[783:783];
    assign signal_select_266 = signal_inst_2[782:778];
    assign signal_select_267 = signal_inst_2[777:762];
    assign signal_select_268 = signal_inst_2[761:746];
    assign signal_select_269 = signal_inst_2[745:730];
    assign signal_select_270 = signal_inst_2[729:714];
    assign signal_select_271 = signal_inst_2[713:698];
    assign signal_select_272 = signal_inst_2[697:697];
    assign signal_select_273 = signal_inst_2[696:692];
    assign signal_select_274 = signal_inst_2[691:676];
    assign signal_select_275 = signal_inst_2[675:660];
    assign signal_select_276 = signal_inst_2[659:644];
    assign signal_select_277 = signal_inst_2[643:628];
    assign signal_select_278 = signal_inst_2[627:612];
    assign signal_select_279 = signal_inst_2[611:611];
    assign signal_select_280 = signal_inst_2[610:606];
    assign signal_select_281 = signal_inst_2[605:590];
    assign signal_select_282 = signal_inst_2[589:574];
    assign signal_select_283 = signal_inst_2[573:558];
    assign signal_select_284 = signal_inst_2[557:542];
    assign signal_select_285 = signal_inst_2[541:526];
    assign signal_select_286 = signal_inst_2[525:525];
    assign signal_select_287 = signal_inst_2[524:520];
    assign signal_select_288 = signal_inst_2[519:504];
    assign signal_select_289 = signal_inst_2[503:488];
    assign signal_select_290 = signal_inst_2[487:472];
    assign signal_select_291 = signal_inst_2[471:456];
    assign signal_select_292 = signal_inst_2[455:440];
    assign signal_select_293 = signal_inst_2[439:439];
    assign signal_select_294 = signal_inst_2[438:434];
    assign signal_select_295 = signal_inst_2[433:418];
    assign signal_select_296 = signal_inst_2[417:402];
    assign signal_select_297 = signal_inst_2[401:386];
    assign signal_select_298 = signal_inst_2[385:370];
    assign signal_select_299 = signal_inst_2[369:354];
    assign signal_select_300 = signal_inst_2[353:353];
    assign signal_select_301 = signal_inst_2[352:348];
    assign signal_select_302 = signal_inst_2[347:332];
    assign signal_select_303 = signal_inst_2[331:316];
    assign signal_select_304 = signal_inst_2[315:300];
    assign signal_select_305 = signal_inst_2[299:284];
    assign signal_select_306 = signal_inst_2[283:268];
    assign signal_select_307 = signal_inst_2[267:236];
    assign signal_select_308 = signal_inst_2[235:233];
    assign signal_select_309 = signal_inst_2[232:232];
    assign signal_select_310 = signal_inst_2[231:229];
    assign signal_select_311 = signal_inst_2[228:226];
    assign signal_select_312 = signal_inst_2[225:223];
    assign signal_select_313 = signal_inst_2[222:220];
    assign signal_select_314 = signal_inst_2[219:217];
    assign signal_select_315 = signal_inst_2[216:214];
    assign signal_select_316 = signal_inst_2[213:211];
    assign signal_select_317 = signal_inst_2[210:208];
    assign signal_select_318 = signal_inst_2[207:205];
    assign signal_select_319 = signal_inst_2[204:202];
    assign signal_select_320 = signal_inst_2[201:199];
    assign signal_select_321 = signal_inst_2[198:196];
    assign signal_select_322 = signal_inst_2[195:193];
    assign signal_select_323 = signal_inst_2[192:190];
    assign signal_select_324 = signal_inst_2[189:187];
    assign signal_select_325 = signal_inst_2[186:184];
    assign signal_select_326 = signal_inst_2[183:180];
    assign signal_select_327 = signal_inst_2[179:172];
    assign signal_select_328 = signal_inst_2[171:164];
    assign signal_select_329 = signal_inst_2[163:148];
    assign signal_select_330 = signal_inst_2[147:132];
    assign signal_select_331 = signal_inst_2[131:116];
    assign signal_select_332 = signal_inst_2[115:100];
    assign signal_select_333 = signal_inst_2[55:24];
    assign signal_select_334 = signal_inst_2[23:16];
    assign signal_select_335 = signal_select_344[0:0];
    assign signal_and = signal_select_335 & in_flops;
    assign signal_select_336 = signal_select_342[15:0];
    always @(posedge signal_wire_9) begin
        if (signal_and)
            program_flops_0[signal_select_339] <= signal_select_336;
    end
    assign signal_mem_read_port = program_flops_0[signal_select_339];
    assign signal_select_337 = signal_select_344[1:1];
    assign signal_and_1 = signal_select_337 & in_flops;
    assign signal_select_338 = signal_select_342[31:16];
    always @(posedge signal_wire_9) begin
        if (signal_and_1)
            program_flops_1[signal_select_339] <= signal_select_338;
    end
    assign signal_select_339 = address[3:0];
    assign signal_mem_read_port_1 = program_flops_1[signal_select_339];
    assign signal_cat = { signal_mem_read_port_1,
                          signal_mem_read_port };
    assign signal_const = 16'b0000000000000000;
    assign signal_const_2 = 8'b00000000;
    assign signal_const_3 = 1'b0;
    assign signal_const_8 = 16'b1111111111111111;
    assign signal_select_340 = signal_select_342[15:0];
    assign signal_not = ~ signal_select_341;
    assign signal_select_341 = signal_select_344[0:0];
    RM_IHPSG13_1P_256x16_c2_bm_bist
        program_block_0
        ( .A_CLK(block_clock),
          .A_MEN(vdd),
          .A_WEN(signal_select_341),
          .A_REN(signal_not),
          .A_ADDR(address),
          .A_DIN(signal_select_340),
          .A_DLY(vdd),
          .A_BM(signal_const_8),
          .A_BIST_CLK(signal_const_3),
          .A_BIST_EN(signal_const_3),
          .A_BIST_MEN(signal_const_3),
          .A_BIST_WEN(signal_const_3),
          .A_BIST_REN(signal_const_3),
          .A_BIST_ADDR(signal_const_2),
          .A_BIST_DIN(signal_const),
          .A_BIST_BM(signal_const),
          .A_DOUT(signal_inst[15:0]) );
    assign signal_wire = signal_inst;
    assign signal_select_342 = signal_inst_2[99:68];
    assign signal_select_343 = signal_select_342[31:16];
    assign signal_not_1 = ~ signal_select_345;
    assign signal_select_344 = signal_inst_2[67:66];
    assign signal_select_345 = signal_select_344[1:1];
    assign vdd = 1'b1;
    assign block_clock = ~ signal_wire_9;
    RM_IHPSG13_1P_256x16_c2_bm_bist
        program_block_1
        ( .A_CLK(block_clock),
          .A_MEN(vdd),
          .A_WEN(signal_select_345),
          .A_REN(signal_not_1),
          .A_ADDR(address),
          .A_DIN(signal_select_343),
          .A_DLY(vdd),
          .A_BM(signal_const_8),
          .A_BIST_CLK(signal_const_3),
          .A_BIST_EN(signal_const_3),
          .A_BIST_MEN(signal_const_3),
          .A_BIST_WEN(signal_const_3),
          .A_BIST_REN(signal_const_3),
          .A_BIST_ADDR(signal_const_2),
          .A_BIST_DIN(signal_const),
          .A_BIST_BM(signal_const),
          .A_DOUT(signal_inst_1[15:0]) );
    assign signal_wire_1 = signal_inst_1;
    assign block_word = { signal_wire_1,
                          signal_wire };
    assign signal_const_18 = 4'b0000;
    assign signal_select_346 = signal_inst_2[65:56];
    assign address = signal_select_346[7:0];
    assign signal_select_347 = address[7:4];
    assign in_flops = signal_select_347 == signal_const_18;
    assign signal_mux = in_flops ? signal_cat : block_word;
    always @(posedge signal_wire_9) begin
        signal_reg <= signal_mux;
    end
    assign signal_wire_2 = signal_reg;
    assign signal_wire_3 = host$wdata;
    assign signal_wire_4 = host$addr;
    assign signal_wire_5 = host$write;
    assign signal_wire_6 = host$valid;
    assign signal_wire_7 = pins;
    assign signal_wire_8 = reset;
    assign signal_wire_9 = clock;
    engine
        engine
        ( .clock(signal_wire_9),
          .reset(signal_wire_8),
          .pins(signal_wire_7),
          .host$valid(signal_wire_6),
          .host$write(signal_wire_5),
          .host$addr(signal_wire_4),
          .host$wdata(signal_wire_3),
          .program_rdata(signal_wire_2),
          .pin_out(signal_inst_2[15:0]),
          .pin_oe(signal_inst_2[23:16]),
          .host_rdata(signal_inst_2[55:24]),
          .program$addr(signal_inst_2[65:56]),
          .program$write(signal_inst_2[67:66]),
          .program$wdata(signal_inst_2[99:68]),
          .state$sync0(signal_inst_2[115:100]),
          .state$pin_in(signal_inst_2[131:116]),
          .state$prev_in(signal_inst_2[147:132]),
          .state$pin_out(signal_inst_2[163:148]),
          .state$pin_oe(signal_inst_2[171:164]),
          .state$open_drain(signal_inst_2[179:172]),
          .state$slot(signal_inst_2[183:180]),
          .state$slot_table_0(signal_inst_2[186:184]),
          .state$slot_table_1(signal_inst_2[189:187]),
          .state$slot_table_2(signal_inst_2[192:190]),
          .state$slot_table_3(signal_inst_2[195:193]),
          .state$slot_table_4(signal_inst_2[198:196]),
          .state$slot_table_5(signal_inst_2[201:199]),
          .state$slot_table_6(signal_inst_2[204:202]),
          .state$slot_table_7(signal_inst_2[207:205]),
          .state$slot_table_8(signal_inst_2[210:208]),
          .state$slot_table_9(signal_inst_2[213:211]),
          .state$slot_table_10(signal_inst_2[216:214]),
          .state$slot_table_11(signal_inst_2[219:217]),
          .state$slot_table_12(signal_inst_2[222:220]),
          .state$slot_table_13(signal_inst_2[225:223]),
          .state$slot_table_14(signal_inst_2[228:226]),
          .state$slot_table_15(signal_inst_2[231:229]),
          .state$ex_valid(signal_inst_2[232:232]),
          .state$ex_thread(signal_inst_2[235:233]),
          .state$ex_instr(signal_inst_2[267:236]),
          .state$clocks$limit_0(signal_inst_2[283:268]),
          .state$clocks$ctrl_0(signal_inst_2[299:284]),
          .state$clocks$phase_0(signal_inst_2[315:300]),
          .state$clocks$count_0(signal_inst_2[331:316]),
          .state$clocks$capture_0(signal_inst_2[347:332]),
          .state$clocks$out_0(signal_inst_2[352:348]),
          .state$clocks$level_0(signal_inst_2[353:353]),
          .state$clocks$limit_1(signal_inst_2[369:354]),
          .state$clocks$ctrl_1(signal_inst_2[385:370]),
          .state$clocks$phase_1(signal_inst_2[401:386]),
          .state$clocks$count_1(signal_inst_2[417:402]),
          .state$clocks$capture_1(signal_inst_2[433:418]),
          .state$clocks$out_1(signal_inst_2[438:434]),
          .state$clocks$level_1(signal_inst_2[439:439]),
          .state$clocks$limit_2(signal_inst_2[455:440]),
          .state$clocks$ctrl_2(signal_inst_2[471:456]),
          .state$clocks$phase_2(signal_inst_2[487:472]),
          .state$clocks$count_2(signal_inst_2[503:488]),
          .state$clocks$capture_2(signal_inst_2[519:504]),
          .state$clocks$out_2(signal_inst_2[524:520]),
          .state$clocks$level_2(signal_inst_2[525:525]),
          .state$clocks$limit_3(signal_inst_2[541:526]),
          .state$clocks$ctrl_3(signal_inst_2[557:542]),
          .state$clocks$phase_3(signal_inst_2[573:558]),
          .state$clocks$count_3(signal_inst_2[589:574]),
          .state$clocks$capture_3(signal_inst_2[605:590]),
          .state$clocks$out_3(signal_inst_2[610:606]),
          .state$clocks$level_3(signal_inst_2[611:611]),
          .state$clocks$limit_4(signal_inst_2[627:612]),
          .state$clocks$ctrl_4(signal_inst_2[643:628]),
          .state$clocks$phase_4(signal_inst_2[659:644]),
          .state$clocks$count_4(signal_inst_2[675:660]),
          .state$clocks$capture_4(signal_inst_2[691:676]),
          .state$clocks$out_4(signal_inst_2[696:692]),
          .state$clocks$level_4(signal_inst_2[697:697]),
          .state$clocks$limit_5(signal_inst_2[713:698]),
          .state$clocks$ctrl_5(signal_inst_2[729:714]),
          .state$clocks$phase_5(signal_inst_2[745:730]),
          .state$clocks$count_5(signal_inst_2[761:746]),
          .state$clocks$capture_5(signal_inst_2[777:762]),
          .state$clocks$out_5(signal_inst_2[782:778]),
          .state$clocks$level_5(signal_inst_2[783:783]),
          .state$clocks$limit_6(signal_inst_2[799:784]),
          .state$clocks$ctrl_6(signal_inst_2[815:800]),
          .state$clocks$phase_6(signal_inst_2[831:816]),
          .state$clocks$count_6(signal_inst_2[847:832]),
          .state$clocks$capture_6(signal_inst_2[863:848]),
          .state$clocks$out_6(signal_inst_2[868:864]),
          .state$clocks$level_6(signal_inst_2[869:869]),
          .state$clocks$limit_7(signal_inst_2[885:870]),
          .state$clocks$ctrl_7(signal_inst_2[901:886]),
          .state$clocks$phase_7(signal_inst_2[917:902]),
          .state$clocks$count_7(signal_inst_2[933:918]),
          .state$clocks$capture_7(signal_inst_2[949:934]),
          .state$clocks$out_7(signal_inst_2[954:950]),
          .state$clocks$level_7(signal_inst_2[955:955]),
          .state$crcs$value_0(signal_inst_2[971:956]),
          .state$crcs$poly_0(signal_inst_2[987:972]),
          .state$crcs$ctrl_0(signal_inst_2[992:988]),
          .state$crcs$value_1(signal_inst_2[1008:993]),
          .state$crcs$poly_1(signal_inst_2[1024:1009]),
          .state$crcs$ctrl_1(signal_inst_2[1029:1025]),
          .state$threads$enabled_0(signal_inst_2[1030:1030]),
          .state$threads$halted_0(signal_inst_2[1031:1031]),
          .state$threads$fault_0(signal_inst_2[1032:1032]),
          .state$threads$pc_0(signal_inst_2[1042:1033]),
          .state$threads$regs_0_0(signal_inst_2[1058:1043]),
          .state$threads$regs_1_0(signal_inst_2[1074:1059]),
          .state$threads$regs_2_0(signal_inst_2[1090:1075]),
          .state$threads$regs_3_0(signal_inst_2[1106:1091]),
          .state$threads$clock_0(signal_inst_2[1109:1107]),
          .state$threads$elapsed_0(signal_inst_2[1125:1110]),
          .state$threads$target_0(signal_inst_2[1141:1126]),
          .state$threads$armed_0(signal_inst_2[1142:1142]),
          .state$threads$sealed_0(signal_inst_2[1143:1143]),
          .state$threads$next_valid_0(signal_inst_2[1144:1144]),
          .state$threads$next_dur_0(signal_inst_2[1160:1145]),
          .state$threads$fresh_0(signal_inst_2[1161:1161]),
          .state$threads$relaxed_0(signal_inst_2[1162:1162]),
          .state$threads$overrun_0(signal_inst_2[1163:1163]),
          .state$threads$ev_0(signal_inst_2[1164:1164]),
          .state$threads$snapshot_0(signal_inst_2[1180:1165]),
          .state$threads$staged$value_0(signal_inst_2[1196:1181]),
          .state$threads$staged$mask_0(signal_inst_2[1212:1197]),
          .state$threads$staged$oe_0(signal_inst_2[1220:1213]),
          .state$threads$staged$oe_mask_0(signal_inst_2[1228:1221]),
          .state$threads$staged$clock_valid_0(signal_inst_2[1229:1229]),
          .state$threads$staged$clock_0(signal_inst_2[1232:1230]),
          .state$threads$staged$restart_0(signal_inst_2[1233:1233]),
          .state$threads$enabled_1(signal_inst_2[1234:1234]),
          .state$threads$halted_1(signal_inst_2[1235:1235]),
          .state$threads$fault_1(signal_inst_2[1236:1236]),
          .state$threads$pc_1(signal_inst_2[1246:1237]),
          .state$threads$regs_0_1(signal_inst_2[1262:1247]),
          .state$threads$regs_1_1(signal_inst_2[1278:1263]),
          .state$threads$regs_2_1(signal_inst_2[1294:1279]),
          .state$threads$regs_3_1(signal_inst_2[1310:1295]),
          .state$threads$clock_1(signal_inst_2[1313:1311]),
          .state$threads$elapsed_1(signal_inst_2[1329:1314]),
          .state$threads$target_1(signal_inst_2[1345:1330]),
          .state$threads$armed_1(signal_inst_2[1346:1346]),
          .state$threads$sealed_1(signal_inst_2[1347:1347]),
          .state$threads$next_valid_1(signal_inst_2[1348:1348]),
          .state$threads$next_dur_1(signal_inst_2[1364:1349]),
          .state$threads$fresh_1(signal_inst_2[1365:1365]),
          .state$threads$relaxed_1(signal_inst_2[1366:1366]),
          .state$threads$overrun_1(signal_inst_2[1367:1367]),
          .state$threads$ev_1(signal_inst_2[1368:1368]),
          .state$threads$snapshot_1(signal_inst_2[1384:1369]),
          .state$threads$staged$value_1(signal_inst_2[1400:1385]),
          .state$threads$staged$mask_1(signal_inst_2[1416:1401]),
          .state$threads$staged$oe_1(signal_inst_2[1424:1417]),
          .state$threads$staged$oe_mask_1(signal_inst_2[1432:1425]),
          .state$threads$staged$clock_valid_1(signal_inst_2[1433:1433]),
          .state$threads$staged$clock_1(signal_inst_2[1436:1434]),
          .state$threads$staged$restart_1(signal_inst_2[1437:1437]),
          .state$threads$enabled_2(signal_inst_2[1438:1438]),
          .state$threads$halted_2(signal_inst_2[1439:1439]),
          .state$threads$fault_2(signal_inst_2[1440:1440]),
          .state$threads$pc_2(signal_inst_2[1450:1441]),
          .state$threads$regs_0_2(signal_inst_2[1466:1451]),
          .state$threads$regs_1_2(signal_inst_2[1482:1467]),
          .state$threads$regs_2_2(signal_inst_2[1498:1483]),
          .state$threads$regs_3_2(signal_inst_2[1514:1499]),
          .state$threads$clock_2(signal_inst_2[1517:1515]),
          .state$threads$elapsed_2(signal_inst_2[1533:1518]),
          .state$threads$target_2(signal_inst_2[1549:1534]),
          .state$threads$armed_2(signal_inst_2[1550:1550]),
          .state$threads$sealed_2(signal_inst_2[1551:1551]),
          .state$threads$next_valid_2(signal_inst_2[1552:1552]),
          .state$threads$next_dur_2(signal_inst_2[1568:1553]),
          .state$threads$fresh_2(signal_inst_2[1569:1569]),
          .state$threads$relaxed_2(signal_inst_2[1570:1570]),
          .state$threads$overrun_2(signal_inst_2[1571:1571]),
          .state$threads$ev_2(signal_inst_2[1572:1572]),
          .state$threads$snapshot_2(signal_inst_2[1588:1573]),
          .state$threads$staged$value_2(signal_inst_2[1604:1589]),
          .state$threads$staged$mask_2(signal_inst_2[1620:1605]),
          .state$threads$staged$oe_2(signal_inst_2[1628:1621]),
          .state$threads$staged$oe_mask_2(signal_inst_2[1636:1629]),
          .state$threads$staged$clock_valid_2(signal_inst_2[1637:1637]),
          .state$threads$staged$clock_2(signal_inst_2[1640:1638]),
          .state$threads$staged$restart_2(signal_inst_2[1641:1641]),
          .state$threads$enabled_3(signal_inst_2[1642:1642]),
          .state$threads$halted_3(signal_inst_2[1643:1643]),
          .state$threads$fault_3(signal_inst_2[1644:1644]),
          .state$threads$pc_3(signal_inst_2[1654:1645]),
          .state$threads$regs_0_3(signal_inst_2[1670:1655]),
          .state$threads$regs_1_3(signal_inst_2[1686:1671]),
          .state$threads$regs_2_3(signal_inst_2[1702:1687]),
          .state$threads$regs_3_3(signal_inst_2[1718:1703]),
          .state$threads$clock_3(signal_inst_2[1721:1719]),
          .state$threads$elapsed_3(signal_inst_2[1737:1722]),
          .state$threads$target_3(signal_inst_2[1753:1738]),
          .state$threads$armed_3(signal_inst_2[1754:1754]),
          .state$threads$sealed_3(signal_inst_2[1755:1755]),
          .state$threads$next_valid_3(signal_inst_2[1756:1756]),
          .state$threads$next_dur_3(signal_inst_2[1772:1757]),
          .state$threads$fresh_3(signal_inst_2[1773:1773]),
          .state$threads$relaxed_3(signal_inst_2[1774:1774]),
          .state$threads$overrun_3(signal_inst_2[1775:1775]),
          .state$threads$ev_3(signal_inst_2[1776:1776]),
          .state$threads$snapshot_3(signal_inst_2[1792:1777]),
          .state$threads$staged$value_3(signal_inst_2[1808:1793]),
          .state$threads$staged$mask_3(signal_inst_2[1824:1809]),
          .state$threads$staged$oe_3(signal_inst_2[1832:1825]),
          .state$threads$staged$oe_mask_3(signal_inst_2[1840:1833]),
          .state$threads$staged$clock_valid_3(signal_inst_2[1841:1841]),
          .state$threads$staged$clock_3(signal_inst_2[1844:1842]),
          .state$threads$staged$restart_3(signal_inst_2[1845:1845]),
          .state$threads$enabled_4(signal_inst_2[1846:1846]),
          .state$threads$halted_4(signal_inst_2[1847:1847]),
          .state$threads$fault_4(signal_inst_2[1848:1848]),
          .state$threads$pc_4(signal_inst_2[1858:1849]),
          .state$threads$regs_0_4(signal_inst_2[1874:1859]),
          .state$threads$regs_1_4(signal_inst_2[1890:1875]),
          .state$threads$regs_2_4(signal_inst_2[1906:1891]),
          .state$threads$regs_3_4(signal_inst_2[1922:1907]),
          .state$threads$clock_4(signal_inst_2[1925:1923]),
          .state$threads$elapsed_4(signal_inst_2[1941:1926]),
          .state$threads$target_4(signal_inst_2[1957:1942]),
          .state$threads$armed_4(signal_inst_2[1958:1958]),
          .state$threads$sealed_4(signal_inst_2[1959:1959]),
          .state$threads$next_valid_4(signal_inst_2[1960:1960]),
          .state$threads$next_dur_4(signal_inst_2[1976:1961]),
          .state$threads$fresh_4(signal_inst_2[1977:1977]),
          .state$threads$relaxed_4(signal_inst_2[1978:1978]),
          .state$threads$overrun_4(signal_inst_2[1979:1979]),
          .state$threads$ev_4(signal_inst_2[1980:1980]),
          .state$threads$snapshot_4(signal_inst_2[1996:1981]),
          .state$threads$staged$value_4(signal_inst_2[2012:1997]),
          .state$threads$staged$mask_4(signal_inst_2[2028:2013]),
          .state$threads$staged$oe_4(signal_inst_2[2036:2029]),
          .state$threads$staged$oe_mask_4(signal_inst_2[2044:2037]),
          .state$threads$staged$clock_valid_4(signal_inst_2[2045:2045]),
          .state$threads$staged$clock_4(signal_inst_2[2048:2046]),
          .state$threads$staged$restart_4(signal_inst_2[2049:2049]),
          .state$threads$enabled_5(signal_inst_2[2050:2050]),
          .state$threads$halted_5(signal_inst_2[2051:2051]),
          .state$threads$fault_5(signal_inst_2[2052:2052]),
          .state$threads$pc_5(signal_inst_2[2062:2053]),
          .state$threads$regs_0_5(signal_inst_2[2078:2063]),
          .state$threads$regs_1_5(signal_inst_2[2094:2079]),
          .state$threads$regs_2_5(signal_inst_2[2110:2095]),
          .state$threads$regs_3_5(signal_inst_2[2126:2111]),
          .state$threads$clock_5(signal_inst_2[2129:2127]),
          .state$threads$elapsed_5(signal_inst_2[2145:2130]),
          .state$threads$target_5(signal_inst_2[2161:2146]),
          .state$threads$armed_5(signal_inst_2[2162:2162]),
          .state$threads$sealed_5(signal_inst_2[2163:2163]),
          .state$threads$next_valid_5(signal_inst_2[2164:2164]),
          .state$threads$next_dur_5(signal_inst_2[2180:2165]),
          .state$threads$fresh_5(signal_inst_2[2181:2181]),
          .state$threads$relaxed_5(signal_inst_2[2182:2182]),
          .state$threads$overrun_5(signal_inst_2[2183:2183]),
          .state$threads$ev_5(signal_inst_2[2184:2184]),
          .state$threads$snapshot_5(signal_inst_2[2200:2185]),
          .state$threads$staged$value_5(signal_inst_2[2216:2201]),
          .state$threads$staged$mask_5(signal_inst_2[2232:2217]),
          .state$threads$staged$oe_5(signal_inst_2[2240:2233]),
          .state$threads$staged$oe_mask_5(signal_inst_2[2248:2241]),
          .state$threads$staged$clock_valid_5(signal_inst_2[2249:2249]),
          .state$threads$staged$clock_5(signal_inst_2[2252:2250]),
          .state$threads$staged$restart_5(signal_inst_2[2253:2253]),
          .state$threads$enabled_6(signal_inst_2[2254:2254]),
          .state$threads$halted_6(signal_inst_2[2255:2255]),
          .state$threads$fault_6(signal_inst_2[2256:2256]),
          .state$threads$pc_6(signal_inst_2[2266:2257]),
          .state$threads$regs_0_6(signal_inst_2[2282:2267]),
          .state$threads$regs_1_6(signal_inst_2[2298:2283]),
          .state$threads$regs_2_6(signal_inst_2[2314:2299]),
          .state$threads$regs_3_6(signal_inst_2[2330:2315]),
          .state$threads$clock_6(signal_inst_2[2333:2331]),
          .state$threads$elapsed_6(signal_inst_2[2349:2334]),
          .state$threads$target_6(signal_inst_2[2365:2350]),
          .state$threads$armed_6(signal_inst_2[2366:2366]),
          .state$threads$sealed_6(signal_inst_2[2367:2367]),
          .state$threads$next_valid_6(signal_inst_2[2368:2368]),
          .state$threads$next_dur_6(signal_inst_2[2384:2369]),
          .state$threads$fresh_6(signal_inst_2[2385:2385]),
          .state$threads$relaxed_6(signal_inst_2[2386:2386]),
          .state$threads$overrun_6(signal_inst_2[2387:2387]),
          .state$threads$ev_6(signal_inst_2[2388:2388]),
          .state$threads$snapshot_6(signal_inst_2[2404:2389]),
          .state$threads$staged$value_6(signal_inst_2[2420:2405]),
          .state$threads$staged$mask_6(signal_inst_2[2436:2421]),
          .state$threads$staged$oe_6(signal_inst_2[2444:2437]),
          .state$threads$staged$oe_mask_6(signal_inst_2[2452:2445]),
          .state$threads$staged$clock_valid_6(signal_inst_2[2453:2453]),
          .state$threads$staged$clock_6(signal_inst_2[2456:2454]),
          .state$threads$staged$restart_6(signal_inst_2[2457:2457]),
          .state$threads$enabled_7(signal_inst_2[2458:2458]),
          .state$threads$halted_7(signal_inst_2[2459:2459]),
          .state$threads$fault_7(signal_inst_2[2460:2460]),
          .state$threads$pc_7(signal_inst_2[2470:2461]),
          .state$threads$regs_0_7(signal_inst_2[2486:2471]),
          .state$threads$regs_1_7(signal_inst_2[2502:2487]),
          .state$threads$regs_2_7(signal_inst_2[2518:2503]),
          .state$threads$regs_3_7(signal_inst_2[2534:2519]),
          .state$threads$clock_7(signal_inst_2[2537:2535]),
          .state$threads$elapsed_7(signal_inst_2[2553:2538]),
          .state$threads$target_7(signal_inst_2[2569:2554]),
          .state$threads$armed_7(signal_inst_2[2570:2570]),
          .state$threads$sealed_7(signal_inst_2[2571:2571]),
          .state$threads$next_valid_7(signal_inst_2[2572:2572]),
          .state$threads$next_dur_7(signal_inst_2[2588:2573]),
          .state$threads$fresh_7(signal_inst_2[2589:2589]),
          .state$threads$relaxed_7(signal_inst_2[2590:2590]),
          .state$threads$overrun_7(signal_inst_2[2591:2591]),
          .state$threads$ev_7(signal_inst_2[2592:2592]),
          .state$threads$snapshot_7(signal_inst_2[2608:2593]),
          .state$threads$staged$value_7(signal_inst_2[2624:2609]),
          .state$threads$staged$mask_7(signal_inst_2[2640:2625]),
          .state$threads$staged$oe_7(signal_inst_2[2648:2641]),
          .state$threads$staged$oe_mask_7(signal_inst_2[2656:2649]),
          .state$threads$staged$clock_valid_7(signal_inst_2[2657:2657]),
          .state$threads$staged$clock_7(signal_inst_2[2660:2658]),
          .state$threads$staged$restart_7(signal_inst_2[2661:2661]),
          .state$to_thread_count_0(signal_inst_2[2664:2662]),
          .state$to_thread_count_1(signal_inst_2[2667:2665]),
          .state$to_thread_count_2(signal_inst_2[2670:2668]),
          .state$to_thread_count_3(signal_inst_2[2673:2671]),
          .state$to_thread_count_4(signal_inst_2[2676:2674]),
          .state$to_thread_count_5(signal_inst_2[2679:2677]),
          .state$to_thread_count_6(signal_inst_2[2682:2680]),
          .state$to_thread_count_7(signal_inst_2[2685:2683]),
          .state$to_host_count_0(signal_inst_2[2688:2686]),
          .state$to_host_count_1(signal_inst_2[2691:2689]),
          .state$to_host_count_2(signal_inst_2[2694:2692]),
          .state$to_host_count_3(signal_inst_2[2697:2695]),
          .state$to_host_count_4(signal_inst_2[2700:2698]),
          .state$to_host_count_5(signal_inst_2[2703:2701]),
          .state$to_host_count_6(signal_inst_2[2706:2704]),
          .state$to_host_count_7(signal_inst_2[2709:2707]),
          .state$lost(signal_inst_2[2717:2710]),
          .state$bases_0(signal_inst_2[2724:2718]),
          .state$bases_1(signal_inst_2[2731:2725]),
          .state$bases_2(signal_inst_2[2738:2732]),
          .state$bases_3(signal_inst_2[2745:2739]),
          .state$bases_4(signal_inst_2[2752:2746]),
          .state$bases_5(signal_inst_2[2759:2753]),
          .state$bases_6(signal_inst_2[2766:2760]),
          .state$bases_7(signal_inst_2[2773:2767]),
          .state$load_valid(signal_inst_2[2774:2774]),
          .state$load_thread(signal_inst_2[2777:2775]),
          .state$load_reg(signal_inst_2[2779:2778]),
          .state$load_high_half(signal_inst_2[2780:2780]) );
    assign signal_select_348 = signal_inst_2[15:0];
    assign pin_out = signal_select_348;
    assign pin_oe = signal_select_334;
    assign host_rdata = signal_select_333;
    assign state$sync0 = signal_select_332;
    assign state$pin_in = signal_select_331;
    assign state$prev_in = signal_select_330;
    assign state$pin_out = signal_select_329;
    assign state$pin_oe = signal_select_328;
    assign state$open_drain = signal_select_327;
    assign state$slot = signal_select_326;
    assign state$slot_table_0 = signal_select_325;
    assign state$slot_table_1 = signal_select_324;
    assign state$slot_table_2 = signal_select_323;
    assign state$slot_table_3 = signal_select_322;
    assign state$slot_table_4 = signal_select_321;
    assign state$slot_table_5 = signal_select_320;
    assign state$slot_table_6 = signal_select_319;
    assign state$slot_table_7 = signal_select_318;
    assign state$slot_table_8 = signal_select_317;
    assign state$slot_table_9 = signal_select_316;
    assign state$slot_table_10 = signal_select_315;
    assign state$slot_table_11 = signal_select_314;
    assign state$slot_table_12 = signal_select_313;
    assign state$slot_table_13 = signal_select_312;
    assign state$slot_table_14 = signal_select_311;
    assign state$slot_table_15 = signal_select_310;
    assign state$ex_valid = signal_select_309;
    assign state$ex_thread = signal_select_308;
    assign state$ex_instr = signal_select_307;
    assign state$clocks$limit_0 = signal_select_306;
    assign state$clocks$ctrl_0 = signal_select_305;
    assign state$clocks$phase_0 = signal_select_304;
    assign state$clocks$count_0 = signal_select_303;
    assign state$clocks$capture_0 = signal_select_302;
    assign state$clocks$out_0 = signal_select_301;
    assign state$clocks$level_0 = signal_select_300;
    assign state$clocks$limit_1 = signal_select_299;
    assign state$clocks$ctrl_1 = signal_select_298;
    assign state$clocks$phase_1 = signal_select_297;
    assign state$clocks$count_1 = signal_select_296;
    assign state$clocks$capture_1 = signal_select_295;
    assign state$clocks$out_1 = signal_select_294;
    assign state$clocks$level_1 = signal_select_293;
    assign state$clocks$limit_2 = signal_select_292;
    assign state$clocks$ctrl_2 = signal_select_291;
    assign state$clocks$phase_2 = signal_select_290;
    assign state$clocks$count_2 = signal_select_289;
    assign state$clocks$capture_2 = signal_select_288;
    assign state$clocks$out_2 = signal_select_287;
    assign state$clocks$level_2 = signal_select_286;
    assign state$clocks$limit_3 = signal_select_285;
    assign state$clocks$ctrl_3 = signal_select_284;
    assign state$clocks$phase_3 = signal_select_283;
    assign state$clocks$count_3 = signal_select_282;
    assign state$clocks$capture_3 = signal_select_281;
    assign state$clocks$out_3 = signal_select_280;
    assign state$clocks$level_3 = signal_select_279;
    assign state$clocks$limit_4 = signal_select_278;
    assign state$clocks$ctrl_4 = signal_select_277;
    assign state$clocks$phase_4 = signal_select_276;
    assign state$clocks$count_4 = signal_select_275;
    assign state$clocks$capture_4 = signal_select_274;
    assign state$clocks$out_4 = signal_select_273;
    assign state$clocks$level_4 = signal_select_272;
    assign state$clocks$limit_5 = signal_select_271;
    assign state$clocks$ctrl_5 = signal_select_270;
    assign state$clocks$phase_5 = signal_select_269;
    assign state$clocks$count_5 = signal_select_268;
    assign state$clocks$capture_5 = signal_select_267;
    assign state$clocks$out_5 = signal_select_266;
    assign state$clocks$level_5 = signal_select_265;
    assign state$clocks$limit_6 = signal_select_264;
    assign state$clocks$ctrl_6 = signal_select_263;
    assign state$clocks$phase_6 = signal_select_262;
    assign state$clocks$count_6 = signal_select_261;
    assign state$clocks$capture_6 = signal_select_260;
    assign state$clocks$out_6 = signal_select_259;
    assign state$clocks$level_6 = signal_select_258;
    assign state$clocks$limit_7 = signal_select_257;
    assign state$clocks$ctrl_7 = signal_select_256;
    assign state$clocks$phase_7 = signal_select_255;
    assign state$clocks$count_7 = signal_select_254;
    assign state$clocks$capture_7 = signal_select_253;
    assign state$clocks$out_7 = signal_select_252;
    assign state$clocks$level_7 = signal_select_251;
    assign state$crcs$value_0 = signal_select_250;
    assign state$crcs$poly_0 = signal_select_249;
    assign state$crcs$ctrl_0 = signal_select_248;
    assign state$crcs$value_1 = signal_select_247;
    assign state$crcs$poly_1 = signal_select_246;
    assign state$crcs$ctrl_1 = signal_select_245;
    assign state$threads$enabled_0 = signal_select_244;
    assign state$threads$halted_0 = signal_select_243;
    assign state$threads$fault_0 = signal_select_242;
    assign state$threads$pc_0 = signal_select_241;
    assign state$threads$regs_0_0 = signal_select_240;
    assign state$threads$regs_1_0 = signal_select_239;
    assign state$threads$regs_2_0 = signal_select_238;
    assign state$threads$regs_3_0 = signal_select_237;
    assign state$threads$clock_0 = signal_select_236;
    assign state$threads$elapsed_0 = signal_select_235;
    assign state$threads$target_0 = signal_select_234;
    assign state$threads$armed_0 = signal_select_233;
    assign state$threads$sealed_0 = signal_select_232;
    assign state$threads$next_valid_0 = signal_select_231;
    assign state$threads$next_dur_0 = signal_select_230;
    assign state$threads$fresh_0 = signal_select_229;
    assign state$threads$relaxed_0 = signal_select_228;
    assign state$threads$overrun_0 = signal_select_227;
    assign state$threads$ev_0 = signal_select_226;
    assign state$threads$snapshot_0 = signal_select_225;
    assign state$threads$staged$value_0 = signal_select_224;
    assign state$threads$staged$mask_0 = signal_select_223;
    assign state$threads$staged$oe_0 = signal_select_222;
    assign state$threads$staged$oe_mask_0 = signal_select_221;
    assign state$threads$staged$clock_valid_0 = signal_select_220;
    assign state$threads$staged$clock_0 = signal_select_219;
    assign state$threads$staged$restart_0 = signal_select_218;
    assign state$threads$enabled_1 = signal_select_217;
    assign state$threads$halted_1 = signal_select_216;
    assign state$threads$fault_1 = signal_select_215;
    assign state$threads$pc_1 = signal_select_214;
    assign state$threads$regs_0_1 = signal_select_213;
    assign state$threads$regs_1_1 = signal_select_212;
    assign state$threads$regs_2_1 = signal_select_211;
    assign state$threads$regs_3_1 = signal_select_210;
    assign state$threads$clock_1 = signal_select_209;
    assign state$threads$elapsed_1 = signal_select_208;
    assign state$threads$target_1 = signal_select_207;
    assign state$threads$armed_1 = signal_select_206;
    assign state$threads$sealed_1 = signal_select_205;
    assign state$threads$next_valid_1 = signal_select_204;
    assign state$threads$next_dur_1 = signal_select_203;
    assign state$threads$fresh_1 = signal_select_202;
    assign state$threads$relaxed_1 = signal_select_201;
    assign state$threads$overrun_1 = signal_select_200;
    assign state$threads$ev_1 = signal_select_199;
    assign state$threads$snapshot_1 = signal_select_198;
    assign state$threads$staged$value_1 = signal_select_197;
    assign state$threads$staged$mask_1 = signal_select_196;
    assign state$threads$staged$oe_1 = signal_select_195;
    assign state$threads$staged$oe_mask_1 = signal_select_194;
    assign state$threads$staged$clock_valid_1 = signal_select_193;
    assign state$threads$staged$clock_1 = signal_select_192;
    assign state$threads$staged$restart_1 = signal_select_191;
    assign state$threads$enabled_2 = signal_select_190;
    assign state$threads$halted_2 = signal_select_189;
    assign state$threads$fault_2 = signal_select_188;
    assign state$threads$pc_2 = signal_select_187;
    assign state$threads$regs_0_2 = signal_select_186;
    assign state$threads$regs_1_2 = signal_select_185;
    assign state$threads$regs_2_2 = signal_select_184;
    assign state$threads$regs_3_2 = signal_select_183;
    assign state$threads$clock_2 = signal_select_182;
    assign state$threads$elapsed_2 = signal_select_181;
    assign state$threads$target_2 = signal_select_180;
    assign state$threads$armed_2 = signal_select_179;
    assign state$threads$sealed_2 = signal_select_178;
    assign state$threads$next_valid_2 = signal_select_177;
    assign state$threads$next_dur_2 = signal_select_176;
    assign state$threads$fresh_2 = signal_select_175;
    assign state$threads$relaxed_2 = signal_select_174;
    assign state$threads$overrun_2 = signal_select_173;
    assign state$threads$ev_2 = signal_select_172;
    assign state$threads$snapshot_2 = signal_select_171;
    assign state$threads$staged$value_2 = signal_select_170;
    assign state$threads$staged$mask_2 = signal_select_169;
    assign state$threads$staged$oe_2 = signal_select_168;
    assign state$threads$staged$oe_mask_2 = signal_select_167;
    assign state$threads$staged$clock_valid_2 = signal_select_166;
    assign state$threads$staged$clock_2 = signal_select_165;
    assign state$threads$staged$restart_2 = signal_select_164;
    assign state$threads$enabled_3 = signal_select_163;
    assign state$threads$halted_3 = signal_select_162;
    assign state$threads$fault_3 = signal_select_161;
    assign state$threads$pc_3 = signal_select_160;
    assign state$threads$regs_0_3 = signal_select_159;
    assign state$threads$regs_1_3 = signal_select_158;
    assign state$threads$regs_2_3 = signal_select_157;
    assign state$threads$regs_3_3 = signal_select_156;
    assign state$threads$clock_3 = signal_select_155;
    assign state$threads$elapsed_3 = signal_select_154;
    assign state$threads$target_3 = signal_select_153;
    assign state$threads$armed_3 = signal_select_152;
    assign state$threads$sealed_3 = signal_select_151;
    assign state$threads$next_valid_3 = signal_select_150;
    assign state$threads$next_dur_3 = signal_select_149;
    assign state$threads$fresh_3 = signal_select_148;
    assign state$threads$relaxed_3 = signal_select_147;
    assign state$threads$overrun_3 = signal_select_146;
    assign state$threads$ev_3 = signal_select_145;
    assign state$threads$snapshot_3 = signal_select_144;
    assign state$threads$staged$value_3 = signal_select_143;
    assign state$threads$staged$mask_3 = signal_select_142;
    assign state$threads$staged$oe_3 = signal_select_141;
    assign state$threads$staged$oe_mask_3 = signal_select_140;
    assign state$threads$staged$clock_valid_3 = signal_select_139;
    assign state$threads$staged$clock_3 = signal_select_138;
    assign state$threads$staged$restart_3 = signal_select_137;
    assign state$threads$enabled_4 = signal_select_136;
    assign state$threads$halted_4 = signal_select_135;
    assign state$threads$fault_4 = signal_select_134;
    assign state$threads$pc_4 = signal_select_133;
    assign state$threads$regs_0_4 = signal_select_132;
    assign state$threads$regs_1_4 = signal_select_131;
    assign state$threads$regs_2_4 = signal_select_130;
    assign state$threads$regs_3_4 = signal_select_129;
    assign state$threads$clock_4 = signal_select_128;
    assign state$threads$elapsed_4 = signal_select_127;
    assign state$threads$target_4 = signal_select_126;
    assign state$threads$armed_4 = signal_select_125;
    assign state$threads$sealed_4 = signal_select_124;
    assign state$threads$next_valid_4 = signal_select_123;
    assign state$threads$next_dur_4 = signal_select_122;
    assign state$threads$fresh_4 = signal_select_121;
    assign state$threads$relaxed_4 = signal_select_120;
    assign state$threads$overrun_4 = signal_select_119;
    assign state$threads$ev_4 = signal_select_118;
    assign state$threads$snapshot_4 = signal_select_117;
    assign state$threads$staged$value_4 = signal_select_116;
    assign state$threads$staged$mask_4 = signal_select_115;
    assign state$threads$staged$oe_4 = signal_select_114;
    assign state$threads$staged$oe_mask_4 = signal_select_113;
    assign state$threads$staged$clock_valid_4 = signal_select_112;
    assign state$threads$staged$clock_4 = signal_select_111;
    assign state$threads$staged$restart_4 = signal_select_110;
    assign state$threads$enabled_5 = signal_select_109;
    assign state$threads$halted_5 = signal_select_108;
    assign state$threads$fault_5 = signal_select_107;
    assign state$threads$pc_5 = signal_select_106;
    assign state$threads$regs_0_5 = signal_select_105;
    assign state$threads$regs_1_5 = signal_select_104;
    assign state$threads$regs_2_5 = signal_select_103;
    assign state$threads$regs_3_5 = signal_select_102;
    assign state$threads$clock_5 = signal_select_101;
    assign state$threads$elapsed_5 = signal_select_100;
    assign state$threads$target_5 = signal_select_99;
    assign state$threads$armed_5 = signal_select_98;
    assign state$threads$sealed_5 = signal_select_97;
    assign state$threads$next_valid_5 = signal_select_96;
    assign state$threads$next_dur_5 = signal_select_95;
    assign state$threads$fresh_5 = signal_select_94;
    assign state$threads$relaxed_5 = signal_select_93;
    assign state$threads$overrun_5 = signal_select_92;
    assign state$threads$ev_5 = signal_select_91;
    assign state$threads$snapshot_5 = signal_select_90;
    assign state$threads$staged$value_5 = signal_select_89;
    assign state$threads$staged$mask_5 = signal_select_88;
    assign state$threads$staged$oe_5 = signal_select_87;
    assign state$threads$staged$oe_mask_5 = signal_select_86;
    assign state$threads$staged$clock_valid_5 = signal_select_85;
    assign state$threads$staged$clock_5 = signal_select_84;
    assign state$threads$staged$restart_5 = signal_select_83;
    assign state$threads$enabled_6 = signal_select_82;
    assign state$threads$halted_6 = signal_select_81;
    assign state$threads$fault_6 = signal_select_80;
    assign state$threads$pc_6 = signal_select_79;
    assign state$threads$regs_0_6 = signal_select_78;
    assign state$threads$regs_1_6 = signal_select_77;
    assign state$threads$regs_2_6 = signal_select_76;
    assign state$threads$regs_3_6 = signal_select_75;
    assign state$threads$clock_6 = signal_select_74;
    assign state$threads$elapsed_6 = signal_select_73;
    assign state$threads$target_6 = signal_select_72;
    assign state$threads$armed_6 = signal_select_71;
    assign state$threads$sealed_6 = signal_select_70;
    assign state$threads$next_valid_6 = signal_select_69;
    assign state$threads$next_dur_6 = signal_select_68;
    assign state$threads$fresh_6 = signal_select_67;
    assign state$threads$relaxed_6 = signal_select_66;
    assign state$threads$overrun_6 = signal_select_65;
    assign state$threads$ev_6 = signal_select_64;
    assign state$threads$snapshot_6 = signal_select_63;
    assign state$threads$staged$value_6 = signal_select_62;
    assign state$threads$staged$mask_6 = signal_select_61;
    assign state$threads$staged$oe_6 = signal_select_60;
    assign state$threads$staged$oe_mask_6 = signal_select_59;
    assign state$threads$staged$clock_valid_6 = signal_select_58;
    assign state$threads$staged$clock_6 = signal_select_57;
    assign state$threads$staged$restart_6 = signal_select_56;
    assign state$threads$enabled_7 = signal_select_55;
    assign state$threads$halted_7 = signal_select_54;
    assign state$threads$fault_7 = signal_select_53;
    assign state$threads$pc_7 = signal_select_52;
    assign state$threads$regs_0_7 = signal_select_51;
    assign state$threads$regs_1_7 = signal_select_50;
    assign state$threads$regs_2_7 = signal_select_49;
    assign state$threads$regs_3_7 = signal_select_48;
    assign state$threads$clock_7 = signal_select_47;
    assign state$threads$elapsed_7 = signal_select_46;
    assign state$threads$target_7 = signal_select_45;
    assign state$threads$armed_7 = signal_select_44;
    assign state$threads$sealed_7 = signal_select_43;
    assign state$threads$next_valid_7 = signal_select_42;
    assign state$threads$next_dur_7 = signal_select_41;
    assign state$threads$fresh_7 = signal_select_40;
    assign state$threads$relaxed_7 = signal_select_39;
    assign state$threads$overrun_7 = signal_select_38;
    assign state$threads$ev_7 = signal_select_37;
    assign state$threads$snapshot_7 = signal_select_36;
    assign state$threads$staged$value_7 = signal_select_35;
    assign state$threads$staged$mask_7 = signal_select_34;
    assign state$threads$staged$oe_7 = signal_select_33;
    assign state$threads$staged$oe_mask_7 = signal_select_32;
    assign state$threads$staged$clock_valid_7 = signal_select_31;
    assign state$threads$staged$clock_7 = signal_select_30;
    assign state$threads$staged$restart_7 = signal_select_29;
    assign state$to_thread_count_0 = signal_select_28;
    assign state$to_thread_count_1 = signal_select_27;
    assign state$to_thread_count_2 = signal_select_26;
    assign state$to_thread_count_3 = signal_select_25;
    assign state$to_thread_count_4 = signal_select_24;
    assign state$to_thread_count_5 = signal_select_23;
    assign state$to_thread_count_6 = signal_select_22;
    assign state$to_thread_count_7 = signal_select_21;
    assign state$to_host_count_0 = signal_select_20;
    assign state$to_host_count_1 = signal_select_19;
    assign state$to_host_count_2 = signal_select_18;
    assign state$to_host_count_3 = signal_select_17;
    assign state$to_host_count_4 = signal_select_16;
    assign state$to_host_count_5 = signal_select_15;
    assign state$to_host_count_6 = signal_select_14;
    assign state$to_host_count_7 = signal_select_13;
    assign state$lost = signal_select_12;
    assign state$bases_0 = signal_select_11;
    assign state$bases_1 = signal_select_10;
    assign state$bases_2 = signal_select_9;
    assign state$bases_3 = signal_select_8;
    assign state$bases_4 = signal_select_7;
    assign state$bases_5 = signal_select_6;
    assign state$bases_6 = signal_select_5;
    assign state$bases_7 = signal_select_4;
    assign state$load_valid = signal_select_3;
    assign state$load_thread = signal_select_2;
    assign state$load_reg = signal_select_1;
    assign state$load_high_half = signal_select;

endmodule
module spi_host (
    clock,
    reset,
    cs_n,
    sck,
    mosi,
    rdata,
    miso,
    active,
    host$valid,
    host$write,
    host$addr,
    host$wdata
);

    input clock;
    input reset;
    input cs_n;
    input sck;
    input mosi;
    input [31:0] rdata;
    output miso;
    output active;
    output host$valid;
    output host$write;
    output [11:0] host$addr;
    output [31:0] host$wdata;

    wire [31:0] signal_const;
    wire [15:0] signal_select;
    wire [15:0] signal_const_1;
    wire [31:0] signal_cat;
    wire [31:0] signal_mux;
    wire [31:0] signal_mux_1;
    reg [31:0] signal_cases;
    wire [31:0] signal_mux_2;
    wire [31:0] signal_wire;
    reg [31:0] host_wdata;
    wire [11:0] signal_const_2;
    wire [11:0] signal_mux_3;
    wire [11:0] signal_mux_4;
    wire signal_const_4;
    wire signal_select_1;
    wire signal_mux_5;
    reg signal_cases_1;
    wire signal_mux_6;
    wire signal_wire_1;
    reg increment;
    wire [10:0] signal_const_5;
    wire [11:0] signal_cat_1;
    wire [11:0] signal_add;
    wire [11:0] signal_mux_7;
    wire [11:0] signal_select_2;
    wire [11:0] signal_mux_8;
    reg [11:0] signal_cases_2;
    wire [11:0] signal_mux_9;
    wire [11:0] signal_wire_2;
    reg [11:0] addr;
    wire [11:0] signal_mux_10;
    reg [11:0] signal_cases_3;
    wire [11:0] signal_mux_11;
    wire [11:0] signal_wire_3;
    reg [11:0] host_addr;
    wire signal_select_3;
    wire signal_mux_12;
    wire signal_wire_4;
    reg flag;
    wire [4:0] signal_const_8;
    wire signal_eq;
    wire signal_eq_1;
    wire signal_and;
    wire signal_and_1;
    wire [30:0] signal_select_4;
    wire [31:0] signal_cat_2;
    reg [31:0] signal_cases_4;
    wire [15:0] signal_select_5;
    wire [31:0] signal_cat_3;
    wire [31:0] signal_wire_5;
    wire [31:0] signal_mux_13;
    wire signal_mux_14;
    wire signal_mux_15;
    reg signal_cases_5;
    wire signal_mux_16;
    wire signal_wire_6;
    reg host_write;
    wire signal_not;
    wire [4:0] signal_const_15;
    wire signal_eq_2;
    wire signal_mux_17;
    wire vdd;
    wire signal_mux_18;
    reg signal_cases_6;
    wire gnd;
    wire signal_mux_19;
    wire signal_wire_7;
    reg host_valid;
    wire signal_and_2;
    reg read_done;
    wire [31:0] signal_mux_20;
    wire [31:0] signal_mux_21;
    wire [31:0] signal_wire_8;
    reg [31:0] shift_out;
    wire signal_select_6;
    wire [1:0] signal_const_16;
    wire [1:0] signal_mux_22;
    wire [1:0] signal_mux_23;
    wire [1:0] signal_const_31;
    wire [1:0] signal_const_23;
    wire signal_select_7;
    wire [1:0] signal_mux_24;
    wire [4:0] signal_const_17;
    wire [4:0] signal_mux_25;
    wire signal_eq_3;
    wire [4:0] signal_mux_26;
    wire signal_eq_4;
    wire [4:0] signal_const_26;
    wire signal_eq_5;
    wire signal_wire_9;
    reg signal_reg;
    reg mosi_0;
    wire [31:0] signal_mux_27;
    wire [31:0] signal_wire_10;
    reg [31:0] shift_in;
    wire [30:0] signal_select_8;
    wire [31:0] signal_cat_4;
    wire signal_select_9;
    wire signal_mux_28;
    reg signal_cases_7;
    wire signal_mux_29;
    wire signal_wire_11;
    reg narrow;
    wire signal_mux_30;
    wire [4:0] signal_mux_31;
    wire [4:0] signal_const_33;
    wire [4:0] signal_add_1;
    wire [4:0] signal_mux_32;
    reg [4:0] signal_cases_8;
    wire [4:0] signal_mux_33;
    wire [4:0] signal_mux_34;
    wire [4:0] signal_wire_12;
    reg [4:0] count;
    wire signal_eq_6;
    wire [1:0] signal_mux_35;
    reg [1:0] signal_cases_9;
    reg signal_reg_1;
    wire signal_not_1;
    wire signal_wire_13;
    reg signal_reg_2;
    reg sck_0;
    wire signal_and_3;
    wire rise;
    wire [1:0] signal_mux_36;
    wire signal_const_38;
    wire signal_wire_14;
    wire signal_wire_15;
    wire signal_wire_16;
    reg signal_reg_3;
    reg signal_reg_4;
    wire active_0;
    wire signal_not_2;
    wire [1:0] signal_mux_37;
    wire [1:0] signal_wire_17;
    (* fsm_encoding="one_hot" *)
    reg [1:0] phase;
    wire [1:0] signal_const_40;
    wire signal_eq_7;
    wire signal_and_4;
    wire signal_or;
    reg signal_reg_5;
    assign signal_const = 32'b00000000000000000000000000000000;
    assign signal_select = signal_cat_4[15:0];
    assign signal_const_1 = 16'b0000000000000000;
    assign signal_cat = { signal_const_1,
                          signal_select };
    assign signal_mux = narrow ? signal_cat : signal_cat_4;
    assign signal_mux_1 = signal_mux_30 ? signal_mux : host_wdata;
    always @* begin
        case (phase)
        2'b01:
            signal_cases <= signal_mux_1;
        default:
            signal_cases <= host_wdata;
        endcase
    end
    assign signal_mux_2 = rise ? signal_cases : host_wdata;
    assign signal_wire = signal_mux_2;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            host_wdata <= signal_const;
        else
            host_wdata <= signal_wire;
    end
    assign signal_const_2 = 12'b000000000000;
    assign signal_mux_3 = signal_eq_2 ? addr : host_addr;
    assign signal_mux_4 = signal_mux_30 ? signal_add : addr;
    assign signal_const_4 = 1'b0;
    assign signal_select_1 = signal_cat_4[13:13];
    assign signal_mux_5 = signal_eq_6 ? signal_select_1 : increment;
    always @* begin
        case (phase)
        2'b00:
            signal_cases_1 <= signal_mux_5;
        default:
            signal_cases_1 <= increment;
        endcase
    end
    assign signal_mux_6 = rise ? signal_cases_1 : increment;
    assign signal_wire_1 = signal_mux_6;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            increment <= signal_const_4;
        else
            increment <= signal_wire_1;
    end
    assign signal_const_5 = 11'b00000000000;
    assign signal_cat_1 = { signal_const_5,
                            increment };
    assign signal_add = addr + signal_cat_1;
    assign signal_mux_7 = signal_mux_30 ? signal_add : addr;
    assign signal_select_2 = signal_cat_4[11:0];
    assign signal_mux_8 = signal_eq_6 ? signal_select_2 : addr;
    always @* begin
        case (phase)
        2'b00:
            signal_cases_2 <= signal_mux_8;
        2'b01:
            signal_cases_2 <= signal_mux_7;
        2'b11:
            signal_cases_2 <= signal_mux_4;
        default:
            signal_cases_2 <= addr;
        endcase
    end
    assign signal_mux_9 = rise ? signal_cases_2 : addr;
    assign signal_wire_2 = signal_mux_9;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            addr <= signal_const_2;
        else
            addr <= signal_wire_2;
    end
    assign signal_mux_10 = signal_mux_30 ? addr : host_addr;
    always @* begin
        case (phase)
        2'b01:
            signal_cases_3 <= signal_mux_10;
        2'b10:
            signal_cases_3 <= signal_mux_3;
        default:
            signal_cases_3 <= host_addr;
        endcase
    end
    assign signal_mux_11 = rise ? signal_cases_3 : host_addr;
    assign signal_wire_3 = signal_mux_11;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            host_addr <= signal_const_2;
        else
            host_addr <= signal_wire_3;
    end
    assign signal_select_3 = signal_wire_5[16:16];
    assign signal_mux_12 = read_done ? signal_select_3 : flag;
    assign signal_wire_4 = signal_mux_12;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            flag <= signal_const_4;
        else
            flag <= signal_wire_4;
    end
    assign signal_const_8 = 5'b00111;
    assign signal_eq = count == signal_const_8;
    assign signal_eq_1 = signal_const_23 == phase;
    assign signal_and = signal_eq_1 & signal_eq;
    assign signal_and_1 = signal_and & flag;
    assign signal_select_4 = shift_out[30:0];
    assign signal_cat_2 = { signal_select_4,
                            signal_const_4 };
    always @* begin
        case (phase)
        2'b11:
            signal_cases_4 <= signal_cat_2;
        default:
            signal_cases_4 <= signal_mux_20;
        endcase
    end
    assign signal_select_5 = signal_wire_5[15:0];
    assign signal_cat_3 = { signal_select_5,
                            signal_const_1 };
    assign signal_wire_5 = rdata;
    assign signal_mux_13 = narrow ? signal_cat_3 : signal_wire_5;
    assign signal_mux_14 = signal_eq_2 ? gnd : host_write;
    assign signal_mux_15 = signal_mux_30 ? vdd : host_write;
    always @* begin
        case (phase)
        2'b01:
            signal_cases_5 <= signal_mux_15;
        2'b10:
            signal_cases_5 <= signal_mux_14;
        default:
            signal_cases_5 <= host_write;
        endcase
    end
    assign signal_mux_16 = rise ? signal_cases_5 : host_write;
    assign signal_wire_6 = signal_mux_16;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            host_write <= signal_const_4;
        else
            host_write <= signal_wire_6;
    end
    assign signal_not = ~ host_write;
    assign signal_const_15 = 5'b00000;
    assign signal_eq_2 = count == signal_const_15;
    assign signal_mux_17 = signal_eq_2 ? vdd : gnd;
    assign vdd = 1'b1;
    assign signal_mux_18 = signal_mux_30 ? vdd : gnd;
    always @* begin
        case (phase)
        2'b01:
            signal_cases_6 <= signal_mux_18;
        2'b10:
            signal_cases_6 <= signal_mux_17;
        default:
            signal_cases_6 <= gnd;
        endcase
    end
    assign gnd = 1'b0;
    assign signal_mux_19 = rise ? signal_cases_6 : gnd;
    assign signal_wire_7 = signal_mux_19;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            host_valid <= signal_const_4;
        else
            host_valid <= signal_wire_7;
    end
    assign signal_and_2 = host_valid & signal_not;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            read_done <= signal_const_4;
        else
            read_done <= signal_and_2;
    end
    assign signal_mux_20 = read_done ? signal_mux_13 : shift_out;
    assign signal_mux_21 = rise ? signal_cases_4 : signal_mux_20;
    assign signal_wire_8 = signal_mux_21;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            shift_out <= signal_const;
        else
            shift_out <= signal_wire_8;
    end
    assign signal_select_6 = shift_out[31:31];
    assign signal_const_16 = 2'b00;
    assign signal_mux_22 = signal_mux_30 ? signal_const_23 : phase;
    assign signal_mux_23 = signal_eq_3 ? signal_const_40 : phase;
    assign signal_const_31 = 2'b01;
    assign signal_const_23 = 2'b10;
    assign signal_select_7 = signal_cat_4[15:15];
    assign signal_mux_24 = signal_select_7 ? signal_const_31 : signal_const_23;
    assign signal_const_17 = 5'b01111;
    assign signal_mux_25 = signal_mux_30 ? signal_const_15 : signal_add_1;
    assign signal_eq_3 = count == signal_const_8;
    assign signal_mux_26 = signal_eq_3 ? signal_const_15 : signal_add_1;
    assign signal_eq_4 = count == signal_const_17;
    assign signal_const_26 = 5'b11111;
    assign signal_eq_5 = count == signal_const_26;
    assign signal_wire_9 = mosi;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            signal_reg <= signal_const_4;
        else
            signal_reg <= signal_wire_9;
    end
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            mosi_0 <= signal_const_4;
        else
            mosi_0 <= signal_reg;
    end
    assign signal_mux_27 = rise ? signal_cat_4 : shift_in;
    assign signal_wire_10 = signal_mux_27;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            shift_in <= signal_const;
        else
            shift_in <= signal_wire_10;
    end
    assign signal_select_8 = shift_in[30:0];
    assign signal_cat_4 = { signal_select_8,
                            mosi_0 };
    assign signal_select_9 = signal_cat_4[14:14];
    assign signal_mux_28 = signal_eq_6 ? signal_select_9 : narrow;
    always @* begin
        case (phase)
        2'b00:
            signal_cases_7 <= signal_mux_28;
        default:
            signal_cases_7 <= narrow;
        endcase
    end
    assign signal_mux_29 = rise ? signal_cases_7 : narrow;
    assign signal_wire_11 = signal_mux_29;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            narrow <= signal_const_4;
        else
            narrow <= signal_wire_11;
    end
    assign signal_mux_30 = narrow ? signal_eq_4 : signal_eq_5;
    assign signal_mux_31 = signal_mux_30 ? signal_const_15 : signal_add_1;
    assign signal_const_33 = 5'b00001;
    assign signal_add_1 = count + signal_const_33;
    assign signal_mux_32 = signal_eq_6 ? signal_const_15 : signal_add_1;
    always @* begin
        case (phase)
        2'b00:
            signal_cases_8 <= signal_mux_32;
        2'b01:
            signal_cases_8 <= signal_mux_31;
        2'b10:
            signal_cases_8 <= signal_mux_26;
        2'b11:
            signal_cases_8 <= signal_mux_25;
        default:
            signal_cases_8 <= signal_add_1;
        endcase
    end
    assign signal_mux_33 = rise ? signal_cases_8 : count;
    assign signal_mux_34 = signal_not_2 ? signal_const_15 : signal_mux_33;
    assign signal_wire_12 = signal_mux_34;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            count <= signal_const_15;
        else
            count <= signal_wire_12;
    end
    assign signal_eq_6 = count == signal_const_17;
    assign signal_mux_35 = signal_eq_6 ? signal_mux_24 : phase;
    always @* begin
        case (phase)
        2'b00:
            signal_cases_9 <= signal_mux_35;
        2'b10:
            signal_cases_9 <= signal_mux_23;
        2'b11:
            signal_cases_9 <= signal_mux_22;
        default:
            signal_cases_9 <= phase;
        endcase
    end
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            signal_reg_1 <= signal_const_4;
        else
            signal_reg_1 <= sck_0;
    end
    assign signal_not_1 = ~ signal_reg_1;
    assign signal_wire_13 = sck;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            signal_reg_2 <= signal_const_4;
        else
            signal_reg_2 <= signal_wire_13;
    end
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            sck_0 <= signal_const_4;
        else
            sck_0 <= signal_reg_2;
    end
    assign signal_and_3 = active_0 & sck_0;
    assign rise = signal_and_3 & signal_not_1;
    assign signal_mux_36 = rise ? signal_cases_9 : phase;
    assign signal_const_38 = 1'b1;
    assign signal_wire_14 = reset;
    assign signal_wire_15 = clock;
    assign signal_wire_16 = cs_n;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            signal_reg_3 <= signal_const_38;
        else
            signal_reg_3 <= signal_wire_16;
    end
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            signal_reg_4 <= signal_const_38;
        else
            signal_reg_4 <= signal_reg_3;
    end
    assign active_0 = ~ signal_reg_4;
    assign signal_not_2 = ~ active_0;
    assign signal_mux_37 = signal_not_2 ? signal_const_16 : signal_mux_36;
    assign signal_wire_17 = signal_mux_37;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            phase <= signal_const_16;
        else
            phase <= signal_wire_17;
    end
    assign signal_const_40 = 2'b11;
    assign signal_eq_7 = signal_const_40 == phase;
    assign signal_and_4 = signal_eq_7 & signal_select_6;
    assign signal_or = signal_and_4 | signal_and_1;
    always @(posedge signal_wire_15 or posedge signal_wire_14) begin
        if (signal_wire_14)
            signal_reg_5 <= signal_const_4;
        else
            signal_reg_5 <= signal_or;
    end
    assign miso = signal_reg_5;
    assign active = active_0;
    assign host$valid = host_valid;
    assign host$write = host_write;
    assign host$addr = host_addr;
    assign host$wdata = host_wdata;

endmodule
module tt_um_sheppylab_protocol_emulator (
    clk,
    rst_n,
    ui_in,
    uio_in,
    ena,
    uo_out,
    uio_out,
    uio_oe
);

    input clk;
    input rst_n;
    input [7:0] ui_in;
    input [7:0] uio_in;
    input ena;
    output [7:0] uo_out;
    output [7:0] uio_out;
    output [7:0] uio_oe;

    wire [7:0] signal_select;
    wire [7:0] signal_select_1;
    wire signal_select_2;
    wire signal_select_3;
    wire signal_select_4;
    wire signal_select_5;
    wire signal_select_6;
    wire signal_select_7;
    wire signal_mux;
    wire signal_select_8;
    wire signal_select_9;
    wire signal_select_10;
    wire [31:0] signal_select_11;
    wire [11:0] signal_select_12;
    wire signal_select_13;
    wire [31:0] signal_select_14;
    wire [31:0] signal_wire;
    wire signal_select_15;
    wire signal_select_16;
    wire signal_select_17;
    wire [47:0] signal_inst;
    wire signal_select_18;
    wire [7:0] signal_wire_1;
    wire [7:0] signal_wire_2;
    wire [15:0] signal_cat;
    wire signal_const;
    wire signal_wire_3;
    wire signal_not;
    wire vdd;
    reg signal_reg;
    reg released;
    wire reset;
    wire signal_wire_4;
    wire [2736:0] signal_inst_1;
    wire [15:0] signal_select_19;
    wire [7:0] signal_select_20;
    wire signal_select_21;
    wire [7:0] signal_cat_1;
    assign signal_select = signal_inst_1[23:16];
    assign signal_select_1 = signal_select_19[7:0];
    assign signal_select_2 = signal_select_20[0:0];
    assign signal_select_3 = signal_select_20[1:1];
    assign signal_select_4 = signal_select_20[2:2];
    assign signal_select_5 = signal_inst[0:0];
    assign signal_select_6 = signal_select_20[3:3];
    assign signal_select_7 = signal_inst[1:1];
    assign signal_mux = signal_select_7 ? signal_select_5 : signal_select_6;
    assign signal_select_8 = signal_select_20[4:4];
    assign signal_select_9 = signal_select_20[5:5];
    assign signal_select_10 = signal_select_20[6:6];
    assign signal_select_11 = signal_inst[47:16];
    assign signal_select_12 = signal_inst[15:4];
    assign signal_select_13 = signal_inst[3:3];
    assign signal_select_14 = signal_inst_1[55:24];
    assign signal_wire = signal_select_14;
    assign signal_select_15 = signal_wire_2[2:2];
    assign signal_select_16 = signal_wire_2[1:1];
    assign signal_select_17 = signal_wire_2[0:0];
    spi_host
        spi_host
        ( .clock(signal_wire_4),
          .reset(reset),
          .cs_n(signal_select_17),
          .sck(signal_select_16),
          .mosi(signal_select_15),
          .rdata(signal_wire),
          .miso(signal_inst[0:0]),
          .active(signal_inst[1:1]),
          .host$valid(signal_inst[2:2]),
          .host$write(signal_inst[3:3]),
          .host$addr(signal_inst[15:4]),
          .host$wdata(signal_inst[47:16]) );
    assign signal_select_18 = signal_inst[2:2];
    assign signal_wire_1 = uio_in;
    assign signal_wire_2 = ui_in;
    assign signal_cat = { signal_wire_2,
                          signal_wire_1 };
    assign signal_const = 1'b0;
    assign signal_wire_3 = rst_n;
    assign signal_not = ~ signal_wire_3;
    assign vdd = 1'b1;
    always @(posedge signal_wire_4 or posedge signal_not) begin
        if (signal_not)
            signal_reg <= signal_const;
        else
            signal_reg <= vdd;
    end
    always @(posedge signal_wire_4 or posedge signal_not) begin
        if (signal_not)
            released <= signal_const;
        else
            released <= signal_reg;
    end
    assign reset = ~ released;
    assign signal_wire_4 = clk;
    machine
        machine
        ( .clock(signal_wire_4),
          .reset(reset),
          .pins(signal_cat),
          .host$valid(signal_select_18),
          .host$write(signal_select_13),
          .host$addr(signal_select_12),
          .host$wdata(signal_select_11),
          .pin_out(signal_inst_1[15:0]),
          .pin_oe(signal_inst_1[23:16]),
          .host_rdata(signal_inst_1[55:24]),
          .state$sync0(signal_inst_1[71:56]),
          .state$pin_in(signal_inst_1[87:72]),
          .state$prev_in(signal_inst_1[103:88]),
          .state$pin_out(signal_inst_1[119:104]),
          .state$pin_oe(signal_inst_1[127:120]),
          .state$open_drain(signal_inst_1[135:128]),
          .state$slot(signal_inst_1[139:136]),
          .state$slot_table_0(signal_inst_1[142:140]),
          .state$slot_table_1(signal_inst_1[145:143]),
          .state$slot_table_2(signal_inst_1[148:146]),
          .state$slot_table_3(signal_inst_1[151:149]),
          .state$slot_table_4(signal_inst_1[154:152]),
          .state$slot_table_5(signal_inst_1[157:155]),
          .state$slot_table_6(signal_inst_1[160:158]),
          .state$slot_table_7(signal_inst_1[163:161]),
          .state$slot_table_8(signal_inst_1[166:164]),
          .state$slot_table_9(signal_inst_1[169:167]),
          .state$slot_table_10(signal_inst_1[172:170]),
          .state$slot_table_11(signal_inst_1[175:173]),
          .state$slot_table_12(signal_inst_1[178:176]),
          .state$slot_table_13(signal_inst_1[181:179]),
          .state$slot_table_14(signal_inst_1[184:182]),
          .state$slot_table_15(signal_inst_1[187:185]),
          .state$ex_valid(signal_inst_1[188:188]),
          .state$ex_thread(signal_inst_1[191:189]),
          .state$ex_instr(signal_inst_1[223:192]),
          .state$clocks$limit_0(signal_inst_1[239:224]),
          .state$clocks$ctrl_0(signal_inst_1[255:240]),
          .state$clocks$phase_0(signal_inst_1[271:256]),
          .state$clocks$count_0(signal_inst_1[287:272]),
          .state$clocks$capture_0(signal_inst_1[303:288]),
          .state$clocks$out_0(signal_inst_1[308:304]),
          .state$clocks$level_0(signal_inst_1[309:309]),
          .state$clocks$limit_1(signal_inst_1[325:310]),
          .state$clocks$ctrl_1(signal_inst_1[341:326]),
          .state$clocks$phase_1(signal_inst_1[357:342]),
          .state$clocks$count_1(signal_inst_1[373:358]),
          .state$clocks$capture_1(signal_inst_1[389:374]),
          .state$clocks$out_1(signal_inst_1[394:390]),
          .state$clocks$level_1(signal_inst_1[395:395]),
          .state$clocks$limit_2(signal_inst_1[411:396]),
          .state$clocks$ctrl_2(signal_inst_1[427:412]),
          .state$clocks$phase_2(signal_inst_1[443:428]),
          .state$clocks$count_2(signal_inst_1[459:444]),
          .state$clocks$capture_2(signal_inst_1[475:460]),
          .state$clocks$out_2(signal_inst_1[480:476]),
          .state$clocks$level_2(signal_inst_1[481:481]),
          .state$clocks$limit_3(signal_inst_1[497:482]),
          .state$clocks$ctrl_3(signal_inst_1[513:498]),
          .state$clocks$phase_3(signal_inst_1[529:514]),
          .state$clocks$count_3(signal_inst_1[545:530]),
          .state$clocks$capture_3(signal_inst_1[561:546]),
          .state$clocks$out_3(signal_inst_1[566:562]),
          .state$clocks$level_3(signal_inst_1[567:567]),
          .state$clocks$limit_4(signal_inst_1[583:568]),
          .state$clocks$ctrl_4(signal_inst_1[599:584]),
          .state$clocks$phase_4(signal_inst_1[615:600]),
          .state$clocks$count_4(signal_inst_1[631:616]),
          .state$clocks$capture_4(signal_inst_1[647:632]),
          .state$clocks$out_4(signal_inst_1[652:648]),
          .state$clocks$level_4(signal_inst_1[653:653]),
          .state$clocks$limit_5(signal_inst_1[669:654]),
          .state$clocks$ctrl_5(signal_inst_1[685:670]),
          .state$clocks$phase_5(signal_inst_1[701:686]),
          .state$clocks$count_5(signal_inst_1[717:702]),
          .state$clocks$capture_5(signal_inst_1[733:718]),
          .state$clocks$out_5(signal_inst_1[738:734]),
          .state$clocks$level_5(signal_inst_1[739:739]),
          .state$clocks$limit_6(signal_inst_1[755:740]),
          .state$clocks$ctrl_6(signal_inst_1[771:756]),
          .state$clocks$phase_6(signal_inst_1[787:772]),
          .state$clocks$count_6(signal_inst_1[803:788]),
          .state$clocks$capture_6(signal_inst_1[819:804]),
          .state$clocks$out_6(signal_inst_1[824:820]),
          .state$clocks$level_6(signal_inst_1[825:825]),
          .state$clocks$limit_7(signal_inst_1[841:826]),
          .state$clocks$ctrl_7(signal_inst_1[857:842]),
          .state$clocks$phase_7(signal_inst_1[873:858]),
          .state$clocks$count_7(signal_inst_1[889:874]),
          .state$clocks$capture_7(signal_inst_1[905:890]),
          .state$clocks$out_7(signal_inst_1[910:906]),
          .state$clocks$level_7(signal_inst_1[911:911]),
          .state$crcs$value_0(signal_inst_1[927:912]),
          .state$crcs$poly_0(signal_inst_1[943:928]),
          .state$crcs$ctrl_0(signal_inst_1[948:944]),
          .state$crcs$value_1(signal_inst_1[964:949]),
          .state$crcs$poly_1(signal_inst_1[980:965]),
          .state$crcs$ctrl_1(signal_inst_1[985:981]),
          .state$threads$enabled_0(signal_inst_1[986:986]),
          .state$threads$halted_0(signal_inst_1[987:987]),
          .state$threads$fault_0(signal_inst_1[988:988]),
          .state$threads$pc_0(signal_inst_1[998:989]),
          .state$threads$regs_0_0(signal_inst_1[1014:999]),
          .state$threads$regs_1_0(signal_inst_1[1030:1015]),
          .state$threads$regs_2_0(signal_inst_1[1046:1031]),
          .state$threads$regs_3_0(signal_inst_1[1062:1047]),
          .state$threads$clock_0(signal_inst_1[1065:1063]),
          .state$threads$elapsed_0(signal_inst_1[1081:1066]),
          .state$threads$target_0(signal_inst_1[1097:1082]),
          .state$threads$armed_0(signal_inst_1[1098:1098]),
          .state$threads$sealed_0(signal_inst_1[1099:1099]),
          .state$threads$next_valid_0(signal_inst_1[1100:1100]),
          .state$threads$next_dur_0(signal_inst_1[1116:1101]),
          .state$threads$fresh_0(signal_inst_1[1117:1117]),
          .state$threads$relaxed_0(signal_inst_1[1118:1118]),
          .state$threads$overrun_0(signal_inst_1[1119:1119]),
          .state$threads$ev_0(signal_inst_1[1120:1120]),
          .state$threads$snapshot_0(signal_inst_1[1136:1121]),
          .state$threads$staged$value_0(signal_inst_1[1152:1137]),
          .state$threads$staged$mask_0(signal_inst_1[1168:1153]),
          .state$threads$staged$oe_0(signal_inst_1[1176:1169]),
          .state$threads$staged$oe_mask_0(signal_inst_1[1184:1177]),
          .state$threads$staged$clock_valid_0(signal_inst_1[1185:1185]),
          .state$threads$staged$clock_0(signal_inst_1[1188:1186]),
          .state$threads$staged$restart_0(signal_inst_1[1189:1189]),
          .state$threads$enabled_1(signal_inst_1[1190:1190]),
          .state$threads$halted_1(signal_inst_1[1191:1191]),
          .state$threads$fault_1(signal_inst_1[1192:1192]),
          .state$threads$pc_1(signal_inst_1[1202:1193]),
          .state$threads$regs_0_1(signal_inst_1[1218:1203]),
          .state$threads$regs_1_1(signal_inst_1[1234:1219]),
          .state$threads$regs_2_1(signal_inst_1[1250:1235]),
          .state$threads$regs_3_1(signal_inst_1[1266:1251]),
          .state$threads$clock_1(signal_inst_1[1269:1267]),
          .state$threads$elapsed_1(signal_inst_1[1285:1270]),
          .state$threads$target_1(signal_inst_1[1301:1286]),
          .state$threads$armed_1(signal_inst_1[1302:1302]),
          .state$threads$sealed_1(signal_inst_1[1303:1303]),
          .state$threads$next_valid_1(signal_inst_1[1304:1304]),
          .state$threads$next_dur_1(signal_inst_1[1320:1305]),
          .state$threads$fresh_1(signal_inst_1[1321:1321]),
          .state$threads$relaxed_1(signal_inst_1[1322:1322]),
          .state$threads$overrun_1(signal_inst_1[1323:1323]),
          .state$threads$ev_1(signal_inst_1[1324:1324]),
          .state$threads$snapshot_1(signal_inst_1[1340:1325]),
          .state$threads$staged$value_1(signal_inst_1[1356:1341]),
          .state$threads$staged$mask_1(signal_inst_1[1372:1357]),
          .state$threads$staged$oe_1(signal_inst_1[1380:1373]),
          .state$threads$staged$oe_mask_1(signal_inst_1[1388:1381]),
          .state$threads$staged$clock_valid_1(signal_inst_1[1389:1389]),
          .state$threads$staged$clock_1(signal_inst_1[1392:1390]),
          .state$threads$staged$restart_1(signal_inst_1[1393:1393]),
          .state$threads$enabled_2(signal_inst_1[1394:1394]),
          .state$threads$halted_2(signal_inst_1[1395:1395]),
          .state$threads$fault_2(signal_inst_1[1396:1396]),
          .state$threads$pc_2(signal_inst_1[1406:1397]),
          .state$threads$regs_0_2(signal_inst_1[1422:1407]),
          .state$threads$regs_1_2(signal_inst_1[1438:1423]),
          .state$threads$regs_2_2(signal_inst_1[1454:1439]),
          .state$threads$regs_3_2(signal_inst_1[1470:1455]),
          .state$threads$clock_2(signal_inst_1[1473:1471]),
          .state$threads$elapsed_2(signal_inst_1[1489:1474]),
          .state$threads$target_2(signal_inst_1[1505:1490]),
          .state$threads$armed_2(signal_inst_1[1506:1506]),
          .state$threads$sealed_2(signal_inst_1[1507:1507]),
          .state$threads$next_valid_2(signal_inst_1[1508:1508]),
          .state$threads$next_dur_2(signal_inst_1[1524:1509]),
          .state$threads$fresh_2(signal_inst_1[1525:1525]),
          .state$threads$relaxed_2(signal_inst_1[1526:1526]),
          .state$threads$overrun_2(signal_inst_1[1527:1527]),
          .state$threads$ev_2(signal_inst_1[1528:1528]),
          .state$threads$snapshot_2(signal_inst_1[1544:1529]),
          .state$threads$staged$value_2(signal_inst_1[1560:1545]),
          .state$threads$staged$mask_2(signal_inst_1[1576:1561]),
          .state$threads$staged$oe_2(signal_inst_1[1584:1577]),
          .state$threads$staged$oe_mask_2(signal_inst_1[1592:1585]),
          .state$threads$staged$clock_valid_2(signal_inst_1[1593:1593]),
          .state$threads$staged$clock_2(signal_inst_1[1596:1594]),
          .state$threads$staged$restart_2(signal_inst_1[1597:1597]),
          .state$threads$enabled_3(signal_inst_1[1598:1598]),
          .state$threads$halted_3(signal_inst_1[1599:1599]),
          .state$threads$fault_3(signal_inst_1[1600:1600]),
          .state$threads$pc_3(signal_inst_1[1610:1601]),
          .state$threads$regs_0_3(signal_inst_1[1626:1611]),
          .state$threads$regs_1_3(signal_inst_1[1642:1627]),
          .state$threads$regs_2_3(signal_inst_1[1658:1643]),
          .state$threads$regs_3_3(signal_inst_1[1674:1659]),
          .state$threads$clock_3(signal_inst_1[1677:1675]),
          .state$threads$elapsed_3(signal_inst_1[1693:1678]),
          .state$threads$target_3(signal_inst_1[1709:1694]),
          .state$threads$armed_3(signal_inst_1[1710:1710]),
          .state$threads$sealed_3(signal_inst_1[1711:1711]),
          .state$threads$next_valid_3(signal_inst_1[1712:1712]),
          .state$threads$next_dur_3(signal_inst_1[1728:1713]),
          .state$threads$fresh_3(signal_inst_1[1729:1729]),
          .state$threads$relaxed_3(signal_inst_1[1730:1730]),
          .state$threads$overrun_3(signal_inst_1[1731:1731]),
          .state$threads$ev_3(signal_inst_1[1732:1732]),
          .state$threads$snapshot_3(signal_inst_1[1748:1733]),
          .state$threads$staged$value_3(signal_inst_1[1764:1749]),
          .state$threads$staged$mask_3(signal_inst_1[1780:1765]),
          .state$threads$staged$oe_3(signal_inst_1[1788:1781]),
          .state$threads$staged$oe_mask_3(signal_inst_1[1796:1789]),
          .state$threads$staged$clock_valid_3(signal_inst_1[1797:1797]),
          .state$threads$staged$clock_3(signal_inst_1[1800:1798]),
          .state$threads$staged$restart_3(signal_inst_1[1801:1801]),
          .state$threads$enabled_4(signal_inst_1[1802:1802]),
          .state$threads$halted_4(signal_inst_1[1803:1803]),
          .state$threads$fault_4(signal_inst_1[1804:1804]),
          .state$threads$pc_4(signal_inst_1[1814:1805]),
          .state$threads$regs_0_4(signal_inst_1[1830:1815]),
          .state$threads$regs_1_4(signal_inst_1[1846:1831]),
          .state$threads$regs_2_4(signal_inst_1[1862:1847]),
          .state$threads$regs_3_4(signal_inst_1[1878:1863]),
          .state$threads$clock_4(signal_inst_1[1881:1879]),
          .state$threads$elapsed_4(signal_inst_1[1897:1882]),
          .state$threads$target_4(signal_inst_1[1913:1898]),
          .state$threads$armed_4(signal_inst_1[1914:1914]),
          .state$threads$sealed_4(signal_inst_1[1915:1915]),
          .state$threads$next_valid_4(signal_inst_1[1916:1916]),
          .state$threads$next_dur_4(signal_inst_1[1932:1917]),
          .state$threads$fresh_4(signal_inst_1[1933:1933]),
          .state$threads$relaxed_4(signal_inst_1[1934:1934]),
          .state$threads$overrun_4(signal_inst_1[1935:1935]),
          .state$threads$ev_4(signal_inst_1[1936:1936]),
          .state$threads$snapshot_4(signal_inst_1[1952:1937]),
          .state$threads$staged$value_4(signal_inst_1[1968:1953]),
          .state$threads$staged$mask_4(signal_inst_1[1984:1969]),
          .state$threads$staged$oe_4(signal_inst_1[1992:1985]),
          .state$threads$staged$oe_mask_4(signal_inst_1[2000:1993]),
          .state$threads$staged$clock_valid_4(signal_inst_1[2001:2001]),
          .state$threads$staged$clock_4(signal_inst_1[2004:2002]),
          .state$threads$staged$restart_4(signal_inst_1[2005:2005]),
          .state$threads$enabled_5(signal_inst_1[2006:2006]),
          .state$threads$halted_5(signal_inst_1[2007:2007]),
          .state$threads$fault_5(signal_inst_1[2008:2008]),
          .state$threads$pc_5(signal_inst_1[2018:2009]),
          .state$threads$regs_0_5(signal_inst_1[2034:2019]),
          .state$threads$regs_1_5(signal_inst_1[2050:2035]),
          .state$threads$regs_2_5(signal_inst_1[2066:2051]),
          .state$threads$regs_3_5(signal_inst_1[2082:2067]),
          .state$threads$clock_5(signal_inst_1[2085:2083]),
          .state$threads$elapsed_5(signal_inst_1[2101:2086]),
          .state$threads$target_5(signal_inst_1[2117:2102]),
          .state$threads$armed_5(signal_inst_1[2118:2118]),
          .state$threads$sealed_5(signal_inst_1[2119:2119]),
          .state$threads$next_valid_5(signal_inst_1[2120:2120]),
          .state$threads$next_dur_5(signal_inst_1[2136:2121]),
          .state$threads$fresh_5(signal_inst_1[2137:2137]),
          .state$threads$relaxed_5(signal_inst_1[2138:2138]),
          .state$threads$overrun_5(signal_inst_1[2139:2139]),
          .state$threads$ev_5(signal_inst_1[2140:2140]),
          .state$threads$snapshot_5(signal_inst_1[2156:2141]),
          .state$threads$staged$value_5(signal_inst_1[2172:2157]),
          .state$threads$staged$mask_5(signal_inst_1[2188:2173]),
          .state$threads$staged$oe_5(signal_inst_1[2196:2189]),
          .state$threads$staged$oe_mask_5(signal_inst_1[2204:2197]),
          .state$threads$staged$clock_valid_5(signal_inst_1[2205:2205]),
          .state$threads$staged$clock_5(signal_inst_1[2208:2206]),
          .state$threads$staged$restart_5(signal_inst_1[2209:2209]),
          .state$threads$enabled_6(signal_inst_1[2210:2210]),
          .state$threads$halted_6(signal_inst_1[2211:2211]),
          .state$threads$fault_6(signal_inst_1[2212:2212]),
          .state$threads$pc_6(signal_inst_1[2222:2213]),
          .state$threads$regs_0_6(signal_inst_1[2238:2223]),
          .state$threads$regs_1_6(signal_inst_1[2254:2239]),
          .state$threads$regs_2_6(signal_inst_1[2270:2255]),
          .state$threads$regs_3_6(signal_inst_1[2286:2271]),
          .state$threads$clock_6(signal_inst_1[2289:2287]),
          .state$threads$elapsed_6(signal_inst_1[2305:2290]),
          .state$threads$target_6(signal_inst_1[2321:2306]),
          .state$threads$armed_6(signal_inst_1[2322:2322]),
          .state$threads$sealed_6(signal_inst_1[2323:2323]),
          .state$threads$next_valid_6(signal_inst_1[2324:2324]),
          .state$threads$next_dur_6(signal_inst_1[2340:2325]),
          .state$threads$fresh_6(signal_inst_1[2341:2341]),
          .state$threads$relaxed_6(signal_inst_1[2342:2342]),
          .state$threads$overrun_6(signal_inst_1[2343:2343]),
          .state$threads$ev_6(signal_inst_1[2344:2344]),
          .state$threads$snapshot_6(signal_inst_1[2360:2345]),
          .state$threads$staged$value_6(signal_inst_1[2376:2361]),
          .state$threads$staged$mask_6(signal_inst_1[2392:2377]),
          .state$threads$staged$oe_6(signal_inst_1[2400:2393]),
          .state$threads$staged$oe_mask_6(signal_inst_1[2408:2401]),
          .state$threads$staged$clock_valid_6(signal_inst_1[2409:2409]),
          .state$threads$staged$clock_6(signal_inst_1[2412:2410]),
          .state$threads$staged$restart_6(signal_inst_1[2413:2413]),
          .state$threads$enabled_7(signal_inst_1[2414:2414]),
          .state$threads$halted_7(signal_inst_1[2415:2415]),
          .state$threads$fault_7(signal_inst_1[2416:2416]),
          .state$threads$pc_7(signal_inst_1[2426:2417]),
          .state$threads$regs_0_7(signal_inst_1[2442:2427]),
          .state$threads$regs_1_7(signal_inst_1[2458:2443]),
          .state$threads$regs_2_7(signal_inst_1[2474:2459]),
          .state$threads$regs_3_7(signal_inst_1[2490:2475]),
          .state$threads$clock_7(signal_inst_1[2493:2491]),
          .state$threads$elapsed_7(signal_inst_1[2509:2494]),
          .state$threads$target_7(signal_inst_1[2525:2510]),
          .state$threads$armed_7(signal_inst_1[2526:2526]),
          .state$threads$sealed_7(signal_inst_1[2527:2527]),
          .state$threads$next_valid_7(signal_inst_1[2528:2528]),
          .state$threads$next_dur_7(signal_inst_1[2544:2529]),
          .state$threads$fresh_7(signal_inst_1[2545:2545]),
          .state$threads$relaxed_7(signal_inst_1[2546:2546]),
          .state$threads$overrun_7(signal_inst_1[2547:2547]),
          .state$threads$ev_7(signal_inst_1[2548:2548]),
          .state$threads$snapshot_7(signal_inst_1[2564:2549]),
          .state$threads$staged$value_7(signal_inst_1[2580:2565]),
          .state$threads$staged$mask_7(signal_inst_1[2596:2581]),
          .state$threads$staged$oe_7(signal_inst_1[2604:2597]),
          .state$threads$staged$oe_mask_7(signal_inst_1[2612:2605]),
          .state$threads$staged$clock_valid_7(signal_inst_1[2613:2613]),
          .state$threads$staged$clock_7(signal_inst_1[2616:2614]),
          .state$threads$staged$restart_7(signal_inst_1[2617:2617]),
          .state$to_thread_count_0(signal_inst_1[2620:2618]),
          .state$to_thread_count_1(signal_inst_1[2623:2621]),
          .state$to_thread_count_2(signal_inst_1[2626:2624]),
          .state$to_thread_count_3(signal_inst_1[2629:2627]),
          .state$to_thread_count_4(signal_inst_1[2632:2630]),
          .state$to_thread_count_5(signal_inst_1[2635:2633]),
          .state$to_thread_count_6(signal_inst_1[2638:2636]),
          .state$to_thread_count_7(signal_inst_1[2641:2639]),
          .state$to_host_count_0(signal_inst_1[2644:2642]),
          .state$to_host_count_1(signal_inst_1[2647:2645]),
          .state$to_host_count_2(signal_inst_1[2650:2648]),
          .state$to_host_count_3(signal_inst_1[2653:2651]),
          .state$to_host_count_4(signal_inst_1[2656:2654]),
          .state$to_host_count_5(signal_inst_1[2659:2657]),
          .state$to_host_count_6(signal_inst_1[2662:2660]),
          .state$to_host_count_7(signal_inst_1[2665:2663]),
          .state$lost(signal_inst_1[2673:2666]),
          .state$bases_0(signal_inst_1[2680:2674]),
          .state$bases_1(signal_inst_1[2687:2681]),
          .state$bases_2(signal_inst_1[2694:2688]),
          .state$bases_3(signal_inst_1[2701:2695]),
          .state$bases_4(signal_inst_1[2708:2702]),
          .state$bases_5(signal_inst_1[2715:2709]),
          .state$bases_6(signal_inst_1[2722:2716]),
          .state$bases_7(signal_inst_1[2729:2723]),
          .state$load_valid(signal_inst_1[2730:2730]),
          .state$load_thread(signal_inst_1[2733:2731]),
          .state$load_reg(signal_inst_1[2735:2734]),
          .state$load_high_half(signal_inst_1[2736:2736]) );
    assign signal_select_19 = signal_inst_1[15:0];
    assign signal_select_20 = signal_select_19[15:8];
    assign signal_select_21 = signal_select_20[7:7];
    assign signal_cat_1 = { signal_select_21,
                            signal_select_10,
                            signal_select_9,
                            signal_select_8,
                            signal_mux,
                            signal_select_4,
                            signal_select_3,
                            signal_select_2 };
    assign uo_out = signal_cat_1;
    assign uio_out = signal_select_1;
    assign uio_oe = signal_select;

endmodule
