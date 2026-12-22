// Generated from the Hardcaml sources in hw/ by `make verilog`. Do not edit.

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
    host_write,
    host_run,
    host_pc,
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
    input host_write;
    input host_run;
    input [9:0] host_pc;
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
    wire [2:0] signal_mux_38;
    wire [2:0] signal_wire_22;
    wire [2:0] signal_mux_39;
    wire [2:0] signal_wire_23;
    wire [2:0] signal_mux_40;
    wire [2:0] signal_mux_41;
    wire [2:0] signal_mux_42;
    reg [2:0] signal_reg_10;
    wire [2:0] signal_wire_24;
    wire signal_mux_43;
    wire signal_wire_25;
    wire signal_mux_44;
    wire signal_mux_45;
    wire signal_mux_46;
    reg signal_reg_11;
    wire signal_wire_26;
    wire [15:0] signal_mux_47;
    wire [15:0] signal_wire_27;
    wire [15:0] signal_mux_48;
    wire [15:0] signal_wire_28;
    wire [15:0] signal_mux_49;
    wire [15:0] signal_mux_50;
    reg [15:0] signal_reg_12;
    wire [15:0] signal_wire_29;
    wire signal_and_4;
    wire [15:0] signal_mux_51;
    wire [15:0] signal_mux_52;
    wire [15:0] signal_mux_53;
    reg [15:0] signal_reg_13;
    wire [15:0] signal_wire_30;
    wire [15:0] signal_const_36;
    wire [15:0] signal_mux_54;
    wire [15:0] signal_wire_31;
    wire [15:0] signal_const_40;
    wire signal_eq;
    wire signal_not_3;
    wire signal_or_1;
    wire signal_and_5;
    wire [15:0] signal_mux_55;
    wire [15:0] signal_mux_56;
    wire [15:0] signal_mux_57;
    wire [15:0] signal_mux_58;
    reg [15:0] signal_reg_14;
    wire [15:0] signal_wire_32;
    wire [15:0] signal_add;
    wire signal_eq_1;
    wire signal_select_8;
    wire signal_select_9;
    wire signal_select_10;
    wire signal_select_11;
    wire signal_select_12;
    wire signal_select_13;
    wire signal_select_14;
    wire [7:0] signal_wire_33;
    wire signal_select_15;
    reg signal_mux_59;
    wire tick;
    wire signal_mux_60;
    wire signal_wire_34;
    wire signal_mux_61;
    wire signal_wire_35;
    wire signal_not_4;
    wire signal_and_6;
    wire signal_mux_62;
    wire signal_mux_63;
    reg signal_reg_15;
    wire signal_wire_36;
    wire signal_mux_64;
    wire signal_wire_37;
    wire signal_not_5;
    wire signal_and_7;
    wire signal_mux_65;
    wire signal_mux_66;
    reg signal_reg_16;
    wire signal_wire_38;
    wire signal_and_8;
    wire signal_mux_67;
    wire signal_mux_68;
    wire signal_mux_69;
    reg signal_reg_17;
    wire signal_wire_39;
    wire signal_and_9;
    wire deadline;
    wire commit_0;
    wire signal_and_10;
    wire [2:0] signal_mux_70;
    wire [2:0] signal_mux_71;
    wire [2:0] signal_mux_72;
    reg [2:0] signal_reg_18;
    wire [2:0] signal_wire_40;
    wire [15:0] signal_mux_73;
    wire [15:0] signal_wire_41;
    wire [15:0] signal_mux_74;
    wire [15:0] signal_mux_75;
    reg [15:0] signal_reg_19;
    wire [15:0] signal_wire_42;
    wire [15:0] signal_mux_76;
    wire [15:0] signal_wire_43;
    wire [15:0] signal_mux_77;
    wire [15:0] signal_mux_78;
    reg [15:0] signal_reg_20;
    wire [15:0] signal_wire_44;
    wire [15:0] signal_mux_79;
    wire [15:0] signal_wire_45;
    wire [15:0] signal_mux_80;
    wire [15:0] signal_mux_81;
    reg [15:0] signal_reg_21;
    wire [15:0] signal_wire_46;
    wire [15:0] signal_mux_82;
    wire [15:0] signal_wire_47;
    wire [15:0] signal_mux_83;
    wire [15:0] signal_mux_84;
    reg [15:0] signal_reg_22;
    wire [15:0] signal_wire_48;
    wire [9:0] signal_const_55;
    wire [9:0] signal_wire_49;
    wire [9:0] signal_mux_85;
    wire [9:0] signal_wire_50;
    wire [9:0] signal_mux_86;
    wire [9:0] signal_mux_87;
    reg [9:0] signal_reg_23;
    wire [9:0] signal_wire_51;
    wire signal_mux_88;
    wire signal_wire_52;
    wire signal_mux_89;
    wire signal_mux_90;
    reg signal_reg_24;
    wire signal_wire_53;
    wire signal_mux_91;
    wire signal_wire_54;
    wire signal_mux_92;
    wire signal_mux_93;
    reg signal_reg_25;
    wire signal_wire_55;
    wire signal_wire_56;
    wire signal_wire_57;
    wire vdd;
    wire gnd;
    wire signal_wire_58;
    wire signal_mux_94;
    wire signal_wire_59;
    wire signal_wire_60;
    wire signal_mux_95;
    wire signal_wire_61;
    wire signal_mux_96;
    reg signal_reg_26;
    wire signal_wire_62;
    assign signal_not = ~ signal_wire_38;
    assign signal_and = deadline & signal_not;
    assign signal_const = 1'b0;
    assign signal_mux = signal_wire_58 ? signal_const : signal_mux_2;
    assign signal_wire = executed$staged$restart;
    assign signal_mux_1 = commit_0 ? signal_const : signal_wire_1;
    assign signal_mux_2 = signal_wire_60 ? signal_wire : signal_mux_1;
    assign signal_mux_3 = signal_wire_61 ? signal_mux : signal_mux_2;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg <= signal_const;
        else
            signal_reg <= signal_mux_3;
    end
    assign signal_wire_1 = signal_reg;
    assign signal_const_3 = 8'b00000000;
    assign signal_mux_4 = signal_wire_58 ? signal_const_3 : signal_mux_6;
    assign signal_wire_2 = executed$staged$oe_mask;
    assign signal_mux_5 = commit_0 ? signal_const_3 : signal_wire_3;
    assign signal_mux_6 = signal_wire_60 ? signal_wire_2 : signal_mux_5;
    assign signal_mux_7 = signal_wire_61 ? signal_mux_4 : signal_mux_6;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_1 <= signal_const_3;
        else
            signal_reg_1 <= signal_mux_7;
    end
    assign signal_wire_3 = signal_reg_1;
    assign signal_mux_8 = signal_wire_58 ? signal_const_3 : signal_mux_10;
    assign signal_wire_4 = executed$staged$oe;
    assign signal_mux_9 = commit_0 ? signal_const_3 : signal_wire_5;
    assign signal_mux_10 = signal_wire_60 ? signal_wire_4 : signal_mux_9;
    assign signal_mux_11 = signal_wire_61 ? signal_mux_8 : signal_mux_10;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_2 <= signal_const_3;
        else
            signal_reg_2 <= signal_mux_11;
    end
    assign signal_wire_5 = signal_reg_2;
    assign signal_const_9 = 16'b0000000000000000;
    assign signal_mux_12 = signal_wire_58 ? signal_const_9 : signal_mux_14;
    assign signal_wire_6 = executed$staged$mask;
    assign signal_mux_13 = commit_0 ? signal_const_9 : signal_wire_7;
    assign signal_mux_14 = signal_wire_60 ? signal_wire_6 : signal_mux_13;
    assign signal_mux_15 = signal_wire_61 ? signal_mux_12 : signal_mux_14;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_3 <= signal_const_9;
        else
            signal_reg_3 <= signal_mux_15;
    end
    assign signal_wire_7 = signal_reg_3;
    assign signal_mux_16 = signal_wire_58 ? signal_const_9 : signal_mux_18;
    assign signal_wire_8 = executed$staged$value;
    assign signal_mux_17 = commit_0 ? signal_const_9 : signal_wire_9;
    assign signal_mux_18 = signal_wire_60 ? signal_wire_8 : signal_mux_17;
    assign signal_mux_19 = signal_wire_61 ? signal_mux_16 : signal_mux_18;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_4 <= signal_const_9;
        else
            signal_reg_4 <= signal_mux_19;
    end
    assign signal_wire_9 = signal_reg_4;
    assign signal_mux_20 = signal_wire_58 ? signal_const_9 : signal_mux_22;
    assign signal_wire_10 = executed$snapshot;
    assign signal_wire_11 = pin_in;
    assign signal_mux_21 = deadline ? signal_wire_11 : signal_wire_12;
    assign signal_mux_22 = signal_wire_60 ? signal_wire_10 : signal_mux_21;
    assign signal_mux_23 = signal_wire_61 ? signal_mux_20 : signal_mux_22;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_5 <= signal_const_9;
        else
            signal_reg_5 <= signal_mux_23;
    end
    assign signal_wire_12 = signal_reg_5;
    assign signal_mux_24 = signal_wire_58 ? signal_const : signal_mux_27;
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
        case (signal_wire_40)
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
    assign signal_mux_27 = signal_wire_60 ? signal_wire_13 : signal_mux_26;
    assign signal_mux_28 = signal_wire_61 ? signal_mux_24 : signal_mux_27;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_6 <= signal_const;
        else
            signal_reg_6 <= signal_mux_28;
    end
    assign signal_wire_15 = signal_reg_6;
    assign signal_mux_29 = signal_wire_58 ? signal_const : signal_mux_30;
    assign signal_wire_16 = executed$overrun;
    assign signal_mux_30 = signal_wire_60 ? signal_wire_16 : signal_wire_17;
    assign signal_mux_31 = signal_wire_61 ? signal_mux_29 : signal_mux_30;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_7 <= signal_const;
        else
            signal_reg_7 <= signal_mux_31;
    end
    assign signal_wire_17 = signal_reg_7;
    assign signal_const_21 = 1'b1;
    assign signal_mux_32 = signal_wire_58 ? vdd : signal_mux_36;
    assign signal_wire_18 = executed$fresh;
    assign signal_mux_33 = signal_wire_58 ? signal_const : signal_mux_34;
    assign signal_wire_19 = executed$relaxed;
    assign signal_not_1 = ~ deadline;
    assign signal_and_1 = signal_wire_20 & signal_not_1;
    assign signal_mux_34 = signal_wire_60 ? signal_wire_19 : signal_and_1;
    assign signal_mux_35 = signal_wire_61 ? signal_mux_33 : signal_mux_34;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_8 <= signal_const;
        else
            signal_reg_8 <= signal_mux_35;
    end
    assign signal_wire_20 = signal_reg_8;
    assign signal_not_2 = ~ signal_wire_38;
    assign signal_and_2 = deadline & signal_not_2;
    assign signal_and_3 = signal_and_2 & signal_wire_20;
    assign signal_or = signal_wire_21 | signal_and_3;
    assign signal_mux_36 = signal_wire_60 ? signal_wire_18 : signal_or;
    assign signal_mux_37 = signal_wire_61 ? signal_mux_32 : signal_mux_36;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_9 <= signal_const_21;
        else
            signal_reg_9 <= signal_mux_37;
    end
    assign signal_wire_21 = signal_reg_9;
    assign signal_const_24 = 3'b000;
    assign signal_mux_38 = signal_wire_58 ? signal_const_24 : signal_mux_71;
    assign signal_wire_22 = executed$clock;
    assign signal_mux_39 = signal_wire_58 ? signal_const_24 : signal_mux_41;
    assign signal_wire_23 = executed$staged$clock;
    assign signal_mux_40 = commit_0 ? signal_const_24 : signal_wire_24;
    assign signal_mux_41 = signal_wire_60 ? signal_wire_23 : signal_mux_40;
    assign signal_mux_42 = signal_wire_61 ? signal_mux_39 : signal_mux_41;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_10 <= signal_const_24;
        else
            signal_reg_10 <= signal_mux_42;
    end
    assign signal_wire_24 = signal_reg_10;
    assign signal_mux_43 = signal_wire_58 ? signal_const : signal_mux_45;
    assign signal_wire_25 = executed$staged$clock_valid;
    assign signal_mux_44 = commit_0 ? signal_const : signal_wire_26;
    assign signal_mux_45 = signal_wire_60 ? signal_wire_25 : signal_mux_44;
    assign signal_mux_46 = signal_wire_61 ? signal_mux_43 : signal_mux_45;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_11 <= signal_const;
        else
            signal_reg_11 <= signal_mux_46;
    end
    assign signal_wire_26 = signal_reg_11;
    assign signal_mux_47 = signal_wire_58 ? signal_const_9 : signal_mux_52;
    assign signal_wire_27 = executed$target;
    assign signal_mux_48 = signal_wire_58 ? signal_const_9 : signal_mux_49;
    assign signal_wire_28 = executed$next_dur;
    assign signal_mux_49 = signal_wire_60 ? signal_wire_28 : signal_wire_29;
    assign signal_mux_50 = signal_wire_61 ? signal_mux_48 : signal_mux_49;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_12 <= signal_const_9;
        else
            signal_reg_12 <= signal_mux_50;
    end
    assign signal_wire_29 = signal_reg_12;
    assign signal_and_4 = commit_0 & signal_wire_36;
    assign signal_mux_51 = signal_and_4 ? signal_wire_29 : signal_wire_30;
    assign signal_mux_52 = signal_wire_60 ? signal_wire_27 : signal_mux_51;
    assign signal_mux_53 = signal_wire_61 ? signal_mux_47 : signal_mux_52;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_13 <= signal_const_9;
        else
            signal_reg_13 <= signal_mux_53;
    end
    assign signal_wire_30 = signal_reg_13;
    assign signal_const_36 = 16'b0000000000000001;
    assign signal_mux_54 = signal_wire_58 ? signal_const_9 : signal_mux_57;
    assign signal_wire_31 = executed$elapsed;
    assign signal_const_40 = 16'b1111111111111111;
    assign signal_eq = signal_wire_32 == signal_const_40;
    assign signal_not_3 = ~ signal_eq;
    assign signal_or_1 = signal_wire_39 | signal_not_3;
    assign signal_and_5 = tick & signal_or_1;
    assign signal_mux_55 = signal_and_5 ? signal_add : signal_wire_32;
    assign signal_mux_56 = deadline ? signal_const_9 : signal_mux_55;
    assign signal_mux_57 = signal_wire_60 ? signal_wire_31 : signal_mux_56;
    assign signal_mux_58 = signal_wire_61 ? signal_mux_54 : signal_mux_57;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_14 <= signal_const_9;
        else
            signal_reg_14 <= signal_mux_58;
    end
    assign signal_wire_32 = signal_reg_14;
    assign signal_add = signal_wire_32 + signal_const_36;
    assign signal_eq_1 = signal_add == signal_wire_30;
    assign signal_select_8 = signal_wire_33[7:7];
    assign signal_select_9 = signal_wire_33[6:6];
    assign signal_select_10 = signal_wire_33[5:5];
    assign signal_select_11 = signal_wire_33[4:4];
    assign signal_select_12 = signal_wire_33[3:3];
    assign signal_select_13 = signal_wire_33[2:2];
    assign signal_select_14 = signal_wire_33[1:1];
    assign signal_wire_33 = ticks;
    assign signal_select_15 = signal_wire_33[0:0];
    always @* begin
        case (signal_wire_40)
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
    assign tick = signal_wire_62 & signal_mux_59;
    assign signal_mux_60 = signal_wire_58 ? signal_const : signal_mux_68;
    assign signal_wire_34 = executed$armed;
    assign signal_mux_61 = signal_wire_58 ? signal_const : signal_mux_62;
    assign signal_wire_35 = executed$next_valid;
    assign signal_not_4 = ~ commit_0;
    assign signal_and_6 = signal_wire_36 & signal_not_4;
    assign signal_mux_62 = signal_wire_60 ? signal_wire_35 : signal_and_6;
    assign signal_mux_63 = signal_wire_61 ? signal_mux_61 : signal_mux_62;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_15 <= signal_const;
        else
            signal_reg_15 <= signal_mux_63;
    end
    assign signal_wire_36 = signal_reg_15;
    assign signal_mux_64 = signal_wire_58 ? signal_const : signal_mux_65;
    assign signal_wire_37 = executed$sealed;
    assign signal_not_5 = ~ deadline;
    assign signal_and_7 = signal_wire_38 & signal_not_5;
    assign signal_mux_65 = signal_wire_60 ? signal_wire_37 : signal_and_7;
    assign signal_mux_66 = signal_wire_61 ? signal_mux_64 : signal_mux_65;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_16 <= signal_const;
        else
            signal_reg_16 <= signal_mux_66;
    end
    assign signal_wire_38 = signal_reg_16;
    assign signal_and_8 = signal_wire_38 & signal_wire_36;
    assign signal_mux_67 = deadline ? signal_and_8 : signal_wire_39;
    assign signal_mux_68 = signal_wire_60 ? signal_wire_34 : signal_mux_67;
    assign signal_mux_69 = signal_wire_61 ? signal_mux_60 : signal_mux_68;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_17 <= signal_const;
        else
            signal_reg_17 <= signal_mux_69;
    end
    assign signal_wire_39 = signal_reg_17;
    assign signal_and_9 = signal_wire_39 & tick;
    assign deadline = signal_and_9 & signal_eq_1;
    assign commit_0 = deadline & signal_wire_38;
    assign signal_and_10 = commit_0 & signal_wire_26;
    assign signal_mux_70 = signal_and_10 ? signal_wire_24 : signal_wire_40;
    assign signal_mux_71 = signal_wire_60 ? signal_wire_22 : signal_mux_70;
    assign signal_mux_72 = signal_wire_61 ? signal_mux_38 : signal_mux_71;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_18 <= signal_const_24;
        else
            signal_reg_18 <= signal_mux_72;
    end
    assign signal_wire_40 = signal_reg_18;
    assign signal_mux_73 = signal_wire_58 ? signal_const_9 : signal_mux_74;
    assign signal_wire_41 = executed$regs_3;
    assign signal_mux_74 = signal_wire_60 ? signal_wire_41 : signal_wire_42;
    assign signal_mux_75 = signal_wire_61 ? signal_mux_73 : signal_mux_74;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_19 <= signal_const_9;
        else
            signal_reg_19 <= signal_mux_75;
    end
    assign signal_wire_42 = signal_reg_19;
    assign signal_mux_76 = signal_wire_58 ? signal_const_9 : signal_mux_77;
    assign signal_wire_43 = executed$regs_2;
    assign signal_mux_77 = signal_wire_60 ? signal_wire_43 : signal_wire_44;
    assign signal_mux_78 = signal_wire_61 ? signal_mux_76 : signal_mux_77;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_20 <= signal_const_9;
        else
            signal_reg_20 <= signal_mux_78;
    end
    assign signal_wire_44 = signal_reg_20;
    assign signal_mux_79 = signal_wire_58 ? signal_const_9 : signal_mux_80;
    assign signal_wire_45 = executed$regs_1;
    assign signal_mux_80 = signal_wire_60 ? signal_wire_45 : signal_wire_46;
    assign signal_mux_81 = signal_wire_61 ? signal_mux_79 : signal_mux_80;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_21 <= signal_const_9;
        else
            signal_reg_21 <= signal_mux_81;
    end
    assign signal_wire_46 = signal_reg_21;
    assign signal_mux_82 = signal_wire_58 ? signal_const_9 : signal_mux_83;
    assign signal_wire_47 = executed$regs_0;
    assign signal_mux_83 = signal_wire_60 ? signal_wire_47 : signal_wire_48;
    assign signal_mux_84 = signal_wire_61 ? signal_mux_82 : signal_mux_83;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_22 <= signal_const_9;
        else
            signal_reg_22 <= signal_mux_84;
    end
    assign signal_wire_48 = signal_reg_22;
    assign signal_const_55 = 10'b0000000000;
    assign signal_wire_49 = host_pc;
    assign signal_mux_85 = signal_wire_58 ? signal_wire_49 : signal_mux_86;
    assign signal_wire_50 = executed$pc;
    assign signal_mux_86 = signal_wire_60 ? signal_wire_50 : signal_wire_51;
    assign signal_mux_87 = signal_wire_61 ? signal_mux_85 : signal_mux_86;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_23 <= signal_const_55;
        else
            signal_reg_23 <= signal_mux_87;
    end
    assign signal_wire_51 = signal_reg_23;
    assign signal_mux_88 = signal_wire_58 ? signal_const : signal_mux_89;
    assign signal_wire_52 = executed$fault;
    assign signal_mux_89 = signal_wire_60 ? signal_wire_52 : signal_wire_53;
    assign signal_mux_90 = signal_wire_61 ? signal_mux_88 : signal_mux_89;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_24 <= signal_const;
        else
            signal_reg_24 <= signal_mux_90;
    end
    assign signal_wire_53 = signal_reg_24;
    assign signal_mux_91 = signal_wire_58 ? signal_const : signal_mux_92;
    assign signal_wire_54 = executed$halted;
    assign signal_mux_92 = signal_wire_60 ? signal_wire_54 : signal_wire_55;
    assign signal_mux_93 = signal_wire_61 ? signal_mux_91 : signal_mux_92;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_25 <= signal_const;
        else
            signal_reg_25 <= signal_mux_93;
    end
    assign signal_wire_55 = signal_reg_25;
    assign signal_wire_56 = reset;
    assign signal_wire_57 = clock;
    assign vdd = 1'b1;
    assign gnd = 1'b0;
    assign signal_wire_58 = host_run;
    assign signal_mux_94 = signal_wire_58 ? vdd : gnd;
    assign signal_wire_59 = executed$enabled;
    assign signal_wire_60 = execute;
    assign signal_mux_95 = signal_wire_60 ? signal_wire_59 : signal_wire_62;
    assign signal_wire_61 = host_write;
    assign signal_mux_96 = signal_wire_61 ? signal_mux_94 : signal_mux_95;
    always @(posedge signal_wire_57 or posedge signal_wire_56) begin
        if (signal_wire_56)
            signal_reg_26 <= signal_const;
        else
            signal_reg_26 <= signal_mux_96;
    end
    assign signal_wire_62 = signal_reg_26;
    assign state$enabled = signal_wire_62;
    assign state$halted = signal_wire_55;
    assign state$fault = signal_wire_53;
    assign state$pc = signal_wire_51;
    assign state$regs_0 = signal_wire_48;
    assign state$regs_1 = signal_wire_46;
    assign state$regs_2 = signal_wire_44;
    assign state$regs_3 = signal_wire_42;
    assign state$clock = signal_wire_40;
    assign state$elapsed = signal_wire_32;
    assign state$target = signal_wire_30;
    assign state$armed = signal_wire_39;
    assign state$sealed = signal_wire_38;
    assign state$next_valid = signal_wire_36;
    assign state$next_dur = signal_wire_29;
    assign state$fresh = signal_wire_21;
    assign state$relaxed = signal_wire_20;
    assign state$overrun = signal_wire_17;
    assign state$ev = signal_wire_15;
    assign state$snapshot = signal_wire_12;
    assign state$staged$value = signal_wire_9;
    assign state$staged$mask = signal_wire_7;
    assign state$staged$oe = signal_wire_5;
    assign state$staged$oe_mask = signal_wire_3;
    assign state$staged$clock_valid = signal_wire_26;
    assign state$staged$clock = signal_wire_24;
    assign state$staged$restart = signal_wire_1;
    assign after_deadline$enabled = signal_wire_62;
    assign after_deadline$halted = signal_wire_55;
    assign after_deadline$fault = signal_wire_53;
    assign after_deadline$pc = signal_wire_51;
    assign after_deadline$regs_0 = signal_wire_48;
    assign after_deadline$regs_1 = signal_wire_46;
    assign after_deadline$regs_2 = signal_wire_44;
    assign after_deadline$regs_3 = signal_wire_42;
    assign after_deadline$clock = signal_mux_70;
    assign after_deadline$elapsed = signal_mux_56;
    assign after_deadline$target = signal_mux_51;
    assign after_deadline$armed = signal_mux_67;
    assign after_deadline$sealed = signal_and_7;
    assign after_deadline$next_valid = signal_and_6;
    assign after_deadline$next_dur = signal_wire_29;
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
module clock_unit (
    clock,
    reset,
    pin_in,
    rise,
    fall,
    restart,
    write,
    write_reg,
    write_data,
    tick,
    tick_from_edge,
    state$limit,
    state$ctrl,
    state$phase,
    state$count,
    state$capture
);

    input clock;
    input reset;
    input [15:0] pin_in;
    input [15:0] rise;
    input [15:0] fall;
    input restart;
    input write;
    input [1:0] write_reg;
    input [15:0] write_data;
    output tick;
    output tick_from_edge;
    output [15:0] state$limit;
    output [15:0] state$ctrl;
    output [15:0] state$phase;
    output [15:0] state$count;
    output [15:0] state$capture;

    wire signal_or;
    wire [15:0] signal_const;
    reg [15:0] capture;
    wire signal_not;
    wire [1:0] signal_const_1;
    wire signal_eq;
    wire signal_and;
    reg [15:0] limit;
    wire [1:0] signal_const_5;
    wire signal_eq_1;
    wire signal_and_1;
    reg [15:0] phase;
    wire [15:0] signal_const_8;
    wire [15:0] signal_add;
    wire [15:0] signal_mux;
    wire [15:0] signal_mux_1;
    wire [1:0] signal_const_9;
    wire [1:0] signal_select;
    wire signal_eq_2;
    wire signal_and_2;
    wire signal_and_3;
    wire resync;
    wire [15:0] signal_mux_2;
    wire [1:0] signal_select_1;
    wire signal_eq_3;
    wire signal_and_4;
    wire signal_and_5;
    wire edge_tick;
    wire signal_wire;
    wire signal_or_1;
    wire [15:0] signal_mux_3;
    reg [15:0] signal_reg;
    wire [15:0] count;
    wire signal_lt;
    wire signal_not_1;
    wire signal_select_2;
    wire signal_select_3;
    wire signal_select_4;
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
    wire [15:0] signal_wire_1;
    wire signal_select_17;
    reg signal_mux_4;
    wire signal_select_18;
    wire signal_and_6;
    wire signal_select_19;
    wire signal_select_20;
    wire signal_select_21;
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
    wire [15:0] signal_wire_2;
    wire signal_select_34;
    wire [3:0] signal_select_35;
    reg signal_mux_5;
    wire [1:0] signal_select_36;
    wire signal_select_37;
    wire signal_and_7;
    wire \edge ;
    wire signal_const_11;
    wire signal_select_38;
    wire signal_eq_4;
    wire signal_or_2;
    wire signal_select_39;
    wire signal_select_40;
    wire signal_select_41;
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
    wire [15:0] signal_wire_3;
    wire signal_select_55;
    wire [3:0] signal_select_56;
    reg signal_mux_6;
    wire signal_eq_5;
    wire signal_select_57;
    wire signal_not_2;
    wire signal_or_3;
    wire [1:0] signal_wire_4;
    wire signal_eq_6;
    wire signal_wire_5;
    wire signal_and_8;
    wire signal_wire_6;
    wire signal_wire_7;
    wire [15:0] signal_wire_8;
    reg [15:0] ctrl;
    wire signal_select_58;
    wire run;
    wire advance;
    wire wrap;
    wire signal_and_9;
    wire signal_or_4;
    assign signal_or = edge_tick | resync;
    assign signal_const = 16'b0000000000000000;
    always @(posedge signal_wire_7 or posedge signal_wire_6) begin
        if (signal_wire_6)
            capture <= signal_const;
        else
            if (signal_or)
                capture <= count;
    end
    assign signal_not = ~ resync;
    assign signal_const_1 = 2'b00;
    assign signal_eq = signal_wire_4 == signal_const_1;
    assign signal_and = signal_wire_5 & signal_eq;
    always @(posedge signal_wire_7 or posedge signal_wire_6) begin
        if (signal_wire_6)
            limit <= signal_const;
        else
            if (signal_and)
                limit <= signal_wire_8;
    end
    assign signal_const_5 = 2'b10;
    assign signal_eq_1 = signal_wire_4 == signal_const_5;
    assign signal_and_1 = signal_wire_5 & signal_eq_1;
    always @(posedge signal_wire_7 or posedge signal_wire_6) begin
        if (signal_wire_6)
            phase <= signal_const;
        else
            if (signal_and_1)
                phase <= signal_wire_8;
    end
    assign signal_const_8 = 16'b0000000000000001;
    assign signal_add = count + signal_const_8;
    assign signal_mux = advance ? signal_add : count;
    assign signal_mux_1 = wrap ? signal_const : signal_mux;
    assign signal_const_9 = 2'b01;
    assign signal_select = ctrl[3:2];
    assign signal_eq_2 = signal_select == signal_const_9;
    assign signal_and_2 = run & signal_eq_4;
    assign signal_and_3 = signal_and_2 & \edge ;
    assign resync = signal_and_3 & signal_eq_2;
    assign signal_mux_2 = resync ? phase : signal_mux_1;
    assign signal_select_1 = ctrl[3:2];
    assign signal_eq_3 = signal_select_1 == signal_const_5;
    assign signal_and_4 = run & signal_eq_4;
    assign signal_and_5 = signal_and_4 & \edge ;
    assign edge_tick = signal_and_5 & signal_eq_3;
    assign signal_wire = restart;
    assign signal_or_1 = signal_wire | edge_tick;
    assign signal_mux_3 = signal_or_1 ? signal_const : signal_mux_2;
    always @(posedge signal_wire_7 or posedge signal_wire_6) begin
        if (signal_wire_6)
            signal_reg <= signal_const;
        else
            signal_reg <= signal_mux_3;
    end
    assign count = signal_reg;
    assign signal_lt = count < limit;
    assign signal_not_1 = ~ signal_lt;
    assign signal_select_2 = signal_wire_1[15:15];
    assign signal_select_3 = signal_wire_1[14:14];
    assign signal_select_4 = signal_wire_1[13:13];
    assign signal_select_5 = signal_wire_1[12:12];
    assign signal_select_6 = signal_wire_1[11:11];
    assign signal_select_7 = signal_wire_1[10:10];
    assign signal_select_8 = signal_wire_1[9:9];
    assign signal_select_9 = signal_wire_1[8:8];
    assign signal_select_10 = signal_wire_1[7:7];
    assign signal_select_11 = signal_wire_1[6:6];
    assign signal_select_12 = signal_wire_1[5:5];
    assign signal_select_13 = signal_wire_1[4:4];
    assign signal_select_14 = signal_wire_1[3:3];
    assign signal_select_15 = signal_wire_1[2:2];
    assign signal_select_16 = signal_wire_1[1:1];
    assign signal_wire_1 = fall;
    assign signal_select_17 = signal_wire_1[0:0];
    always @* begin
        case (signal_select_35)
        0:
            signal_mux_4 <= signal_select_17;
        1:
            signal_mux_4 <= signal_select_16;
        2:
            signal_mux_4 <= signal_select_15;
        3:
            signal_mux_4 <= signal_select_14;
        4:
            signal_mux_4 <= signal_select_13;
        5:
            signal_mux_4 <= signal_select_12;
        6:
            signal_mux_4 <= signal_select_11;
        7:
            signal_mux_4 <= signal_select_10;
        8:
            signal_mux_4 <= signal_select_9;
        9:
            signal_mux_4 <= signal_select_8;
        10:
            signal_mux_4 <= signal_select_7;
        11:
            signal_mux_4 <= signal_select_6;
        12:
            signal_mux_4 <= signal_select_5;
        13:
            signal_mux_4 <= signal_select_4;
        14:
            signal_mux_4 <= signal_select_3;
        default:
            signal_mux_4 <= signal_select_2;
        endcase
    end
    assign signal_select_18 = signal_select_36[1:1];
    assign signal_and_6 = signal_select_18 & signal_mux_4;
    assign signal_select_19 = signal_wire_2[15:15];
    assign signal_select_20 = signal_wire_2[14:14];
    assign signal_select_21 = signal_wire_2[13:13];
    assign signal_select_22 = signal_wire_2[12:12];
    assign signal_select_23 = signal_wire_2[11:11];
    assign signal_select_24 = signal_wire_2[10:10];
    assign signal_select_25 = signal_wire_2[9:9];
    assign signal_select_26 = signal_wire_2[8:8];
    assign signal_select_27 = signal_wire_2[7:7];
    assign signal_select_28 = signal_wire_2[6:6];
    assign signal_select_29 = signal_wire_2[5:5];
    assign signal_select_30 = signal_wire_2[4:4];
    assign signal_select_31 = signal_wire_2[3:3];
    assign signal_select_32 = signal_wire_2[2:2];
    assign signal_select_33 = signal_wire_2[1:1];
    assign signal_wire_2 = rise;
    assign signal_select_34 = signal_wire_2[0:0];
    assign signal_select_35 = ctrl[9:6];
    always @* begin
        case (signal_select_35)
        0:
            signal_mux_5 <= signal_select_34;
        1:
            signal_mux_5 <= signal_select_33;
        2:
            signal_mux_5 <= signal_select_32;
        3:
            signal_mux_5 <= signal_select_31;
        4:
            signal_mux_5 <= signal_select_30;
        5:
            signal_mux_5 <= signal_select_29;
        6:
            signal_mux_5 <= signal_select_28;
        7:
            signal_mux_5 <= signal_select_27;
        8:
            signal_mux_5 <= signal_select_26;
        9:
            signal_mux_5 <= signal_select_25;
        10:
            signal_mux_5 <= signal_select_24;
        11:
            signal_mux_5 <= signal_select_23;
        12:
            signal_mux_5 <= signal_select_22;
        13:
            signal_mux_5 <= signal_select_21;
        14:
            signal_mux_5 <= signal_select_20;
        default:
            signal_mux_5 <= signal_select_19;
        endcase
    end
    assign signal_select_36 = ctrl[5:4];
    assign signal_select_37 = signal_select_36[0:0];
    assign signal_and_7 = signal_select_37 & signal_mux_5;
    assign \edge  = signal_and_7 | signal_and_6;
    assign signal_const_11 = 1'b0;
    assign signal_select_38 = ctrl[1:1];
    assign signal_eq_4 = signal_select_38 == signal_const_11;
    assign signal_or_2 = signal_eq_4 | \edge ;
    assign signal_select_39 = ctrl[11:11];
    assign signal_select_40 = signal_wire_3[15:15];
    assign signal_select_41 = signal_wire_3[14:14];
    assign signal_select_42 = signal_wire_3[13:13];
    assign signal_select_43 = signal_wire_3[12:12];
    assign signal_select_44 = signal_wire_3[11:11];
    assign signal_select_45 = signal_wire_3[10:10];
    assign signal_select_46 = signal_wire_3[9:9];
    assign signal_select_47 = signal_wire_3[8:8];
    assign signal_select_48 = signal_wire_3[7:7];
    assign signal_select_49 = signal_wire_3[6:6];
    assign signal_select_50 = signal_wire_3[5:5];
    assign signal_select_51 = signal_wire_3[4:4];
    assign signal_select_52 = signal_wire_3[3:3];
    assign signal_select_53 = signal_wire_3[2:2];
    assign signal_select_54 = signal_wire_3[1:1];
    assign signal_wire_3 = pin_in;
    assign signal_select_55 = signal_wire_3[0:0];
    assign signal_select_56 = ctrl[15:12];
    always @* begin
        case (signal_select_56)
        0:
            signal_mux_6 <= signal_select_55;
        1:
            signal_mux_6 <= signal_select_54;
        2:
            signal_mux_6 <= signal_select_53;
        3:
            signal_mux_6 <= signal_select_52;
        4:
            signal_mux_6 <= signal_select_51;
        5:
            signal_mux_6 <= signal_select_50;
        6:
            signal_mux_6 <= signal_select_49;
        7:
            signal_mux_6 <= signal_select_48;
        8:
            signal_mux_6 <= signal_select_47;
        9:
            signal_mux_6 <= signal_select_46;
        10:
            signal_mux_6 <= signal_select_45;
        11:
            signal_mux_6 <= signal_select_44;
        12:
            signal_mux_6 <= signal_select_43;
        13:
            signal_mux_6 <= signal_select_42;
        14:
            signal_mux_6 <= signal_select_41;
        default:
            signal_mux_6 <= signal_select_40;
        endcase
    end
    assign signal_eq_5 = signal_mux_6 == signal_select_39;
    assign signal_select_57 = ctrl[10:10];
    assign signal_not_2 = ~ signal_select_57;
    assign signal_or_3 = signal_not_2 | signal_eq_5;
    assign signal_wire_4 = write_reg;
    assign signal_eq_6 = signal_wire_4 == signal_const_9;
    assign signal_wire_5 = write;
    assign signal_and_8 = signal_wire_5 & signal_eq_6;
    assign signal_wire_6 = reset;
    assign signal_wire_7 = clock;
    assign signal_wire_8 = write_data;
    always @(posedge signal_wire_7 or posedge signal_wire_6) begin
        if (signal_wire_6)
            ctrl <= signal_const;
        else
            if (signal_and_8)
                ctrl <= signal_wire_8;
    end
    assign signal_select_58 = ctrl[0:0];
    assign run = signal_select_58 & signal_or_3;
    assign advance = run & signal_or_2;
    assign wrap = advance & signal_not_1;
    assign signal_and_9 = wrap & signal_not;
    assign signal_or_4 = signal_and_9 | edge_tick;
    assign tick = signal_or_4;
    assign tick_from_edge = edge_tick;
    assign state$limit = limit;
    assign state$ctrl = ctrl;
    assign state$phase = phase;
    assign state$count = count;
    assign state$capture = capture;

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
    deadline_now,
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
    pull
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
    input deadline_now;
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

    wire signal_and;
    wire signal_and_1;
    wire signal_and_2;
    wire [7:0] signal_select;
    wire signal_mux;
    wire [2:0] signal_mux_1;
    wire signal_mux_2;
    wire [7:0] signal_mux_3;
    wire [7:0] signal_mux_4;
    wire [15:0] signal_mux_5;
    wire [15:0] signal_mux_6;
    wire signal_or;
    wire signal_not;
    wire signal_not_1;
    wire signal_and_3;
    wire signal_and_4;
    wire signal_const;
    wire signal_select_1;
    wire signal_wire;
    wire signal_mux_7;
    wire signal_mux_8;
    wire signal_mux_9;
    wire signal_mux_10;
    wire signal_mux_11;
    wire [2:0] signal_const_2;
    wire [2:0] signal_mux_12;
    wire [2:0] signal_mux_13;
    wire [2:0] signal_mux_14;
    wire signal_mux_15;
    wire signal_mux_16;
    wire signal_mux_17;
    wire [7:0] signal_const_4;
    wire [7:0] signal_mux_18;
    wire [7:0] signal_mux_19;
    wire [7:0] signal_mux_20;
    wire signal_not_2;
    wire signal_select_2;
    wire signal_and_5;
    wire signal_or_1;
    wire signal_not_3;
    wire signal_select_3;
    wire signal_and_6;
    wire signal_or_2;
    wire signal_not_4;
    wire signal_select_4;
    wire signal_and_7;
    wire signal_or_3;
    wire signal_not_5;
    wire signal_select_5;
    wire signal_and_8;
    wire signal_or_4;
    wire signal_not_6;
    wire signal_select_6;
    wire signal_and_9;
    wire signal_or_5;
    wire signal_not_7;
    wire signal_select_7;
    wire signal_and_10;
    wire signal_or_6;
    wire signal_not_8;
    wire signal_select_8;
    wire signal_and_11;
    wire signal_or_7;
    wire signal_not_9;
    wire signal_select_9;
    wire signal_and_12;
    wire signal_or_8;
    wire [7:0] signal_cat;
    wire [7:0] signal_mux_21;
    wire [7:0] signal_mux_22;
    wire [7:0] signal_mux_23;
    wire [7:0] signal_mux_24;
    wire [15:0] signal_const_7;
    wire [15:0] signal_mux_25;
    wire [15:0] signal_mux_26;
    wire [15:0] signal_mux_27;
    wire signal_not_10;
    wire signal_select_10;
    wire signal_and_13;
    wire signal_or_9;
    wire signal_not_11;
    wire signal_select_11;
    wire signal_and_14;
    wire signal_or_10;
    wire signal_not_12;
    wire signal_select_12;
    wire signal_and_15;
    wire signal_or_11;
    wire signal_not_13;
    wire signal_select_13;
    wire signal_and_16;
    wire signal_or_12;
    wire signal_not_14;
    wire signal_select_14;
    wire signal_and_17;
    wire signal_or_13;
    wire signal_not_15;
    wire signal_select_15;
    wire signal_and_18;
    wire signal_or_14;
    wire signal_not_16;
    wire signal_select_16;
    wire signal_and_19;
    wire signal_or_15;
    wire signal_not_17;
    wire signal_select_17;
    wire signal_and_20;
    wire signal_or_16;
    wire signal_not_18;
    wire signal_select_18;
    wire signal_and_21;
    wire signal_or_17;
    wire signal_not_19;
    wire signal_select_19;
    wire signal_and_22;
    wire signal_or_18;
    wire signal_not_20;
    wire signal_select_20;
    wire signal_and_23;
    wire signal_or_19;
    wire signal_not_21;
    wire signal_select_21;
    wire signal_and_24;
    wire signal_or_20;
    wire signal_not_22;
    wire signal_select_22;
    wire signal_and_25;
    wire signal_or_21;
    wire signal_not_23;
    wire signal_select_23;
    wire signal_and_26;
    wire signal_or_22;
    wire signal_not_24;
    wire signal_select_24;
    wire signal_and_27;
    wire signal_or_23;
    wire signal_not_25;
    wire signal_select_25;
    wire signal_and_28;
    wire signal_or_24;
    wire [15:0] signal_cat_1;
    wire [15:0] signal_mux_28;
    wire [15:0] signal_mux_29;
    wire [15:0] signal_mux_30;
    wire [15:0] signal_mux_31;
    wire signal_and_29;
    wire [15:0] signal_mux_32;
    wire [15:0] signal_mux_33;
    wire [15:0] signal_mux_34;
    wire signal_and_30;
    wire signal_not_26;
    wire signal_and_31;
    wire signal_mux_35;
    wire signal_mux_36;
    wire signal_not_27;
    wire signal_and_32;
    wire signal_select_26;
    wire signal_or_25;
    wire signal_select_27;
    wire signal_or_26;
    wire signal_or_27;
    wire signal_and_33;
    wire signal_select_28;
    wire signal_or_28;
    wire signal_select_29;
    wire signal_or_29;
    wire signal_or_30;
    wire signal_and_34;
    wire signal_select_30;
    wire signal_or_31;
    wire signal_select_31;
    wire signal_or_32;
    wire signal_or_33;
    wire signal_and_35;
    wire signal_select_32;
    wire signal_or_34;
    wire signal_select_33;
    wire signal_or_35;
    wire signal_or_36;
    wire signal_and_36;
    wire signal_select_34;
    wire signal_or_37;
    wire signal_select_35;
    wire signal_or_38;
    wire signal_or_39;
    wire signal_and_37;
    wire signal_select_36;
    wire signal_or_40;
    wire signal_select_37;
    wire signal_or_41;
    wire signal_or_42;
    wire signal_and_38;
    wire signal_select_38;
    wire signal_or_43;
    wire signal_select_39;
    wire signal_or_44;
    wire signal_or_45;
    wire signal_and_39;
    wire [1:0] signal_const_13;
    wire signal_eq;
    wire signal_and_40;
    wire [15:0] signal_mux_37;
    wire signal_select_40;
    wire signal_or_46;
    wire signal_select_41;
    wire signal_or_47;
    wire signal_or_48;
    wire [7:0] signal_cat_2;
    wire [7:0] signal_mux_38;
    wire signal_eq_1;
    wire signal_not_28;
    wire signal_not_29;
    wire signal_select_42;
    wire signal_and_41;
    wire signal_select_43;
    wire signal_or_49;
    wire signal_and_42;
    wire signal_select_44;
    wire signal_select_45;
    wire signal_select_46;
    wire signal_mux_39;
    wire signal_not_30;
    wire signal_select_47;
    wire signal_select_48;
    wire signal_select_49;
    wire signal_mux_40;
    wire signal_select_50;
    wire signal_mux_41;
    wire signal_select_51;
    wire signal_and_43;
    wire signal_select_52;
    wire signal_or_50;
    wire signal_or_51;
    wire signal_select_53;
    wire signal_or_52;
    wire signal_not_31;
    wire signal_not_32;
    wire signal_select_54;
    wire signal_and_44;
    wire signal_select_55;
    wire signal_or_53;
    wire signal_and_45;
    wire signal_select_56;
    wire signal_select_57;
    wire signal_select_58;
    wire signal_mux_42;
    wire signal_not_33;
    wire signal_select_59;
    wire signal_select_60;
    wire signal_select_61;
    wire signal_mux_43;
    wire signal_select_62;
    wire signal_mux_44;
    wire signal_select_63;
    wire signal_and_46;
    wire signal_select_64;
    wire signal_or_54;
    wire signal_or_55;
    wire signal_select_65;
    wire signal_or_56;
    wire signal_not_34;
    wire signal_not_35;
    wire signal_select_66;
    wire signal_and_47;
    wire signal_select_67;
    wire signal_or_57;
    wire signal_and_48;
    wire signal_select_68;
    wire signal_select_69;
    wire signal_select_70;
    wire signal_mux_45;
    wire signal_not_36;
    wire signal_select_71;
    wire signal_select_72;
    wire signal_select_73;
    wire signal_mux_46;
    wire signal_select_74;
    wire signal_mux_47;
    wire signal_select_75;
    wire signal_and_49;
    wire signal_select_76;
    wire signal_or_58;
    wire signal_or_59;
    wire signal_select_77;
    wire signal_or_60;
    wire signal_not_37;
    wire signal_not_38;
    wire signal_select_78;
    wire signal_and_50;
    wire signal_select_79;
    wire signal_or_61;
    wire signal_and_51;
    wire signal_select_80;
    wire signal_select_81;
    wire signal_select_82;
    wire signal_mux_48;
    wire signal_not_39;
    wire signal_select_83;
    wire signal_select_84;
    wire signal_select_85;
    wire signal_mux_49;
    wire signal_select_86;
    wire signal_mux_50;
    wire signal_select_87;
    wire signal_and_52;
    wire signal_select_88;
    wire signal_or_62;
    wire signal_or_63;
    wire signal_select_89;
    wire signal_or_64;
    wire signal_not_40;
    wire signal_not_41;
    wire signal_select_90;
    wire signal_and_53;
    wire signal_select_91;
    wire signal_or_65;
    wire signal_and_54;
    wire signal_select_92;
    wire signal_select_93;
    wire signal_select_94;
    wire signal_mux_51;
    wire signal_not_42;
    wire signal_select_95;
    wire signal_select_96;
    wire signal_select_97;
    wire signal_mux_52;
    wire signal_select_98;
    wire signal_mux_53;
    wire signal_select_99;
    wire signal_and_55;
    wire signal_select_100;
    wire signal_or_66;
    wire signal_or_67;
    wire signal_select_101;
    wire signal_or_68;
    wire signal_not_43;
    wire signal_not_44;
    wire signal_select_102;
    wire signal_and_56;
    wire signal_select_103;
    wire signal_or_69;
    wire signal_and_57;
    wire signal_select_104;
    wire signal_select_105;
    wire signal_select_106;
    wire signal_mux_54;
    wire signal_not_45;
    wire signal_select_107;
    wire signal_select_108;
    wire signal_select_109;
    wire signal_mux_55;
    wire signal_select_110;
    wire signal_mux_56;
    wire signal_select_111;
    wire signal_and_58;
    wire signal_select_112;
    wire signal_or_70;
    wire signal_or_71;
    wire signal_select_113;
    wire signal_or_72;
    wire signal_not_46;
    wire signal_not_47;
    wire signal_select_114;
    wire signal_and_59;
    wire signal_select_115;
    wire signal_or_73;
    wire signal_and_60;
    wire signal_select_116;
    wire signal_select_117;
    wire signal_select_118;
    wire signal_mux_57;
    wire signal_not_48;
    wire signal_select_119;
    wire signal_select_120;
    wire signal_select_121;
    wire signal_mux_58;
    wire signal_select_122;
    wire signal_mux_59;
    wire signal_select_123;
    wire signal_and_61;
    wire signal_select_124;
    wire signal_or_74;
    wire signal_or_75;
    wire signal_select_125;
    wire signal_or_76;
    wire signal_not_49;
    wire signal_not_50;
    wire signal_select_126;
    wire signal_and_62;
    wire signal_select_127;
    wire signal_or_77;
    wire signal_and_63;
    wire [7:0] signal_wire_1;
    wire signal_select_128;
    wire [7:0] signal_wire_2;
    wire signal_select_129;
    wire [7:0] signal_wire_3;
    wire signal_select_130;
    wire signal_mux_60;
    wire signal_not_51;
    wire signal_select_131;
    wire signal_select_132;
    wire signal_select_133;
    wire signal_mux_61;
    wire [7:0] signal_wire_4;
    wire signal_select_134;
    wire signal_mux_62;
    wire signal_select_135;
    wire signal_and_64;
    wire signal_select_136;
    wire signal_or_78;
    wire signal_or_79;
    wire signal_select_137;
    wire signal_or_80;
    wire signal_not_52;
    wire signal_select_138;
    wire signal_and_65;
    wire signal_select_139;
    wire signal_or_81;
    wire signal_select_140;
    wire signal_select_141;
    wire signal_select_142;
    wire signal_mux_63;
    wire signal_select_143;
    wire signal_and_66;
    wire signal_select_144;
    wire signal_or_82;
    wire signal_or_83;
    wire signal_select_145;
    wire signal_or_84;
    wire signal_not_53;
    wire signal_select_146;
    wire signal_and_67;
    wire signal_select_147;
    wire signal_or_85;
    wire signal_select_148;
    wire signal_select_149;
    wire signal_select_150;
    wire signal_mux_64;
    wire signal_select_151;
    wire signal_and_68;
    wire signal_select_152;
    wire signal_or_86;
    wire signal_or_87;
    wire signal_select_153;
    wire signal_or_88;
    wire signal_not_54;
    wire signal_select_154;
    wire signal_and_69;
    wire signal_select_155;
    wire signal_or_89;
    wire signal_select_156;
    wire signal_select_157;
    wire signal_select_158;
    wire signal_mux_65;
    wire signal_select_159;
    wire signal_and_70;
    wire signal_select_160;
    wire signal_or_90;
    wire signal_or_91;
    wire signal_select_161;
    wire signal_or_92;
    wire signal_not_55;
    wire signal_select_162;
    wire signal_and_71;
    wire signal_select_163;
    wire signal_or_93;
    wire signal_select_164;
    wire signal_select_165;
    wire signal_select_166;
    wire signal_mux_66;
    wire signal_select_167;
    wire signal_and_72;
    wire signal_select_168;
    wire signal_or_94;
    wire signal_or_95;
    wire signal_select_169;
    wire signal_or_96;
    wire signal_not_56;
    wire signal_select_170;
    wire signal_and_73;
    wire signal_select_171;
    wire signal_or_97;
    wire signal_select_172;
    wire signal_select_173;
    wire signal_select_174;
    wire signal_mux_67;
    wire signal_select_175;
    wire signal_and_74;
    wire signal_select_176;
    wire signal_or_98;
    wire signal_or_99;
    wire signal_select_177;
    wire signal_or_100;
    wire signal_not_57;
    wire signal_select_178;
    wire signal_and_75;
    wire signal_select_179;
    wire signal_or_101;
    wire signal_select_180;
    wire signal_select_181;
    wire signal_select_182;
    wire signal_mux_68;
    wire signal_select_183;
    wire signal_and_76;
    wire signal_select_184;
    wire signal_or_102;
    wire signal_or_103;
    wire signal_select_185;
    wire signal_or_104;
    wire signal_not_58;
    wire signal_select_186;
    wire signal_and_77;
    wire signal_select_187;
    wire signal_or_105;
    wire signal_select_188;
    wire signal_select_189;
    wire signal_select_190;
    wire signal_mux_69;
    wire signal_select_191;
    wire signal_and_78;
    wire signal_select_192;
    wire signal_or_106;
    wire signal_or_107;
    wire signal_select_193;
    wire signal_or_108;
    wire signal_not_59;
    wire signal_select_194;
    wire signal_and_79;
    wire [15:0] signal_and_80;
    wire [1:0] signal_const_17;
    wire signal_eq_2;
    wire signal_and_81;
    wire [15:0] signal_mux_70;
    wire [15:0] signal_or_109;
    wire signal_select_195;
    wire signal_or_110;
    wire [15:0] signal_wire_5;
    wire signal_select_196;
    wire [15:0] signal_wire_6;
    wire signal_select_197;
    wire signal_select_198;
    wire signal_mux_71;
    wire [1:0] signal_const_19;
    wire signal_eq_3;
    wire signal_and_82;
    wire [15:0] signal_mux_72;
    wire signal_select_199;
    wire signal_and_83;
    wire [7:0] signal_select_200;
    wire [7:0] signal_select_201;
    wire [15:0] signal_cat_3;
    wire [3:0] signal_select_202;
    wire [11:0] signal_select_203;
    wire [15:0] signal_cat_4;
    wire [1:0] signal_select_204;
    wire [13:0] signal_select_205;
    wire [15:0] signal_cat_5;
    wire signal_select_206;
    wire [14:0] signal_select_207;
    wire [15:0] signal_cat_6;
    wire [7:0] signal_select_208;
    wire [15:0] signal_cat_7;
    wire [11:0] signal_select_209;
    wire [3:0] signal_const_21;
    wire [15:0] signal_cat_8;
    wire [13:0] signal_select_210;
    wire [1:0] signal_const_22;
    wire [15:0] signal_cat_9;
    wire [14:0] signal_select_211;
    wire [15:0] signal_cat_10;
    wire signal_select_212;
    wire [15:0] signal_mux_73;
    wire signal_select_213;
    wire [15:0] signal_mux_74;
    wire signal_select_214;
    wire [15:0] signal_mux_75;
    wire signal_select_215;
    wire [15:0] signal_mux_76;
    wire [15:0] signal_and_84;
    wire [15:0] out_bits;
    wire signal_select_216;
    wire [15:0] signal_mux_77;
    wire signal_select_217;
    wire [15:0] signal_mux_78;
    wire signal_select_218;
    wire [15:0] signal_mux_79;
    wire signal_select_219;
    wire [15:0] signal_mux_80;
    wire [15:0] signal_not_60;
    wire [7:0] signal_select_220;
    wire [7:0] signal_select_221;
    wire [15:0] signal_cat_11;
    wire [3:0] signal_select_222;
    wire [11:0] signal_select_223;
    wire [15:0] signal_cat_12;
    wire [1:0] signal_select_224;
    wire [13:0] signal_select_225;
    wire [15:0] signal_cat_13;
    wire signal_select_226;
    wire [14:0] signal_select_227;
    wire [15:0] signal_cat_14;
    wire signal_select_228;
    wire [15:0] signal_mux_81;
    wire signal_select_229;
    wire [15:0] signal_mux_82;
    wire signal_select_230;
    wire [15:0] signal_mux_83;
    wire signal_select_231;
    wire [15:0] signal_mux_84;
    wire [15:0] signal_mux_85;
    wire [15:0] signal_and_85;
    wire signal_and_86;
    wire signal_and_87;
    wire signal_and_88;
    wire signal_and_89;
    wire signal_and_90;
    wire signal_and_91;
    wire signal_and_92;
    wire signal_not_61;
    wire signal_and_93;
    wire signal_and_94;
    wire signal_and_95;
    wire signal_and_96;
    wire signal_and_97;
    wire signal_and_98;
    wire signal_and_99;
    wire signal_not_62;
    wire signal_and_100;
    wire signal_and_101;
    wire signal_and_102;
    wire signal_and_103;
    wire signal_and_104;
    wire signal_not_63;
    wire signal_and_105;
    wire signal_and_106;
    wire signal_and_107;
    wire signal_not_64;
    wire signal_and_108;
    wire signal_and_109;
    wire signal_and_110;
    wire signal_select_232;
    wire signal_select_233;
    wire signal_and_111;
    wire signal_select_234;
    wire signal_and_112;
    wire signal_select_235;
    wire signal_and_113;
    wire [15:0] signal_cat_15;
    wire [1:0] signal_select_236;
    wire signal_eq_4;
    wire signal_and_114;
    wire [15:0] signal_mux_86;
    wire [15:0] signal_or_111;
    wire signal_select_237;
    wire signal_or_112;
    wire signal_or_113;
    wire [15:0] signal_wire_7;
    wire signal_select_238;
    wire signal_or_114;
    wire [15:0] signal_cat_16;
    wire [15:0] signal_mux_87;
    wire signal_eq_5;
    wire signal_and_115;
    wire signal_and_116;
    wire signal_not_65;
    wire signal_wire_8;
    wire signal_not_66;
    wire signal_not_67;
    wire signal_and_117;
    wire signal_and_118;
    wire signal_or_115;
    wire signal_and_119;
    wire signal_wire_9;
    wire signal_or_116;
    wire signal_mux_88;
    wire signal_mux_89;
    wire signal_and_120;
    wire signal_wire_10;
    wire signal_or_117;
    wire signal_mux_90;
    wire signal_mux_91;
    wire signal_not_68;
    wire signal_and_121;
    wire signal_mux_92;
    wire signal_mux_93;
    wire [15:0] signal_wire_11;
    wire [15:0] signal_mux_94;
    wire [15:0] signal_mux_95;
    wire [15:0] signal_mux_96;
    wire gnd;
    wire signal_wire_12;
    wire signal_or_118;
    wire signal_mux_97;
    wire signal_mux_98;
    wire vdd;
    wire seal;
    wire signal_wire_13;
    wire signal_or_119;
    wire signal_mux_99;
    wire signal_mux_100;
    wire signal_or_120;
    wire signal_mux_101;
    wire signal_mux_102;
    wire [15:0] signal_wire_14;
    wire [15:0] signal_mux_103;
    wire [15:0] signal_mux_104;
    wire [15:0] signal_mux_105;
    wire [15:0] signal_wire_15;
    wire [15:0] signal_mux_106;
    wire signal_lt;
    wire signal_not_69;
    wire [15:0] signal_select_239;
    wire [1:0] signal_select_240;
    reg [15:0] signal_mux_107;
    wire [15:0] signal_cat_17;
    wire [7:0] signal_const_31;
    wire signal_lt_1;
    wire signal_not_70;
    wire [15:0] signal_mux_108;
    wire [15:0] duration;
    wire signal_eq_6;
    wire signal_not_71;
    wire signal_not_72;
    wire signal_and_122;
    wire signal_and_123;
    wire signal_not_73;
    wire signal_and_124;
    wire signal_not_74;
    wire signal_and_125;
    wire signal_or_121;
    wire signal_or_122;
    wire signal_and_126;
    wire [15:0] signal_mux_109;
    wire [15:0] signal_mux_110;
    wire [15:0] signal_mux_111;
    wire [2:0] signal_select_241;
    wire [2:0] signal_mux_112;
    wire [2:0] signal_mux_113;
    wire [2:0] signal_wire_16;
    wire [2:0] signal_wire_17;
    wire signal_and_127;
    wire [2:0] signal_mux_114;
    wire signal_wire_18;
    wire signal_or_123;
    wire signal_mux_115;
    wire signal_not_75;
    wire [7:0] signal_select_242;
    wire signal_eq_7;
    wire signal_not_76;
    wire signal_or_124;
    wire signal_not_77;
    wire has_duration;
    wire commit_now;
    wire signal_and_128;
    wire [2:0] signal_mux_116;
    wire [2:0] signal_mux_117;
    wire [2:0] signal_mux_118;
    wire signal_eq_8;
    wire signal_and_129;
    wire [15:0] signal_mux_119;
    wire [15:0] signal_mux_120;
    wire [15:0] signal_mux_121;
    wire signal_eq_9;
    wire signal_and_130;
    wire [15:0] signal_mux_122;
    wire [15:0] signal_mux_123;
    wire [15:0] signal_mux_124;
    wire signal_eq_10;
    wire signal_and_131;
    wire [15:0] signal_mux_125;
    wire [15:0] signal_mux_126;
    wire [15:0] signal_mux_127;
    wire [15:0] signal_select_243;
    wire [7:0] signal_select_244;
    wire [15:0] signal_cat_18;
    wire [11:0] signal_select_245;
    wire [15:0] signal_cat_19;
    wire [13:0] signal_select_246;
    wire [15:0] signal_cat_20;
    wire [14:0] signal_select_247;
    wire [15:0] signal_cat_21;
    wire signal_select_248;
    wire [15:0] signal_mux_128;
    wire signal_select_249;
    wire [15:0] signal_mux_129;
    wire signal_select_250;
    wire [15:0] signal_mux_130;
    wire signal_select_251;
    wire [15:0] signal_mux_131;
    wire [7:0] signal_select_252;
    wire [15:0] signal_cat_22;
    wire [11:0] signal_select_253;
    wire [15:0] signal_cat_23;
    wire [13:0] signal_select_254;
    wire [15:0] signal_cat_24;
    wire [14:0] signal_select_255;
    wire [15:0] signal_cat_25;
    wire signal_select_256;
    wire [15:0] signal_mux_132;
    wire signal_select_257;
    wire [15:0] signal_mux_133;
    wire signal_select_258;
    wire [15:0] signal_mux_134;
    wire [3:0] signal_select_259;
    wire signal_select_260;
    wire [15:0] signal_mux_135;
    wire [15:0] signal_xor;
    wire [15:0] signal_or_125;
    wire [15:0] signal_and_132;
    wire [15:0] signal_sub;
    wire [9:0] signal_select_261;
    wire [5:0] signal_const_46;
    wire [15:0] signal_cat_26;
    wire [1:0] signal_select_262;
    reg [15:0] signal_mux_136;
    wire signal_select_263;
    wire [15:0] signal_mux_137;
    wire [1:0] signal_select_264;
    reg [15:0] signal_mux_138;
    wire [15:0] signal_add;
    reg [15:0] alu_result;
    wire [15:0] signal_mux_139;
    wire [7:0] signal_select_265;
    wire [15:0] signal_cat_27;
    wire [11:0] signal_select_266;
    wire [15:0] signal_cat_28;
    wire [13:0] signal_select_267;
    wire [15:0] signal_cat_29;
    wire [14:0] signal_select_268;
    wire [15:0] signal_cat_30;
    wire signal_select_269;
    wire [15:0] signal_mux_140;
    wire signal_select_270;
    wire [15:0] signal_mux_141;
    wire signal_select_271;
    wire [15:0] signal_mux_142;
    wire signal_select_272;
    wire [15:0] signal_mux_143;
    wire [14:0] signal_select_273;
    wire [15:0] signal_cat_31;
    wire [7:0] signal_select_274;
    wire [15:0] signal_cat_32;
    wire [11:0] signal_select_275;
    wire [15:0] signal_cat_33;
    wire [13:0] signal_select_276;
    wire [15:0] signal_cat_34;
    wire [14:0] signal_select_277;
    wire [15:0] signal_cat_35;
    wire signal_select_278;
    wire [15:0] signal_mux_144;
    wire signal_select_279;
    wire [15:0] signal_mux_145;
    wire signal_select_280;
    wire [15:0] signal_mux_146;
    wire signal_select_281;
    wire [15:0] signal_mux_147;
    wire [14:0] signal_select_282;
    wire [15:0] signal_cat_36;
    wire [15:0] signal_mux_148;
    wire [7:0] signal_select_283;
    wire [15:0] signal_cat_37;
    wire [11:0] signal_select_284;
    wire [15:0] signal_cat_38;
    wire [13:0] signal_select_285;
    wire [15:0] signal_cat_39;
    wire [14:0] signal_select_286;
    wire [15:0] signal_cat_40;
    wire signal_select_287;
    wire [15:0] signal_mux_149;
    wire signal_select_288;
    wire [15:0] signal_mux_150;
    wire signal_select_289;
    wire [15:0] signal_mux_151;
    wire signal_select_290;
    wire [15:0] signal_mux_152;
    wire [14:0] signal_select_291;
    wire [15:0] signal_cat_41;
    wire [15:0] signal_or_126;
    wire [7:0] signal_select_292;
    wire [15:0] signal_cat_42;
    wire [11:0] signal_select_293;
    wire [15:0] signal_cat_43;
    wire [13:0] signal_select_294;
    wire [15:0] signal_cat_44;
    wire [14:0] signal_select_295;
    wire [15:0] signal_cat_45;
    wire signal_lt_2;
    wire signal_not_78;
    wire [3:0] signal_const_67;
    wire signal_lt_3;
    wire signal_not_79;
    wire [3:0] signal_const_68;
    wire signal_lt_4;
    wire signal_not_80;
    wire [3:0] signal_const_69;
    wire signal_lt_5;
    wire signal_not_81;
    wire [3:0] signal_const_70;
    wire signal_lt_6;
    wire signal_not_82;
    wire [3:0] signal_const_71;
    wire signal_lt_7;
    wire signal_not_83;
    wire [3:0] signal_const_72;
    wire signal_lt_8;
    wire signal_not_84;
    wire [3:0] signal_const_73;
    wire signal_lt_9;
    wire signal_not_85;
    wire [3:0] signal_const_74;
    wire signal_lt_10;
    wire signal_not_86;
    wire [3:0] signal_const_75;
    wire signal_lt_11;
    wire signal_not_87;
    wire [3:0] signal_const_76;
    wire signal_lt_12;
    wire signal_not_88;
    wire [3:0] signal_const_77;
    wire signal_lt_13;
    wire signal_not_89;
    wire [3:0] signal_const_78;
    wire signal_lt_14;
    wire signal_not_90;
    wire [3:0] signal_const_79;
    wire signal_lt_15;
    wire signal_not_91;
    wire [3:0] signal_const_80;
    wire signal_lt_16;
    wire signal_not_92;
    wire [3:0] signal_const_81;
    wire signal_lt_17;
    wire signal_not_93;
    wire [15:0] signal_cat_46;
    wire [7:0] signal_select_296;
    wire [7:0] signal_select_297;
    wire [15:0] signal_cat_47;
    wire [11:0] signal_select_298;
    wire [3:0] signal_select_299;
    wire [15:0] signal_cat_48;
    wire [13:0] signal_select_300;
    wire [1:0] signal_select_301;
    wire [15:0] signal_cat_49;
    wire [14:0] signal_select_302;
    wire signal_select_303;
    wire [15:0] signal_cat_50;
    wire signal_select_304;
    wire [15:0] signal_mux_153;
    wire signal_select_305;
    wire [15:0] signal_mux_154;
    wire signal_select_306;
    wire [15:0] signal_mux_155;
    wire signal_select_307;
    wire [15:0] signal_mux_156;
    wire [15:0] in_bits;
    wire signal_select_308;
    wire [15:0] signal_mux_157;
    wire signal_select_309;
    wire [15:0] signal_mux_158;
    wire signal_select_310;
    wire [15:0] signal_mux_159;
    wire [3:0] signal_not_94;
    wire signal_select_311;
    wire [15:0] signal_mux_160;
    wire [7:0] signal_select_312;
    wire [15:0] signal_cat_51;
    wire [11:0] signal_select_313;
    wire [15:0] signal_cat_52;
    wire [13:0] signal_select_314;
    wire [15:0] signal_cat_53;
    wire [14:0] signal_select_315;
    wire [15:0] signal_cat_54;
    wire signal_select_316;
    wire [15:0] signal_mux_161;
    wire signal_select_317;
    wire [15:0] signal_mux_162;
    wire signal_select_318;
    wire [15:0] signal_mux_163;
    wire [3:0] signal_select_319;
    wire signal_select_320;
    wire [15:0] signal_mux_164;
    wire [14:0] signal_select_321;
    wire [15:0] signal_cat_55;
    wire [15:0] signal_or_127;
    wire signal_select_322;
    wire [15:0] signal_mux_165;
    wire [15:0] signal_mux_166;
    wire [15:0] signal_mux_167;
    wire [15:0] signal_wire_19;
    wire [15:0] signal_mux_168;
    wire [15:0] signal_wire_20;
    wire [15:0] signal_mux_169;
    wire [15:0] signal_mux_170;
    wire signal_or_128;
    wire signal_or_129;
    wire signal_or_130;
    wire signal_or_131;
    wire signal_or_132;
    wire signal_or_133;
    wire [15:0] signal_mux_171;
    wire [1:0] signal_select_323;
    wire [1:0] signal_select_324;
    wire [1:0] signal_mux_172;
    wire [1:0] signal_mux_173;
    wire [1:0] signal_mux_174;
    wire [1:0] signal_mux_175;
    wire signal_or_134;
    wire signal_or_135;
    wire signal_or_136;
    wire signal_or_137;
    wire signal_or_138;
    wire signal_or_139;
    wire [1:0] signal_mux_176;
    wire signal_eq_11;
    wire signal_or_140;
    wire signal_or_141;
    wire signal_or_142;
    wire signal_or_143;
    wire signal_or_144;
    wire signal_or_145;
    wire signal_and_133;
    wire [15:0] signal_mux_177;
    wire [15:0] signal_mux_178;
    wire [15:0] signal_mux_179;
    wire [9:0] signal_select_325;
    wire [9:0] signal_const_92;
    wire [9:0] signal_wire_21;
    wire [9:0] signal_add_1;
    wire signal_not_95;
    wire signal_not_96;
    wire signal_select_326;
    wire signal_mux_180;
    wire signal_eq_12;
    wire signal_and_134;
    wire signal_not_97;
    wire signal_wire_22;
    wire signal_and_135;
    wire signal_eq_13;
    wire signal_and_136;
    wire signal_select_327;
    wire signal_select_328;
    wire signal_select_329;
    wire signal_select_330;
    wire signal_select_331;
    wire signal_select_332;
    wire signal_select_333;
    wire signal_select_334;
    wire signal_select_335;
    wire signal_select_336;
    wire signal_select_337;
    wire signal_select_338;
    wire signal_select_339;
    wire signal_select_340;
    wire signal_select_341;
    wire signal_select_342;
    wire [15:0] signal_wire_23;
    wire [15:0] signal_wire_24;
    wire signal_wire_25;
    wire signal_not_98;
    wire signal_and_137;
    wire fresh_snapshot;
    wire [15:0] signal_mux_181;
    wire signal_select_343;
    wire [3:0] signal_select_344;
    reg signal_mux_182;
    wire signal_eq_14;
    wire signal_and_138;
    wire [15:0] signal_const_94;
    wire [15:0] signal_sub_1;
    wire signal_eq_15;
    wire signal_not_99;
    wire signal_and_139;
    wire signal_eq_16;
    wire signal_not_100;
    wire signal_eq_17;
    wire signal_lt_18;
    wire signal_not_101;
    wire signal_lt_19;
    wire signal_eq_18;
    wire signal_not_102;
    wire [1:0] signal_select_345;
    reg [15:0] signal_mux_183;
    wire [15:0] signal_wire_26;
    wire [15:0] signal_wire_27;
    wire [15:0] signal_wire_28;
    wire [15:0] signal_wire_29;
    wire [1:0] signal_select_346;
    reg [15:0] signal_mux_184;
    wire signal_eq_19;
    reg signal_mux_185;
    wire signal_and_140;
    wire signal_or_146;
    wire signal_or_147;
    wire signal_or_148;
    wire signal_or_149;
    wire taken;
    wire [9:0] signal_mux_186;
    wire [9:0] signal_mux_187;
    wire [9:0] signal_mux_188;
    wire [9:0] signal_mux_189;
    wire signal_wire_30;
    wire signal_or_150;
    wire signal_mux_190;
    wire signal_mux_191;
    wire signal_wire_31;
    wire [4:0] signal_const_97;
    wire signal_eq_20;
    wire [4:0] signal_const_98;
    wire signal_eq_21;
    wire [4:0] signal_const_99;
    wire signal_eq_22;
    wire [4:0] signal_const_100;
    wire signal_eq_23;
    wire [2:0] signal_const_101;
    wire [2:0] signal_select_347;
    wire signal_lt_20;
    wire [4:0] signal_const_102;
    wire signal_eq_24;
    wire signal_and_141;
    wire [4:0] signal_const_103;
    wire signal_eq_25;
    wire [4:0] signal_const_104;
    wire signal_eq_26;
    wire [4:0] signal_const_105;
    wire signal_eq_27;
    wire [3:0] signal_select_348;
    wire signal_lt_21;
    wire [4:0] signal_const_107;
    wire signal_eq_28;
    wire signal_and_142;
    wire [4:0] signal_const_108;
    wire signal_eq_29;
    wire [4:0] signal_const_109;
    wire signal_eq_30;
    wire [4:0] signal_const_110;
    wire signal_eq_31;
    wire signal_or_151;
    wire signal_or_152;
    wire signal_or_153;
    wire signal_or_154;
    wire signal_or_155;
    wire signal_or_156;
    wire signal_or_157;
    wire signal_or_158;
    wire signal_or_159;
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
    wire op_illegal;
    wire [4:0] signal_const_111;
    wire signal_eq_32;
    wire signal_or_170;
    wire signal_mux_192;
    wire signal_mux_193;
    wire signal_wire_32;
    wire signal_wire_33;
    wire [4:0] signal_const_112;
    wire signal_eq_33;
    wire signal_and_143;
    wire signal_wire_34;
    wire [4:0] signal_const_113;
    wire signal_eq_34;
    wire signal_and_144;
    wire signal_wire_35;
    wire [4:0] signal_const_114;
    wire signal_eq_35;
    wire [4:0] signal_const_115;
    wire signal_eq_36;
    wire signal_or_171;
    wire signal_and_145;
    wire signal_or_172;
    wire stall;
    wire signal_mux_194;
    wire signal_wire_36;
    wire [4:0] signal_const_116;
    wire signal_eq_37;
    wire [4:0] signal_const_117;
    wire signal_eq_38;
    wire [4:0] signal_const_118;
    wire [31:0] signal_wire_37;
    wire [4:0] opcode;
    wire signal_eq_39;
    wire signal_or_173;
    wire signal_or_174;
    wire wait_for_deadline;
    wire signal_mux_195;
    assign signal_and = signal_and_3 & signal_eq_33;
    assign signal_and_1 = signal_and_3 & signal_eq_34;
    assign signal_and_2 = signal_and_3 & signal_eq_36;
    assign signal_select = signal_wire_37[15:8];
    assign signal_mux = fresh_snapshot ? signal_wire : signal_mux_8;
    assign signal_mux_1 = fresh_snapshot ? signal_wire_16 : signal_mux_113;
    assign signal_mux_2 = fresh_snapshot ? signal_wire_18 : signal_mux_115;
    assign signal_mux_3 = fresh_snapshot ? signal_wire_3 : signal_mux_38;
    assign signal_mux_4 = fresh_snapshot ? signal_wire_1 : signal_mux_21;
    assign signal_mux_5 = fresh_snapshot ? signal_wire_7 : signal_mux_87;
    assign signal_mux_6 = fresh_snapshot ? signal_wire_5 : signal_mux_28;
    assign signal_or = fresh_snapshot | commit_now;
    assign signal_not = ~ stall;
    assign signal_not_1 = ~ wait_for_deadline;
    assign signal_and_3 = signal_not_1 & signal_not;
    assign signal_and_4 = signal_and_3 & signal_or;
    assign signal_const = 1'b0;
    assign signal_select_1 = signal_wire_37[23:23];
    assign signal_wire = th$staged$restart;
    assign signal_mux_7 = signal_eq_21 ? signal_select_1 : signal_wire;
    assign signal_mux_8 = fresh_snapshot ? signal_const : signal_mux_7;
    assign signal_mux_9 = commit_now ? signal_const : signal_mux_8;
    assign signal_mux_10 = stall ? signal_wire : signal_mux_9;
    assign signal_mux_11 = wait_for_deadline ? signal_wire : signal_mux_10;
    assign signal_const_2 = 3'b000;
    assign signal_mux_12 = commit_now ? signal_const_2 : signal_mux_113;
    assign signal_mux_13 = stall ? signal_wire_16 : signal_mux_12;
    assign signal_mux_14 = wait_for_deadline ? signal_wire_16 : signal_mux_13;
    assign signal_mux_15 = commit_now ? signal_const : signal_mux_115;
    assign signal_mux_16 = stall ? signal_wire_18 : signal_mux_15;
    assign signal_mux_17 = wait_for_deadline ? signal_wire_18 : signal_mux_16;
    assign signal_const_4 = 8'b00000000;
    assign signal_mux_18 = commit_now ? signal_const_4 : signal_mux_38;
    assign signal_mux_19 = stall ? signal_wire_3 : signal_mux_18;
    assign signal_mux_20 = wait_for_deadline ? signal_wire_3 : signal_mux_19;
    assign signal_not_2 = ~ signal_or_25;
    assign signal_select_2 = signal_wire_1[0:0];
    assign signal_and_5 = signal_select_2 & signal_not_2;
    assign signal_or_1 = signal_or_51 | signal_and_5;
    assign signal_not_3 = ~ signal_or_28;
    assign signal_select_3 = signal_wire_1[1:1];
    assign signal_and_6 = signal_select_3 & signal_not_3;
    assign signal_or_2 = signal_or_55 | signal_and_6;
    assign signal_not_4 = ~ signal_or_31;
    assign signal_select_4 = signal_wire_1[2:2];
    assign signal_and_7 = signal_select_4 & signal_not_4;
    assign signal_or_3 = signal_or_59 | signal_and_7;
    assign signal_not_5 = ~ signal_or_34;
    assign signal_select_5 = signal_wire_1[3:3];
    assign signal_and_8 = signal_select_5 & signal_not_5;
    assign signal_or_4 = signal_or_63 | signal_and_8;
    assign signal_not_6 = ~ signal_or_37;
    assign signal_select_6 = signal_wire_1[4:4];
    assign signal_and_9 = signal_select_6 & signal_not_6;
    assign signal_or_5 = signal_or_67 | signal_and_9;
    assign signal_not_7 = ~ signal_or_40;
    assign signal_select_7 = signal_wire_1[5:5];
    assign signal_and_10 = signal_select_7 & signal_not_7;
    assign signal_or_6 = signal_or_71 | signal_and_10;
    assign signal_not_8 = ~ signal_or_43;
    assign signal_select_8 = signal_wire_1[6:6];
    assign signal_and_11 = signal_select_8 & signal_not_8;
    assign signal_or_7 = signal_or_75 | signal_and_11;
    assign signal_not_9 = ~ signal_or_46;
    assign signal_select_9 = signal_wire_1[7:7];
    assign signal_and_12 = signal_select_9 & signal_not_9;
    assign signal_or_8 = signal_or_79 | signal_and_12;
    assign signal_cat = { signal_or_8,
                          signal_or_7,
                          signal_or_6,
                          signal_or_5,
                          signal_or_4,
                          signal_or_3,
                          signal_or_2,
                          signal_or_1 };
    assign signal_mux_21 = fresh_snapshot ? signal_const_4 : signal_cat;
    assign signal_mux_22 = commit_now ? signal_const_4 : signal_mux_21;
    assign signal_mux_23 = stall ? signal_wire_1 : signal_mux_22;
    assign signal_mux_24 = wait_for_deadline ? signal_wire_1 : signal_mux_23;
    assign signal_const_7 = 16'b0000000000000000;
    assign signal_mux_25 = commit_now ? signal_const_7 : signal_mux_87;
    assign signal_mux_26 = stall ? signal_wire_7 : signal_mux_25;
    assign signal_mux_27 = wait_for_deadline ? signal_wire_7 : signal_mux_26;
    assign signal_not_10 = ~ signal_or_50;
    assign signal_select_10 = signal_wire_5[0:0];
    assign signal_and_13 = signal_select_10 & signal_not_10;
    assign signal_or_9 = signal_and_42 | signal_and_13;
    assign signal_not_11 = ~ signal_or_54;
    assign signal_select_11 = signal_wire_5[1:1];
    assign signal_and_14 = signal_select_11 & signal_not_11;
    assign signal_or_10 = signal_and_45 | signal_and_14;
    assign signal_not_12 = ~ signal_or_58;
    assign signal_select_12 = signal_wire_5[2:2];
    assign signal_and_15 = signal_select_12 & signal_not_12;
    assign signal_or_11 = signal_and_48 | signal_and_15;
    assign signal_not_13 = ~ signal_or_62;
    assign signal_select_13 = signal_wire_5[3:3];
    assign signal_and_16 = signal_select_13 & signal_not_13;
    assign signal_or_12 = signal_and_51 | signal_and_16;
    assign signal_not_14 = ~ signal_or_66;
    assign signal_select_14 = signal_wire_5[4:4];
    assign signal_and_17 = signal_select_14 & signal_not_14;
    assign signal_or_13 = signal_and_54 | signal_and_17;
    assign signal_not_15 = ~ signal_or_70;
    assign signal_select_15 = signal_wire_5[5:5];
    assign signal_and_18 = signal_select_15 & signal_not_15;
    assign signal_or_14 = signal_and_57 | signal_and_18;
    assign signal_not_16 = ~ signal_or_74;
    assign signal_select_16 = signal_wire_5[6:6];
    assign signal_and_19 = signal_select_16 & signal_not_16;
    assign signal_or_15 = signal_and_60 | signal_and_19;
    assign signal_not_17 = ~ signal_or_78;
    assign signal_select_17 = signal_wire_5[7:7];
    assign signal_and_20 = signal_select_17 & signal_not_17;
    assign signal_or_16 = signal_and_63 | signal_and_20;
    assign signal_not_18 = ~ signal_or_82;
    assign signal_select_18 = signal_wire_5[8:8];
    assign signal_and_21 = signal_select_18 & signal_not_18;
    assign signal_or_17 = signal_or_81 | signal_and_21;
    assign signal_not_19 = ~ signal_or_86;
    assign signal_select_19 = signal_wire_5[9:9];
    assign signal_and_22 = signal_select_19 & signal_not_19;
    assign signal_or_18 = signal_or_85 | signal_and_22;
    assign signal_not_20 = ~ signal_or_90;
    assign signal_select_20 = signal_wire_5[10:10];
    assign signal_and_23 = signal_select_20 & signal_not_20;
    assign signal_or_19 = signal_or_89 | signal_and_23;
    assign signal_not_21 = ~ signal_or_94;
    assign signal_select_21 = signal_wire_5[11:11];
    assign signal_and_24 = signal_select_21 & signal_not_21;
    assign signal_or_20 = signal_or_93 | signal_and_24;
    assign signal_not_22 = ~ signal_or_98;
    assign signal_select_22 = signal_wire_5[12:12];
    assign signal_and_25 = signal_select_22 & signal_not_22;
    assign signal_or_21 = signal_or_97 | signal_and_25;
    assign signal_not_23 = ~ signal_or_102;
    assign signal_select_23 = signal_wire_5[13:13];
    assign signal_and_26 = signal_select_23 & signal_not_23;
    assign signal_or_22 = signal_or_101 | signal_and_26;
    assign signal_not_24 = ~ signal_or_106;
    assign signal_select_24 = signal_wire_5[14:14];
    assign signal_and_27 = signal_select_24 & signal_not_24;
    assign signal_or_23 = signal_or_105 | signal_and_27;
    assign signal_not_25 = ~ signal_or_112;
    assign signal_select_25 = signal_wire_5[15:15];
    assign signal_and_28 = signal_select_25 & signal_not_25;
    assign signal_or_24 = signal_or_110 | signal_and_28;
    assign signal_cat_1 = { signal_or_24,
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
                            signal_or_10,
                            signal_or_9 };
    assign signal_mux_28 = fresh_snapshot ? signal_const_7 : signal_cat_1;
    assign signal_mux_29 = commit_now ? signal_const_7 : signal_mux_28;
    assign signal_mux_30 = stall ? signal_wire_5 : signal_mux_29;
    assign signal_mux_31 = wait_for_deadline ? signal_wire_5 : signal_mux_30;
    assign signal_and_29 = commit_now & signal_or_121;
    assign signal_mux_32 = signal_and_29 ? signal_wire_23 : signal_mux_181;
    assign signal_mux_33 = stall ? signal_wire_24 : signal_mux_32;
    assign signal_mux_34 = wait_for_deadline ? signal_wire_24 : signal_mux_33;
    assign signal_and_30 = commit_now & signal_or_121;
    assign signal_not_26 = ~ signal_and_30;
    assign signal_and_31 = signal_and_135 & signal_not_26;
    assign signal_mux_35 = stall ? signal_wire_22 : signal_and_31;
    assign signal_mux_36 = wait_for_deadline ? signal_wire_22 : signal_mux_35;
    assign signal_not_27 = ~ signal_mux_115;
    assign signal_and_32 = signal_or_49 & signal_select_50;
    assign signal_select_26 = signal_mux_37[0:0];
    assign signal_or_25 = signal_select_26 | signal_and_32;
    assign signal_select_27 = signal_wire_3[0:0];
    assign signal_or_26 = signal_select_27 | signal_or_51;
    assign signal_or_27 = signal_or_26 | signal_or_25;
    assign signal_and_33 = signal_or_53 & signal_select_62;
    assign signal_select_28 = signal_mux_37[1:1];
    assign signal_or_28 = signal_select_28 | signal_and_33;
    assign signal_select_29 = signal_wire_3[1:1];
    assign signal_or_29 = signal_select_29 | signal_or_55;
    assign signal_or_30 = signal_or_29 | signal_or_28;
    assign signal_and_34 = signal_or_57 & signal_select_74;
    assign signal_select_30 = signal_mux_37[2:2];
    assign signal_or_31 = signal_select_30 | signal_and_34;
    assign signal_select_31 = signal_wire_3[2:2];
    assign signal_or_32 = signal_select_31 | signal_or_59;
    assign signal_or_33 = signal_or_32 | signal_or_31;
    assign signal_and_35 = signal_or_61 & signal_select_86;
    assign signal_select_32 = signal_mux_37[3:3];
    assign signal_or_34 = signal_select_32 | signal_and_35;
    assign signal_select_33 = signal_wire_3[3:3];
    assign signal_or_35 = signal_select_33 | signal_or_63;
    assign signal_or_36 = signal_or_35 | signal_or_34;
    assign signal_and_36 = signal_or_65 & signal_select_98;
    assign signal_select_34 = signal_mux_37[4:4];
    assign signal_or_37 = signal_select_34 | signal_and_36;
    assign signal_select_35 = signal_wire_3[4:4];
    assign signal_or_38 = signal_select_35 | signal_or_67;
    assign signal_or_39 = signal_or_38 | signal_or_37;
    assign signal_and_37 = signal_or_69 & signal_select_110;
    assign signal_select_36 = signal_mux_37[5:5];
    assign signal_or_40 = signal_select_36 | signal_and_37;
    assign signal_select_37 = signal_wire_3[5:5];
    assign signal_or_41 = signal_select_37 | signal_or_71;
    assign signal_or_42 = signal_or_41 | signal_or_40;
    assign signal_and_38 = signal_or_73 & signal_select_122;
    assign signal_select_38 = signal_mux_37[6:6];
    assign signal_or_43 = signal_select_38 | signal_and_38;
    assign signal_select_39 = signal_wire_3[6:6];
    assign signal_or_44 = signal_select_39 | signal_or_75;
    assign signal_or_45 = signal_or_44 | signal_or_43;
    assign signal_and_39 = signal_or_77 & signal_select_134;
    assign signal_const_13 = 2'b10;
    assign signal_eq = signal_select_236 == signal_const_13;
    assign signal_and_40 = signal_eq_27 & signal_eq;
    assign signal_mux_37 = signal_and_40 ? signal_cat_15 : signal_const_7;
    assign signal_select_40 = signal_mux_37[7:7];
    assign signal_or_46 = signal_select_40 | signal_and_39;
    assign signal_select_41 = signal_wire_3[7:7];
    assign signal_or_47 = signal_select_41 | signal_or_79;
    assign signal_or_48 = signal_or_47 | signal_or_46;
    assign signal_cat_2 = { signal_or_48,
                            signal_or_45,
                            signal_or_42,
                            signal_or_39,
                            signal_or_36,
                            signal_or_33,
                            signal_or_30,
                            signal_or_27 };
    assign signal_mux_38 = fresh_snapshot ? signal_const_4 : signal_cat_2;
    assign signal_eq_1 = signal_mux_38 == signal_const_4;
    assign signal_not_28 = ~ signal_select_50;
    assign signal_not_29 = ~ signal_mux_41;
    assign signal_select_42 = signal_mux_72[0:0];
    assign signal_and_41 = signal_select_42 & signal_not_29;
    assign signal_select_43 = signal_or_109[0:0];
    assign signal_or_49 = signal_select_43 | signal_and_41;
    assign signal_and_42 = signal_or_49 & signal_not_28;
    assign signal_select_44 = signal_wire_1[0:0];
    assign signal_select_45 = signal_wire_2[0:0];
    assign signal_select_46 = signal_wire_3[0:0];
    assign signal_mux_39 = signal_select_46 ? signal_select_44 : signal_select_45;
    assign signal_not_30 = ~ signal_mux_39;
    assign signal_select_47 = signal_wire_5[0:0];
    assign signal_select_48 = signal_wire_6[0:0];
    assign signal_select_49 = signal_wire_7[0:0];
    assign signal_mux_40 = signal_select_49 ? signal_select_47 : signal_select_48;
    assign signal_select_50 = signal_wire_4[0:0];
    assign signal_mux_41 = signal_select_50 ? signal_not_30 : signal_mux_40;
    assign signal_select_51 = signal_mux_72[0:0];
    assign signal_and_43 = signal_select_51 & signal_mux_41;
    assign signal_select_52 = signal_or_111[0:0];
    assign signal_or_50 = signal_select_52 | signal_and_43;
    assign signal_or_51 = signal_or_50 | signal_and_42;
    assign signal_select_53 = signal_wire_7[0:0];
    assign signal_or_52 = signal_select_53 | signal_or_51;
    assign signal_not_31 = ~ signal_select_62;
    assign signal_not_32 = ~ signal_mux_44;
    assign signal_select_54 = signal_mux_72[1:1];
    assign signal_and_44 = signal_select_54 & signal_not_32;
    assign signal_select_55 = signal_or_109[1:1];
    assign signal_or_53 = signal_select_55 | signal_and_44;
    assign signal_and_45 = signal_or_53 & signal_not_31;
    assign signal_select_56 = signal_wire_1[1:1];
    assign signal_select_57 = signal_wire_2[1:1];
    assign signal_select_58 = signal_wire_3[1:1];
    assign signal_mux_42 = signal_select_58 ? signal_select_56 : signal_select_57;
    assign signal_not_33 = ~ signal_mux_42;
    assign signal_select_59 = signal_wire_5[1:1];
    assign signal_select_60 = signal_wire_6[1:1];
    assign signal_select_61 = signal_wire_7[1:1];
    assign signal_mux_43 = signal_select_61 ? signal_select_59 : signal_select_60;
    assign signal_select_62 = signal_wire_4[1:1];
    assign signal_mux_44 = signal_select_62 ? signal_not_33 : signal_mux_43;
    assign signal_select_63 = signal_mux_72[1:1];
    assign signal_and_46 = signal_select_63 & signal_mux_44;
    assign signal_select_64 = signal_or_111[1:1];
    assign signal_or_54 = signal_select_64 | signal_and_46;
    assign signal_or_55 = signal_or_54 | signal_and_45;
    assign signal_select_65 = signal_wire_7[1:1];
    assign signal_or_56 = signal_select_65 | signal_or_55;
    assign signal_not_34 = ~ signal_select_74;
    assign signal_not_35 = ~ signal_mux_47;
    assign signal_select_66 = signal_mux_72[2:2];
    assign signal_and_47 = signal_select_66 & signal_not_35;
    assign signal_select_67 = signal_or_109[2:2];
    assign signal_or_57 = signal_select_67 | signal_and_47;
    assign signal_and_48 = signal_or_57 & signal_not_34;
    assign signal_select_68 = signal_wire_1[2:2];
    assign signal_select_69 = signal_wire_2[2:2];
    assign signal_select_70 = signal_wire_3[2:2];
    assign signal_mux_45 = signal_select_70 ? signal_select_68 : signal_select_69;
    assign signal_not_36 = ~ signal_mux_45;
    assign signal_select_71 = signal_wire_5[2:2];
    assign signal_select_72 = signal_wire_6[2:2];
    assign signal_select_73 = signal_wire_7[2:2];
    assign signal_mux_46 = signal_select_73 ? signal_select_71 : signal_select_72;
    assign signal_select_74 = signal_wire_4[2:2];
    assign signal_mux_47 = signal_select_74 ? signal_not_36 : signal_mux_46;
    assign signal_select_75 = signal_mux_72[2:2];
    assign signal_and_49 = signal_select_75 & signal_mux_47;
    assign signal_select_76 = signal_or_111[2:2];
    assign signal_or_58 = signal_select_76 | signal_and_49;
    assign signal_or_59 = signal_or_58 | signal_and_48;
    assign signal_select_77 = signal_wire_7[2:2];
    assign signal_or_60 = signal_select_77 | signal_or_59;
    assign signal_not_37 = ~ signal_select_86;
    assign signal_not_38 = ~ signal_mux_50;
    assign signal_select_78 = signal_mux_72[3:3];
    assign signal_and_50 = signal_select_78 & signal_not_38;
    assign signal_select_79 = signal_or_109[3:3];
    assign signal_or_61 = signal_select_79 | signal_and_50;
    assign signal_and_51 = signal_or_61 & signal_not_37;
    assign signal_select_80 = signal_wire_1[3:3];
    assign signal_select_81 = signal_wire_2[3:3];
    assign signal_select_82 = signal_wire_3[3:3];
    assign signal_mux_48 = signal_select_82 ? signal_select_80 : signal_select_81;
    assign signal_not_39 = ~ signal_mux_48;
    assign signal_select_83 = signal_wire_5[3:3];
    assign signal_select_84 = signal_wire_6[3:3];
    assign signal_select_85 = signal_wire_7[3:3];
    assign signal_mux_49 = signal_select_85 ? signal_select_83 : signal_select_84;
    assign signal_select_86 = signal_wire_4[3:3];
    assign signal_mux_50 = signal_select_86 ? signal_not_39 : signal_mux_49;
    assign signal_select_87 = signal_mux_72[3:3];
    assign signal_and_52 = signal_select_87 & signal_mux_50;
    assign signal_select_88 = signal_or_111[3:3];
    assign signal_or_62 = signal_select_88 | signal_and_52;
    assign signal_or_63 = signal_or_62 | signal_and_51;
    assign signal_select_89 = signal_wire_7[3:3];
    assign signal_or_64 = signal_select_89 | signal_or_63;
    assign signal_not_40 = ~ signal_select_98;
    assign signal_not_41 = ~ signal_mux_53;
    assign signal_select_90 = signal_mux_72[4:4];
    assign signal_and_53 = signal_select_90 & signal_not_41;
    assign signal_select_91 = signal_or_109[4:4];
    assign signal_or_65 = signal_select_91 | signal_and_53;
    assign signal_and_54 = signal_or_65 & signal_not_40;
    assign signal_select_92 = signal_wire_1[4:4];
    assign signal_select_93 = signal_wire_2[4:4];
    assign signal_select_94 = signal_wire_3[4:4];
    assign signal_mux_51 = signal_select_94 ? signal_select_92 : signal_select_93;
    assign signal_not_42 = ~ signal_mux_51;
    assign signal_select_95 = signal_wire_5[4:4];
    assign signal_select_96 = signal_wire_6[4:4];
    assign signal_select_97 = signal_wire_7[4:4];
    assign signal_mux_52 = signal_select_97 ? signal_select_95 : signal_select_96;
    assign signal_select_98 = signal_wire_4[4:4];
    assign signal_mux_53 = signal_select_98 ? signal_not_42 : signal_mux_52;
    assign signal_select_99 = signal_mux_72[4:4];
    assign signal_and_55 = signal_select_99 & signal_mux_53;
    assign signal_select_100 = signal_or_111[4:4];
    assign signal_or_66 = signal_select_100 | signal_and_55;
    assign signal_or_67 = signal_or_66 | signal_and_54;
    assign signal_select_101 = signal_wire_7[4:4];
    assign signal_or_68 = signal_select_101 | signal_or_67;
    assign signal_not_43 = ~ signal_select_110;
    assign signal_not_44 = ~ signal_mux_56;
    assign signal_select_102 = signal_mux_72[5:5];
    assign signal_and_56 = signal_select_102 & signal_not_44;
    assign signal_select_103 = signal_or_109[5:5];
    assign signal_or_69 = signal_select_103 | signal_and_56;
    assign signal_and_57 = signal_or_69 & signal_not_43;
    assign signal_select_104 = signal_wire_1[5:5];
    assign signal_select_105 = signal_wire_2[5:5];
    assign signal_select_106 = signal_wire_3[5:5];
    assign signal_mux_54 = signal_select_106 ? signal_select_104 : signal_select_105;
    assign signal_not_45 = ~ signal_mux_54;
    assign signal_select_107 = signal_wire_5[5:5];
    assign signal_select_108 = signal_wire_6[5:5];
    assign signal_select_109 = signal_wire_7[5:5];
    assign signal_mux_55 = signal_select_109 ? signal_select_107 : signal_select_108;
    assign signal_select_110 = signal_wire_4[5:5];
    assign signal_mux_56 = signal_select_110 ? signal_not_45 : signal_mux_55;
    assign signal_select_111 = signal_mux_72[5:5];
    assign signal_and_58 = signal_select_111 & signal_mux_56;
    assign signal_select_112 = signal_or_111[5:5];
    assign signal_or_70 = signal_select_112 | signal_and_58;
    assign signal_or_71 = signal_or_70 | signal_and_57;
    assign signal_select_113 = signal_wire_7[5:5];
    assign signal_or_72 = signal_select_113 | signal_or_71;
    assign signal_not_46 = ~ signal_select_122;
    assign signal_not_47 = ~ signal_mux_59;
    assign signal_select_114 = signal_mux_72[6:6];
    assign signal_and_59 = signal_select_114 & signal_not_47;
    assign signal_select_115 = signal_or_109[6:6];
    assign signal_or_73 = signal_select_115 | signal_and_59;
    assign signal_and_60 = signal_or_73 & signal_not_46;
    assign signal_select_116 = signal_wire_1[6:6];
    assign signal_select_117 = signal_wire_2[6:6];
    assign signal_select_118 = signal_wire_3[6:6];
    assign signal_mux_57 = signal_select_118 ? signal_select_116 : signal_select_117;
    assign signal_not_48 = ~ signal_mux_57;
    assign signal_select_119 = signal_wire_5[6:6];
    assign signal_select_120 = signal_wire_6[6:6];
    assign signal_select_121 = signal_wire_7[6:6];
    assign signal_mux_58 = signal_select_121 ? signal_select_119 : signal_select_120;
    assign signal_select_122 = signal_wire_4[6:6];
    assign signal_mux_59 = signal_select_122 ? signal_not_48 : signal_mux_58;
    assign signal_select_123 = signal_mux_72[6:6];
    assign signal_and_61 = signal_select_123 & signal_mux_59;
    assign signal_select_124 = signal_or_111[6:6];
    assign signal_or_74 = signal_select_124 | signal_and_61;
    assign signal_or_75 = signal_or_74 | signal_and_60;
    assign signal_select_125 = signal_wire_7[6:6];
    assign signal_or_76 = signal_select_125 | signal_or_75;
    assign signal_not_49 = ~ signal_select_134;
    assign signal_not_50 = ~ signal_mux_62;
    assign signal_select_126 = signal_mux_72[7:7];
    assign signal_and_62 = signal_select_126 & signal_not_50;
    assign signal_select_127 = signal_or_109[7:7];
    assign signal_or_77 = signal_select_127 | signal_and_62;
    assign signal_and_63 = signal_or_77 & signal_not_49;
    assign signal_wire_1 = th$staged$oe;
    assign signal_select_128 = signal_wire_1[7:7];
    assign signal_wire_2 = pin_oe;
    assign signal_select_129 = signal_wire_2[7:7];
    assign signal_wire_3 = th$staged$oe_mask;
    assign signal_select_130 = signal_wire_3[7:7];
    assign signal_mux_60 = signal_select_130 ? signal_select_128 : signal_select_129;
    assign signal_not_51 = ~ signal_mux_60;
    assign signal_select_131 = signal_wire_5[7:7];
    assign signal_select_132 = signal_wire_6[7:7];
    assign signal_select_133 = signal_wire_7[7:7];
    assign signal_mux_61 = signal_select_133 ? signal_select_131 : signal_select_132;
    assign signal_wire_4 = open_drain;
    assign signal_select_134 = signal_wire_4[7:7];
    assign signal_mux_62 = signal_select_134 ? signal_not_51 : signal_mux_61;
    assign signal_select_135 = signal_mux_72[7:7];
    assign signal_and_64 = signal_select_135 & signal_mux_62;
    assign signal_select_136 = signal_or_111[7:7];
    assign signal_or_78 = signal_select_136 | signal_and_64;
    assign signal_or_79 = signal_or_78 | signal_and_63;
    assign signal_select_137 = signal_wire_7[7:7];
    assign signal_or_80 = signal_select_137 | signal_or_79;
    assign signal_not_52 = ~ signal_mux_63;
    assign signal_select_138 = signal_mux_72[8:8];
    assign signal_and_65 = signal_select_138 & signal_not_52;
    assign signal_select_139 = signal_or_109[8:8];
    assign signal_or_81 = signal_select_139 | signal_and_65;
    assign signal_select_140 = signal_wire_5[8:8];
    assign signal_select_141 = signal_wire_6[8:8];
    assign signal_select_142 = signal_wire_7[8:8];
    assign signal_mux_63 = signal_select_142 ? signal_select_140 : signal_select_141;
    assign signal_select_143 = signal_mux_72[8:8];
    assign signal_and_66 = signal_select_143 & signal_mux_63;
    assign signal_select_144 = signal_or_111[8:8];
    assign signal_or_82 = signal_select_144 | signal_and_66;
    assign signal_or_83 = signal_or_82 | signal_or_81;
    assign signal_select_145 = signal_wire_7[8:8];
    assign signal_or_84 = signal_select_145 | signal_or_83;
    assign signal_not_53 = ~ signal_mux_64;
    assign signal_select_146 = signal_mux_72[9:9];
    assign signal_and_67 = signal_select_146 & signal_not_53;
    assign signal_select_147 = signal_or_109[9:9];
    assign signal_or_85 = signal_select_147 | signal_and_67;
    assign signal_select_148 = signal_wire_5[9:9];
    assign signal_select_149 = signal_wire_6[9:9];
    assign signal_select_150 = signal_wire_7[9:9];
    assign signal_mux_64 = signal_select_150 ? signal_select_148 : signal_select_149;
    assign signal_select_151 = signal_mux_72[9:9];
    assign signal_and_68 = signal_select_151 & signal_mux_64;
    assign signal_select_152 = signal_or_111[9:9];
    assign signal_or_86 = signal_select_152 | signal_and_68;
    assign signal_or_87 = signal_or_86 | signal_or_85;
    assign signal_select_153 = signal_wire_7[9:9];
    assign signal_or_88 = signal_select_153 | signal_or_87;
    assign signal_not_54 = ~ signal_mux_65;
    assign signal_select_154 = signal_mux_72[10:10];
    assign signal_and_69 = signal_select_154 & signal_not_54;
    assign signal_select_155 = signal_or_109[10:10];
    assign signal_or_89 = signal_select_155 | signal_and_69;
    assign signal_select_156 = signal_wire_5[10:10];
    assign signal_select_157 = signal_wire_6[10:10];
    assign signal_select_158 = signal_wire_7[10:10];
    assign signal_mux_65 = signal_select_158 ? signal_select_156 : signal_select_157;
    assign signal_select_159 = signal_mux_72[10:10];
    assign signal_and_70 = signal_select_159 & signal_mux_65;
    assign signal_select_160 = signal_or_111[10:10];
    assign signal_or_90 = signal_select_160 | signal_and_70;
    assign signal_or_91 = signal_or_90 | signal_or_89;
    assign signal_select_161 = signal_wire_7[10:10];
    assign signal_or_92 = signal_select_161 | signal_or_91;
    assign signal_not_55 = ~ signal_mux_66;
    assign signal_select_162 = signal_mux_72[11:11];
    assign signal_and_71 = signal_select_162 & signal_not_55;
    assign signal_select_163 = signal_or_109[11:11];
    assign signal_or_93 = signal_select_163 | signal_and_71;
    assign signal_select_164 = signal_wire_5[11:11];
    assign signal_select_165 = signal_wire_6[11:11];
    assign signal_select_166 = signal_wire_7[11:11];
    assign signal_mux_66 = signal_select_166 ? signal_select_164 : signal_select_165;
    assign signal_select_167 = signal_mux_72[11:11];
    assign signal_and_72 = signal_select_167 & signal_mux_66;
    assign signal_select_168 = signal_or_111[11:11];
    assign signal_or_94 = signal_select_168 | signal_and_72;
    assign signal_or_95 = signal_or_94 | signal_or_93;
    assign signal_select_169 = signal_wire_7[11:11];
    assign signal_or_96 = signal_select_169 | signal_or_95;
    assign signal_not_56 = ~ signal_mux_67;
    assign signal_select_170 = signal_mux_72[12:12];
    assign signal_and_73 = signal_select_170 & signal_not_56;
    assign signal_select_171 = signal_or_109[12:12];
    assign signal_or_97 = signal_select_171 | signal_and_73;
    assign signal_select_172 = signal_wire_5[12:12];
    assign signal_select_173 = signal_wire_6[12:12];
    assign signal_select_174 = signal_wire_7[12:12];
    assign signal_mux_67 = signal_select_174 ? signal_select_172 : signal_select_173;
    assign signal_select_175 = signal_mux_72[12:12];
    assign signal_and_74 = signal_select_175 & signal_mux_67;
    assign signal_select_176 = signal_or_111[12:12];
    assign signal_or_98 = signal_select_176 | signal_and_74;
    assign signal_or_99 = signal_or_98 | signal_or_97;
    assign signal_select_177 = signal_wire_7[12:12];
    assign signal_or_100 = signal_select_177 | signal_or_99;
    assign signal_not_57 = ~ signal_mux_68;
    assign signal_select_178 = signal_mux_72[13:13];
    assign signal_and_75 = signal_select_178 & signal_not_57;
    assign signal_select_179 = signal_or_109[13:13];
    assign signal_or_101 = signal_select_179 | signal_and_75;
    assign signal_select_180 = signal_wire_5[13:13];
    assign signal_select_181 = signal_wire_6[13:13];
    assign signal_select_182 = signal_wire_7[13:13];
    assign signal_mux_68 = signal_select_182 ? signal_select_180 : signal_select_181;
    assign signal_select_183 = signal_mux_72[13:13];
    assign signal_and_76 = signal_select_183 & signal_mux_68;
    assign signal_select_184 = signal_or_111[13:13];
    assign signal_or_102 = signal_select_184 | signal_and_76;
    assign signal_or_103 = signal_or_102 | signal_or_101;
    assign signal_select_185 = signal_wire_7[13:13];
    assign signal_or_104 = signal_select_185 | signal_or_103;
    assign signal_not_58 = ~ signal_mux_69;
    assign signal_select_186 = signal_mux_72[14:14];
    assign signal_and_77 = signal_select_186 & signal_not_58;
    assign signal_select_187 = signal_or_109[14:14];
    assign signal_or_105 = signal_select_187 | signal_and_77;
    assign signal_select_188 = signal_wire_5[14:14];
    assign signal_select_189 = signal_wire_6[14:14];
    assign signal_select_190 = signal_wire_7[14:14];
    assign signal_mux_69 = signal_select_190 ? signal_select_188 : signal_select_189;
    assign signal_select_191 = signal_mux_72[14:14];
    assign signal_and_78 = signal_select_191 & signal_mux_69;
    assign signal_select_192 = signal_or_111[14:14];
    assign signal_or_106 = signal_select_192 | signal_and_78;
    assign signal_or_107 = signal_or_106 | signal_or_105;
    assign signal_select_193 = signal_wire_7[14:14];
    assign signal_or_108 = signal_select_193 | signal_or_107;
    assign signal_not_59 = ~ signal_mux_71;
    assign signal_select_194 = signal_mux_72[15:15];
    assign signal_and_79 = signal_select_194 & signal_not_59;
    assign signal_and_80 = signal_mux_85 & signal_mux_80;
    assign signal_const_17 = 2'b01;
    assign signal_eq_2 = signal_select_236 == signal_const_17;
    assign signal_and_81 = signal_eq_27 & signal_eq_2;
    assign signal_mux_70 = signal_and_81 ? signal_cat_15 : signal_const_7;
    assign signal_or_109 = signal_mux_70 | signal_and_80;
    assign signal_select_195 = signal_or_109[15:15];
    assign signal_or_110 = signal_select_195 | signal_and_79;
    assign signal_wire_5 = th$staged$value;
    assign signal_select_196 = signal_wire_5[15:15];
    assign signal_wire_6 = pin_out;
    assign signal_select_197 = signal_wire_6[15:15];
    assign signal_select_198 = signal_wire_7[15:15];
    assign signal_mux_71 = signal_select_198 ? signal_select_196 : signal_select_197;
    assign signal_const_19 = 2'b11;
    assign signal_eq_3 = signal_select_236 == signal_const_19;
    assign signal_and_82 = signal_eq_27 & signal_eq_3;
    assign signal_mux_72 = signal_and_82 ? signal_cat_15 : signal_const_7;
    assign signal_select_199 = signal_mux_72[15:15];
    assign signal_and_83 = signal_select_199 & signal_mux_71;
    assign signal_select_200 = signal_mux_79[15:8];
    assign signal_select_201 = signal_mux_79[7:0];
    assign signal_cat_3 = { signal_select_201,
                            signal_select_200 };
    assign signal_select_202 = signal_mux_78[15:12];
    assign signal_select_203 = signal_mux_78[11:0];
    assign signal_cat_4 = { signal_select_203,
                            signal_select_202 };
    assign signal_select_204 = signal_mux_77[15:14];
    assign signal_select_205 = signal_mux_77[13:0];
    assign signal_cat_5 = { signal_select_205,
                            signal_select_204 };
    assign signal_select_206 = out_bits[15:15];
    assign signal_select_207 = out_bits[14:0];
    assign signal_cat_6 = { signal_select_207,
                            signal_select_206 };
    assign signal_select_208 = signal_mux_75[15:8];
    assign signal_cat_7 = { signal_const_4,
                            signal_select_208 };
    assign signal_select_209 = signal_mux_74[15:4];
    assign signal_const_21 = 4'b0000;
    assign signal_cat_8 = { signal_const_21,
                            signal_select_209 };
    assign signal_select_210 = signal_mux_73[15:2];
    assign signal_const_22 = 2'b00;
    assign signal_cat_9 = { signal_const_22,
                            signal_select_210 };
    assign signal_select_211 = signal_wire_26[15:1];
    assign signal_cat_10 = { signal_const,
                             signal_select_211 };
    assign signal_select_212 = signal_not_94[0:0];
    assign signal_mux_73 = signal_select_212 ? signal_cat_10 : signal_wire_26;
    assign signal_select_213 = signal_not_94[1:1];
    assign signal_mux_74 = signal_select_213 ? signal_cat_9 : signal_mux_73;
    assign signal_select_214 = signal_not_94[2:2];
    assign signal_mux_75 = signal_select_214 ? signal_cat_8 : signal_mux_74;
    assign signal_select_215 = signal_not_94[3:3];
    assign signal_mux_76 = signal_select_215 ? signal_cat_7 : signal_mux_75;
    assign signal_and_84 = signal_wire_26 & signal_cat_46;
    assign out_bits = signal_select_322 ? signal_mux_76 : signal_and_84;
    assign signal_select_216 = signal_select_344[0:0];
    assign signal_mux_77 = signal_select_216 ? signal_cat_6 : out_bits;
    assign signal_select_217 = signal_select_344[1:1];
    assign signal_mux_78 = signal_select_217 ? signal_cat_5 : signal_mux_77;
    assign signal_select_218 = signal_select_344[2:2];
    assign signal_mux_79 = signal_select_218 ? signal_cat_4 : signal_mux_78;
    assign signal_select_219 = signal_select_344[3:3];
    assign signal_mux_80 = signal_select_219 ? signal_cat_3 : signal_mux_79;
    assign signal_not_60 = ~ signal_mux_80;
    assign signal_select_220 = signal_mux_83[15:8];
    assign signal_select_221 = signal_mux_83[7:0];
    assign signal_cat_11 = { signal_select_221,
                             signal_select_220 };
    assign signal_select_222 = signal_mux_82[15:12];
    assign signal_select_223 = signal_mux_82[11:0];
    assign signal_cat_12 = { signal_select_223,
                             signal_select_222 };
    assign signal_select_224 = signal_mux_81[15:14];
    assign signal_select_225 = signal_mux_81[13:0];
    assign signal_cat_13 = { signal_select_225,
                             signal_select_224 };
    assign signal_select_226 = signal_cat_46[15:15];
    assign signal_select_227 = signal_cat_46[14:0];
    assign signal_cat_14 = { signal_select_227,
                             signal_select_226 };
    assign signal_select_228 = signal_select_344[0:0];
    assign signal_mux_81 = signal_select_228 ? signal_cat_14 : signal_cat_46;
    assign signal_select_229 = signal_select_344[1:1];
    assign signal_mux_82 = signal_select_229 ? signal_cat_13 : signal_mux_81;
    assign signal_select_230 = signal_select_344[2:2];
    assign signal_mux_83 = signal_select_230 ? signal_cat_12 : signal_mux_82;
    assign signal_select_231 = signal_select_344[3:3];
    assign signal_mux_84 = signal_select_231 ? signal_cat_11 : signal_mux_83;
    assign signal_mux_85 = signal_eq_26 ? signal_mux_84 : signal_const_7;
    assign signal_and_85 = signal_mux_85 & signal_not_60;
    assign signal_and_86 = signal_not_61 & signal_and_94;
    assign signal_and_87 = signal_not_61 & signal_and_96;
    assign signal_and_88 = signal_not_61 & signal_and_98;
    assign signal_and_89 = signal_not_61 & signal_and_100;
    assign signal_and_90 = signal_not_61 & signal_and_103;
    assign signal_and_91 = signal_not_61 & signal_and_106;
    assign signal_and_92 = signal_not_61 & signal_and_109;
    assign signal_not_61 = ~ signal_select_235;
    assign signal_and_93 = signal_not_61 & signal_and_112;
    assign signal_and_94 = signal_not_62 & signal_and_102;
    assign signal_and_95 = signal_select_235 & signal_and_94;
    assign signal_and_96 = signal_not_62 & signal_and_105;
    assign signal_and_97 = signal_select_235 & signal_and_96;
    assign signal_and_98 = signal_not_62 & signal_and_108;
    assign signal_and_99 = signal_select_235 & signal_and_98;
    assign signal_not_62 = ~ signal_select_234;
    assign signal_and_100 = signal_not_62 & signal_and_111;
    assign signal_and_101 = signal_select_235 & signal_and_100;
    assign signal_and_102 = signal_not_63 & signal_not_64;
    assign signal_and_103 = signal_select_234 & signal_and_102;
    assign signal_and_104 = signal_select_235 & signal_and_103;
    assign signal_not_63 = ~ signal_select_233;
    assign signal_and_105 = signal_not_63 & signal_select_232;
    assign signal_and_106 = signal_select_234 & signal_and_105;
    assign signal_and_107 = signal_select_235 & signal_and_106;
    assign signal_not_64 = ~ signal_select_232;
    assign signal_and_108 = signal_select_233 & signal_not_64;
    assign signal_and_109 = signal_select_234 & signal_and_108;
    assign signal_and_110 = signal_select_235 & signal_and_109;
    assign signal_select_232 = signal_select_344[0:0];
    assign signal_select_233 = signal_select_344[1:1];
    assign signal_and_111 = signal_select_233 & signal_select_232;
    assign signal_select_234 = signal_select_344[2:2];
    assign signal_and_112 = signal_select_234 & signal_and_111;
    assign signal_select_235 = signal_select_344[3:3];
    assign signal_and_113 = signal_select_235 & signal_and_112;
    assign signal_cat_15 = { signal_and_113,
                             signal_and_110,
                             signal_and_107,
                             signal_and_104,
                             signal_and_101,
                             signal_and_99,
                             signal_and_97,
                             signal_and_95,
                             signal_and_93,
                             signal_and_92,
                             signal_and_91,
                             signal_and_90,
                             signal_and_89,
                             signal_and_88,
                             signal_and_87,
                             signal_and_86 };
    assign signal_select_236 = signal_wire_37[22:21];
    assign signal_eq_4 = signal_select_236 == signal_const_22;
    assign signal_and_114 = signal_eq_27 & signal_eq_4;
    assign signal_mux_86 = signal_and_114 ? signal_cat_15 : signal_const_7;
    assign signal_or_111 = signal_mux_86 | signal_and_85;
    assign signal_select_237 = signal_or_111[15:15];
    assign signal_or_112 = signal_select_237 | signal_and_83;
    assign signal_or_113 = signal_or_112 | signal_or_110;
    assign signal_wire_7 = th$staged$mask;
    assign signal_select_238 = signal_wire_7[15:15];
    assign signal_or_114 = signal_select_238 | signal_or_113;
    assign signal_cat_16 = { signal_or_114,
                             signal_or_108,
                             signal_or_104,
                             signal_or_100,
                             signal_or_96,
                             signal_or_92,
                             signal_or_88,
                             signal_or_84,
                             signal_or_80,
                             signal_or_76,
                             signal_or_72,
                             signal_or_68,
                             signal_or_64,
                             signal_or_60,
                             signal_or_56,
                             signal_or_52 };
    assign signal_mux_87 = fresh_snapshot ? signal_const_7 : signal_cat_16;
    assign signal_eq_5 = signal_mux_87 == signal_const_7;
    assign signal_and_115 = signal_eq_5 & signal_eq_1;
    assign signal_and_116 = signal_and_115 & signal_not_27;
    assign signal_not_65 = ~ signal_and_116;
    assign signal_wire_8 = deadline_now;
    assign signal_not_66 = ~ signal_wire_8;
    assign signal_not_67 = ~ signal_or_121;
    assign signal_and_117 = signal_not_67 & signal_not_66;
    assign signal_and_118 = signal_and_117 & signal_not_65;
    assign signal_or_115 = signal_and_118 | signal_and_123;
    assign signal_and_119 = commit_now & signal_or_115;
    assign signal_wire_9 = th$overrun;
    assign signal_or_116 = signal_wire_9 | signal_and_119;
    assign signal_mux_88 = stall ? signal_wire_9 : signal_or_116;
    assign signal_mux_89 = wait_for_deadline ? signal_wire_9 : signal_mux_88;
    assign signal_and_120 = signal_eq_20 & signal_wire_36;
    assign signal_wire_10 = th$relaxed;
    assign signal_or_117 = signal_wire_10 | signal_and_120;
    assign signal_mux_90 = stall ? signal_wire_10 : signal_or_117;
    assign signal_mux_91 = wait_for_deadline ? signal_wire_10 : signal_mux_90;
    assign signal_not_68 = ~ commit_now;
    assign signal_and_121 = signal_or_121 & signal_not_68;
    assign signal_mux_92 = stall ? signal_wire_25 : signal_and_121;
    assign signal_mux_93 = wait_for_deadline ? signal_wire_25 : signal_mux_92;
    assign signal_wire_11 = th$next_dur;
    assign signal_mux_94 = seal ? duration : signal_wire_11;
    assign signal_mux_95 = stall ? signal_wire_11 : signal_mux_94;
    assign signal_mux_96 = wait_for_deadline ? signal_wire_11 : signal_mux_95;
    assign gnd = 1'b0;
    assign signal_wire_12 = th$next_valid;
    assign signal_or_118 = signal_wire_12 | seal;
    assign signal_mux_97 = stall ? signal_wire_12 : signal_or_118;
    assign signal_mux_98 = wait_for_deadline ? gnd : signal_mux_97;
    assign vdd = 1'b1;
    assign seal = has_duration & signal_wire_36;
    assign signal_wire_13 = th$sealed;
    assign signal_or_119 = signal_wire_13 | seal;
    assign signal_mux_99 = stall ? signal_wire_13 : signal_or_119;
    assign signal_mux_100 = wait_for_deadline ? vdd : signal_mux_99;
    assign signal_or_120 = signal_wire_36 | commit_now;
    assign signal_mux_101 = stall ? signal_wire_36 : signal_or_120;
    assign signal_mux_102 = wait_for_deadline ? signal_wire_36 : signal_mux_101;
    assign signal_wire_14 = th$target;
    assign signal_mux_103 = commit_now ? duration : signal_wire_14;
    assign signal_mux_104 = stall ? signal_wire_14 : signal_mux_103;
    assign signal_mux_105 = wait_for_deadline ? signal_wire_14 : signal_mux_104;
    assign signal_wire_15 = th$elapsed;
    assign signal_mux_106 = fresh_snapshot ? signal_const_7 : signal_wire_15;
    assign signal_lt = signal_mux_106 < duration;
    assign signal_not_69 = ~ signal_lt;
    assign signal_select_239 = signal_wire_37[23:8];
    assign signal_select_240 = signal_select_242[1:0];
    always @* begin
        case (signal_select_240)
        0:
            signal_mux_107 <= signal_wire_29;
        1:
            signal_mux_107 <= signal_wire_28;
        2:
            signal_mux_107 <= signal_wire_27;
        default:
            signal_mux_107 <= signal_wire_26;
        endcase
    end
    assign signal_cat_17 = { signal_const_4,
                             signal_select_242 };
    assign signal_const_31 = 8'b11111100;
    assign signal_lt_1 = signal_select_242 < signal_const_31;
    assign signal_not_70 = ~ signal_lt_1;
    assign signal_mux_108 = signal_not_70 ? signal_mux_107 : signal_cat_17;
    assign duration = signal_eq_30 ? signal_select_239 : signal_mux_108;
    assign signal_eq_6 = duration == signal_const_7;
    assign signal_not_71 = ~ signal_eq_6;
    assign signal_not_72 = ~ signal_or_121;
    assign signal_and_122 = signal_not_72 & signal_not_71;
    assign signal_and_123 = signal_and_122 & signal_not_69;
    assign signal_not_73 = ~ signal_wire_36;
    assign signal_and_124 = signal_eq_20 & signal_not_73;
    assign signal_not_74 = ~ fresh_snapshot;
    assign signal_and_125 = signal_wire_25 & signal_not_74;
    assign signal_or_121 = signal_and_125 | signal_and_124;
    assign signal_or_122 = signal_or_121 | signal_and_123;
    assign signal_and_126 = commit_now & signal_or_122;
    assign signal_mux_109 = signal_and_126 ? signal_const_7 : signal_mux_106;
    assign signal_mux_110 = stall ? signal_wire_15 : signal_mux_109;
    assign signal_mux_111 = wait_for_deadline ? signal_wire_15 : signal_mux_110;
    assign signal_select_241 = signal_wire_37[26:24];
    assign signal_mux_112 = signal_eq_21 ? signal_select_241 : signal_wire_16;
    assign signal_mux_113 = fresh_snapshot ? signal_const_2 : signal_mux_112;
    assign signal_wire_16 = th$staged$clock;
    assign signal_wire_17 = th$clock;
    assign signal_and_127 = fresh_snapshot & signal_wire_18;
    assign signal_mux_114 = signal_and_127 ? signal_wire_16 : signal_wire_17;
    assign signal_wire_18 = th$staged$clock_valid;
    assign signal_or_123 = signal_wire_18 | signal_eq_21;
    assign signal_mux_115 = fresh_snapshot ? signal_const : signal_or_123;
    assign signal_not_75 = ~ signal_wire_36;
    assign signal_select_242 = signal_wire_37[7:0];
    assign signal_eq_7 = signal_select_242 == signal_const_4;
    assign signal_not_76 = ~ signal_eq_7;
    assign signal_or_124 = signal_eq_30 | signal_not_76;
    assign signal_not_77 = ~ signal_or_170;
    assign has_duration = signal_not_77 & signal_or_124;
    assign commit_now = has_duration & signal_not_75;
    assign signal_and_128 = commit_now & signal_mux_115;
    assign signal_mux_116 = signal_and_128 ? signal_mux_113 : signal_mux_114;
    assign signal_mux_117 = stall ? signal_wire_17 : signal_mux_116;
    assign signal_mux_118 = wait_for_deadline ? signal_wire_17 : signal_mux_117;
    assign signal_eq_8 = signal_mux_176 == signal_const_19;
    assign signal_and_129 = signal_or_145 & signal_eq_8;
    assign signal_mux_119 = signal_and_129 ? signal_mux_171 : signal_wire_26;
    assign signal_mux_120 = stall ? signal_wire_26 : signal_mux_119;
    assign signal_mux_121 = wait_for_deadline ? signal_wire_26 : signal_mux_120;
    assign signal_eq_9 = signal_mux_176 == signal_const_13;
    assign signal_and_130 = signal_or_145 & signal_eq_9;
    assign signal_mux_122 = signal_and_130 ? signal_mux_171 : signal_wire_27;
    assign signal_mux_123 = stall ? signal_wire_27 : signal_mux_122;
    assign signal_mux_124 = wait_for_deadline ? signal_wire_27 : signal_mux_123;
    assign signal_eq_10 = signal_mux_176 == signal_const_17;
    assign signal_and_131 = signal_or_145 & signal_eq_10;
    assign signal_mux_125 = signal_and_131 ? signal_mux_171 : signal_wire_28;
    assign signal_mux_126 = stall ? signal_wire_28 : signal_mux_125;
    assign signal_mux_127 = wait_for_deadline ? signal_wire_28 : signal_mux_126;
    assign signal_select_243 = signal_wire_37[24:9];
    assign signal_select_244 = signal_mux_130[15:8];
    assign signal_cat_18 = { signal_const_4,
                             signal_select_244 };
    assign signal_select_245 = signal_mux_129[15:4];
    assign signal_cat_19 = { signal_const_21,
                             signal_select_245 };
    assign signal_select_246 = signal_mux_128[15:2];
    assign signal_cat_20 = { signal_const_22,
                             signal_select_246 };
    assign signal_select_247 = signal_mux_138[15:1];
    assign signal_cat_21 = { signal_const,
                             signal_select_247 };
    assign signal_select_248 = signal_select_259[0:0];
    assign signal_mux_128 = signal_select_248 ? signal_cat_21 : signal_mux_138;
    assign signal_select_249 = signal_select_259[1:1];
    assign signal_mux_129 = signal_select_249 ? signal_cat_20 : signal_mux_128;
    assign signal_select_250 = signal_select_259[2:2];
    assign signal_mux_130 = signal_select_250 ? signal_cat_19 : signal_mux_129;
    assign signal_select_251 = signal_select_259[3:3];
    assign signal_mux_131 = signal_select_251 ? signal_cat_18 : signal_mux_130;
    assign signal_select_252 = signal_mux_134[7:0];
    assign signal_cat_22 = { signal_select_252,
                             signal_const_4 };
    assign signal_select_253 = signal_mux_133[11:0];
    assign signal_cat_23 = { signal_select_253,
                             signal_const_21 };
    assign signal_select_254 = signal_mux_132[13:0];
    assign signal_cat_24 = { signal_select_254,
                             signal_const_22 };
    assign signal_select_255 = signal_mux_138[14:0];
    assign signal_cat_25 = { signal_select_255,
                             signal_const };
    assign signal_select_256 = signal_select_259[0:0];
    assign signal_mux_132 = signal_select_256 ? signal_cat_25 : signal_mux_138;
    assign signal_select_257 = signal_select_259[1:1];
    assign signal_mux_133 = signal_select_257 ? signal_cat_24 : signal_mux_132;
    assign signal_select_258 = signal_select_259[2:2];
    assign signal_mux_134 = signal_select_258 ? signal_cat_23 : signal_mux_133;
    assign signal_select_259 = signal_mux_137[3:0];
    assign signal_select_260 = signal_select_259[3:3];
    assign signal_mux_135 = signal_select_260 ? signal_cat_22 : signal_mux_134;
    assign signal_xor = signal_mux_138 ^ signal_mux_137;
    assign signal_or_125 = signal_mux_138 | signal_mux_137;
    assign signal_and_132 = signal_mux_138 & signal_mux_137;
    assign signal_sub = signal_mux_138 - signal_mux_137;
    assign signal_select_261 = signal_wire_37[17:8];
    assign signal_const_46 = 6'b000000;
    assign signal_cat_26 = { signal_const_46,
                             signal_select_261 };
    assign signal_select_262 = signal_wire_37[9:8];
    always @* begin
        case (signal_select_262)
        0:
            signal_mux_136 <= signal_wire_29;
        1:
            signal_mux_136 <= signal_wire_28;
        2:
            signal_mux_136 <= signal_wire_27;
        default:
            signal_mux_136 <= signal_wire_26;
        endcase
    end
    assign signal_select_263 = signal_wire_37[18:18];
    assign signal_mux_137 = signal_select_263 ? signal_cat_26 : signal_mux_136;
    assign signal_select_264 = signal_wire_37[20:19];
    always @* begin
        case (signal_select_264)
        0:
            signal_mux_138 <= signal_wire_29;
        1:
            signal_mux_138 <= signal_wire_28;
        2:
            signal_mux_138 <= signal_wire_27;
        default:
            signal_mux_138 <= signal_wire_26;
        endcase
    end
    assign signal_add = signal_mux_138 + signal_mux_137;
    always @* begin
        case (signal_select_348)
        0:
            alu_result <= signal_add;
        1:
            alu_result <= signal_sub;
        2:
            alu_result <= signal_and_132;
        3:
            alu_result <= signal_or_125;
        4:
            alu_result <= signal_xor;
        5:
            alu_result <= signal_mux_135;
        default:
            alu_result <= signal_mux_131;
        endcase
    end
    assign signal_mux_139 = signal_eq_29 ? signal_select_243 : alu_result;
    assign signal_select_265 = signal_mux_142[7:0];
    assign signal_cat_27 = { signal_select_265,
                             signal_const_4 };
    assign signal_select_266 = signal_mux_141[11:0];
    assign signal_cat_28 = { signal_select_266,
                             signal_const_21 };
    assign signal_select_267 = signal_mux_140[13:0];
    assign signal_cat_29 = { signal_select_267,
                             signal_const_22 };
    assign signal_select_268 = signal_wire_26[14:0];
    assign signal_cat_30 = { signal_select_268,
                             signal_const };
    assign signal_select_269 = signal_select_319[0:0];
    assign signal_mux_140 = signal_select_269 ? signal_cat_30 : signal_wire_26;
    assign signal_select_270 = signal_select_319[1:1];
    assign signal_mux_141 = signal_select_270 ? signal_cat_29 : signal_mux_140;
    assign signal_select_271 = signal_select_319[2:2];
    assign signal_mux_142 = signal_select_271 ? signal_cat_28 : signal_mux_141;
    assign signal_select_272 = signal_select_319[3:3];
    assign signal_mux_143 = signal_select_272 ? signal_cat_27 : signal_mux_142;
    assign signal_select_273 = signal_mux_143[14:0];
    assign signal_cat_31 = { signal_select_273,
                             signal_const };
    assign signal_select_274 = signal_mux_146[15:8];
    assign signal_cat_32 = { signal_const_4,
                             signal_select_274 };
    assign signal_select_275 = signal_mux_145[15:4];
    assign signal_cat_33 = { signal_const_21,
                             signal_select_275 };
    assign signal_select_276 = signal_mux_144[15:2];
    assign signal_cat_34 = { signal_const_22,
                             signal_select_276 };
    assign signal_select_277 = signal_wire_26[15:1];
    assign signal_cat_35 = { signal_const,
                             signal_select_277 };
    assign signal_select_278 = signal_select_319[0:0];
    assign signal_mux_144 = signal_select_278 ? signal_cat_35 : signal_wire_26;
    assign signal_select_279 = signal_select_319[1:1];
    assign signal_mux_145 = signal_select_279 ? signal_cat_34 : signal_mux_144;
    assign signal_select_280 = signal_select_319[2:2];
    assign signal_mux_146 = signal_select_280 ? signal_cat_33 : signal_mux_145;
    assign signal_select_281 = signal_select_319[3:3];
    assign signal_mux_147 = signal_select_281 ? signal_cat_32 : signal_mux_146;
    assign signal_select_282 = signal_mux_147[15:1];
    assign signal_cat_36 = { signal_const,
                             signal_select_282 };
    assign signal_mux_148 = signal_select_322 ? signal_cat_31 : signal_cat_36;
    assign signal_select_283 = signal_mux_151[7:0];
    assign signal_cat_37 = { signal_select_283,
                             signal_const_4 };
    assign signal_select_284 = signal_mux_150[11:0];
    assign signal_cat_38 = { signal_select_284,
                             signal_const_21 };
    assign signal_select_285 = signal_mux_149[13:0];
    assign signal_cat_39 = { signal_select_285,
                             signal_const_22 };
    assign signal_select_286 = signal_wire_27[14:0];
    assign signal_cat_40 = { signal_select_286,
                             signal_const };
    assign signal_select_287 = signal_select_319[0:0];
    assign signal_mux_149 = signal_select_287 ? signal_cat_40 : signal_wire_27;
    assign signal_select_288 = signal_select_319[1:1];
    assign signal_mux_150 = signal_select_288 ? signal_cat_39 : signal_mux_149;
    assign signal_select_289 = signal_select_319[2:2];
    assign signal_mux_151 = signal_select_289 ? signal_cat_38 : signal_mux_150;
    assign signal_select_290 = signal_select_319[3:3];
    assign signal_mux_152 = signal_select_290 ? signal_cat_37 : signal_mux_151;
    assign signal_select_291 = signal_mux_152[14:0];
    assign signal_cat_41 = { signal_select_291,
                             signal_const };
    assign signal_or_126 = signal_cat_41 | in_bits;
    assign signal_select_292 = signal_mux_159[7:0];
    assign signal_cat_42 = { signal_select_292,
                             signal_const_4 };
    assign signal_select_293 = signal_mux_158[11:0];
    assign signal_cat_43 = { signal_select_293,
                             signal_const_21 };
    assign signal_select_294 = signal_mux_157[13:0];
    assign signal_cat_44 = { signal_select_294,
                             signal_const_22 };
    assign signal_select_295 = in_bits[14:0];
    assign signal_cat_45 = { signal_select_295,
                             signal_const };
    assign signal_lt_2 = signal_select_319 < signal_const_21;
    assign signal_not_78 = ~ signal_lt_2;
    assign signal_const_67 = 4'b0001;
    assign signal_lt_3 = signal_select_319 < signal_const_67;
    assign signal_not_79 = ~ signal_lt_3;
    assign signal_const_68 = 4'b0010;
    assign signal_lt_4 = signal_select_319 < signal_const_68;
    assign signal_not_80 = ~ signal_lt_4;
    assign signal_const_69 = 4'b0011;
    assign signal_lt_5 = signal_select_319 < signal_const_69;
    assign signal_not_81 = ~ signal_lt_5;
    assign signal_const_70 = 4'b0100;
    assign signal_lt_6 = signal_select_319 < signal_const_70;
    assign signal_not_82 = ~ signal_lt_6;
    assign signal_const_71 = 4'b0101;
    assign signal_lt_7 = signal_select_319 < signal_const_71;
    assign signal_not_83 = ~ signal_lt_7;
    assign signal_const_72 = 4'b0110;
    assign signal_lt_8 = signal_select_319 < signal_const_72;
    assign signal_not_84 = ~ signal_lt_8;
    assign signal_const_73 = 4'b0111;
    assign signal_lt_9 = signal_select_319 < signal_const_73;
    assign signal_not_85 = ~ signal_lt_9;
    assign signal_const_74 = 4'b1000;
    assign signal_lt_10 = signal_select_319 < signal_const_74;
    assign signal_not_86 = ~ signal_lt_10;
    assign signal_const_75 = 4'b1001;
    assign signal_lt_11 = signal_select_319 < signal_const_75;
    assign signal_not_87 = ~ signal_lt_11;
    assign signal_const_76 = 4'b1010;
    assign signal_lt_12 = signal_select_319 < signal_const_76;
    assign signal_not_88 = ~ signal_lt_12;
    assign signal_const_77 = 4'b1011;
    assign signal_lt_13 = signal_select_319 < signal_const_77;
    assign signal_not_89 = ~ signal_lt_13;
    assign signal_const_78 = 4'b1100;
    assign signal_lt_14 = signal_select_319 < signal_const_78;
    assign signal_not_90 = ~ signal_lt_14;
    assign signal_const_79 = 4'b1101;
    assign signal_lt_15 = signal_select_319 < signal_const_79;
    assign signal_not_91 = ~ signal_lt_15;
    assign signal_const_80 = 4'b1110;
    assign signal_lt_16 = signal_select_319 < signal_const_80;
    assign signal_not_92 = ~ signal_lt_16;
    assign signal_const_81 = 4'b1111;
    assign signal_lt_17 = signal_select_319 < signal_const_81;
    assign signal_not_93 = ~ signal_lt_17;
    assign signal_cat_46 = { signal_not_93,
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
    assign signal_select_296 = signal_mux_155[15:8];
    assign signal_select_297 = signal_mux_155[7:0];
    assign signal_cat_47 = { signal_select_297,
                             signal_select_296 };
    assign signal_select_298 = signal_mux_154[15:4];
    assign signal_select_299 = signal_mux_154[3:0];
    assign signal_cat_48 = { signal_select_299,
                             signal_select_298 };
    assign signal_select_300 = signal_mux_153[15:2];
    assign signal_select_301 = signal_mux_153[1:0];
    assign signal_cat_49 = { signal_select_301,
                             signal_select_300 };
    assign signal_select_302 = signal_mux_181[15:1];
    assign signal_select_303 = signal_mux_181[0:0];
    assign signal_cat_50 = { signal_select_303,
                             signal_select_302 };
    assign signal_select_304 = signal_select_344[0:0];
    assign signal_mux_153 = signal_select_304 ? signal_cat_50 : signal_mux_181;
    assign signal_select_305 = signal_select_344[1:1];
    assign signal_mux_154 = signal_select_305 ? signal_cat_49 : signal_mux_153;
    assign signal_select_306 = signal_select_344[2:2];
    assign signal_mux_155 = signal_select_306 ? signal_cat_48 : signal_mux_154;
    assign signal_select_307 = signal_select_344[3:3];
    assign signal_mux_156 = signal_select_307 ? signal_cat_47 : signal_mux_155;
    assign in_bits = signal_mux_156 & signal_cat_46;
    assign signal_select_308 = signal_not_94[0:0];
    assign signal_mux_157 = signal_select_308 ? signal_cat_45 : in_bits;
    assign signal_select_309 = signal_not_94[1:1];
    assign signal_mux_158 = signal_select_309 ? signal_cat_44 : signal_mux_157;
    assign signal_select_310 = signal_not_94[2:2];
    assign signal_mux_159 = signal_select_310 ? signal_cat_43 : signal_mux_158;
    assign signal_not_94 = ~ signal_select_319;
    assign signal_select_311 = signal_not_94[3:3];
    assign signal_mux_160 = signal_select_311 ? signal_cat_42 : signal_mux_159;
    assign signal_select_312 = signal_mux_163[15:8];
    assign signal_cat_51 = { signal_const_4,
                             signal_select_312 };
    assign signal_select_313 = signal_mux_162[15:4];
    assign signal_cat_52 = { signal_const_21,
                             signal_select_313 };
    assign signal_select_314 = signal_mux_161[15:2];
    assign signal_cat_53 = { signal_const_22,
                             signal_select_314 };
    assign signal_select_315 = signal_wire_27[15:1];
    assign signal_cat_54 = { signal_const,
                             signal_select_315 };
    assign signal_select_316 = signal_select_319[0:0];
    assign signal_mux_161 = signal_select_316 ? signal_cat_54 : signal_wire_27;
    assign signal_select_317 = signal_select_319[1:1];
    assign signal_mux_162 = signal_select_317 ? signal_cat_53 : signal_mux_161;
    assign signal_select_318 = signal_select_319[2:2];
    assign signal_mux_163 = signal_select_318 ? signal_cat_52 : signal_mux_162;
    assign signal_select_319 = signal_wire_37[22:19];
    assign signal_select_320 = signal_select_319[3:3];
    assign signal_mux_164 = signal_select_320 ? signal_cat_51 : signal_mux_163;
    assign signal_select_321 = signal_mux_164[15:1];
    assign signal_cat_55 = { signal_const,
                             signal_select_321 };
    assign signal_or_127 = signal_cat_55 | signal_mux_160;
    assign signal_select_322 = signal_wire_37[18:18];
    assign signal_mux_165 = signal_select_322 ? signal_or_126 : signal_or_127;
    assign signal_mux_166 = signal_eq_26 ? signal_mux_148 : signal_mux_165;
    assign signal_mux_167 = signal_or_131 ? signal_mux_139 : signal_mux_166;
    assign signal_wire_19 = cfg_rdata;
    assign signal_mux_168 = signal_eq_23 ? signal_sub_1 : signal_wire_19;
    assign signal_wire_20 = pull_data;
    assign signal_mux_169 = signal_or_128 ? signal_mux_168 : signal_wire_20;
    assign signal_mux_170 = signal_or_132 ? signal_mux_167 : signal_mux_169;
    assign signal_or_128 = signal_eq_23 | signal_eq_35;
    assign signal_or_129 = signal_or_128 | signal_eq_33;
    assign signal_or_130 = signal_eq_26 | signal_eq_39;
    assign signal_or_131 = signal_eq_29 | signal_and_142;
    assign signal_or_132 = signal_or_131 | signal_or_130;
    assign signal_or_133 = signal_or_132 | signal_or_129;
    assign signal_mux_171 = signal_or_133 ? signal_mux_170 : signal_const_7;
    assign signal_select_323 = signal_wire_37[26:25];
    assign signal_select_324 = signal_wire_37[22:21];
    assign signal_mux_172 = signal_eq_29 ? signal_select_323 : signal_select_324;
    assign signal_mux_173 = signal_eq_26 ? signal_const_19 : signal_const_13;
    assign signal_mux_174 = signal_or_137 ? signal_mux_172 : signal_mux_173;
    assign signal_mux_175 = signal_or_138 ? signal_mux_174 : signal_select_346;
    assign signal_or_134 = signal_eq_23 | signal_eq_35;
    assign signal_or_135 = signal_or_134 | signal_eq_33;
    assign signal_or_136 = signal_eq_26 | signal_eq_39;
    assign signal_or_137 = signal_eq_29 | signal_and_142;
    assign signal_or_138 = signal_or_137 | signal_or_136;
    assign signal_or_139 = signal_or_138 | signal_or_135;
    assign signal_mux_176 = signal_or_139 ? signal_mux_175 : signal_const_22;
    assign signal_eq_11 = signal_mux_176 == signal_const_22;
    assign signal_or_140 = signal_eq_29 | signal_and_142;
    assign signal_or_141 = signal_or_140 | signal_eq_26;
    assign signal_or_142 = signal_or_141 | signal_eq_39;
    assign signal_or_143 = signal_or_142 | signal_eq_23;
    assign signal_or_144 = signal_or_143 | signal_eq_35;
    assign signal_or_145 = signal_or_144 | signal_eq_33;
    assign signal_and_133 = signal_or_145 & signal_eq_11;
    assign signal_mux_177 = signal_and_133 ? signal_mux_171 : signal_wire_29;
    assign signal_mux_178 = stall ? signal_wire_29 : signal_mux_177;
    assign signal_mux_179 = wait_for_deadline ? signal_wire_29 : signal_mux_178;
    assign signal_select_325 = signal_wire_37[17:8];
    assign signal_const_92 = 10'b0000000001;
    assign signal_wire_21 = th$pc;
    assign signal_add_1 = signal_wire_21 + signal_const_92;
    assign signal_not_95 = ~ signal_wire_34;
    assign signal_not_96 = ~ signal_wire_33;
    assign signal_select_326 = signal_wire_37[23:23];
    assign signal_mux_180 = signal_select_326 ? signal_not_95 : signal_not_96;
    assign signal_eq_12 = signal_mux_180 == signal_select_327;
    assign signal_and_134 = signal_eq_22 & signal_eq_12;
    assign signal_not_97 = ~ fresh_snapshot;
    assign signal_wire_22 = th$ev;
    assign signal_and_135 = signal_wire_22 & signal_not_97;
    assign signal_eq_13 = signal_and_135 == signal_select_327;
    assign signal_and_136 = signal_eq_37 & signal_eq_13;
    assign signal_select_327 = signal_wire_37[22:22];
    assign signal_select_328 = signal_mux_181[15:15];
    assign signal_select_329 = signal_mux_181[14:14];
    assign signal_select_330 = signal_mux_181[13:13];
    assign signal_select_331 = signal_mux_181[12:12];
    assign signal_select_332 = signal_mux_181[11:11];
    assign signal_select_333 = signal_mux_181[10:10];
    assign signal_select_334 = signal_mux_181[9:9];
    assign signal_select_335 = signal_mux_181[8:8];
    assign signal_select_336 = signal_mux_181[7:7];
    assign signal_select_337 = signal_mux_181[6:6];
    assign signal_select_338 = signal_mux_181[5:5];
    assign signal_select_339 = signal_mux_181[4:4];
    assign signal_select_340 = signal_mux_181[3:3];
    assign signal_select_341 = signal_mux_181[2:2];
    assign signal_select_342 = signal_mux_181[1:1];
    assign signal_wire_23 = pin_in;
    assign signal_wire_24 = th$snapshot;
    assign signal_wire_25 = th$fresh;
    assign signal_not_98 = ~ signal_wire_36;
    assign signal_and_137 = signal_or_174 & signal_not_98;
    assign fresh_snapshot = signal_and_137 & signal_wire_25;
    assign signal_mux_181 = fresh_snapshot ? signal_wire_23 : signal_wire_24;
    assign signal_select_343 = signal_mux_181[0:0];
    assign signal_select_344 = signal_wire_37[26:23];
    always @* begin
        case (signal_select_344)
        0:
            signal_mux_182 <= signal_select_343;
        1:
            signal_mux_182 <= signal_select_342;
        2:
            signal_mux_182 <= signal_select_341;
        3:
            signal_mux_182 <= signal_select_340;
        4:
            signal_mux_182 <= signal_select_339;
        5:
            signal_mux_182 <= signal_select_338;
        6:
            signal_mux_182 <= signal_select_337;
        7:
            signal_mux_182 <= signal_select_336;
        8:
            signal_mux_182 <= signal_select_335;
        9:
            signal_mux_182 <= signal_select_334;
        10:
            signal_mux_182 <= signal_select_333;
        11:
            signal_mux_182 <= signal_select_332;
        12:
            signal_mux_182 <= signal_select_331;
        13:
            signal_mux_182 <= signal_select_330;
        14:
            signal_mux_182 <= signal_select_329;
        default:
            signal_mux_182 <= signal_select_328;
        endcase
    end
    assign signal_eq_14 = signal_mux_182 == signal_select_327;
    assign signal_and_138 = signal_eq_38 & signal_eq_14;
    assign signal_const_94 = 16'b0000000000000001;
    assign signal_sub_1 = signal_mux_184 - signal_const_94;
    assign signal_eq_15 = signal_sub_1 == signal_const_7;
    assign signal_not_99 = ~ signal_eq_15;
    assign signal_and_139 = signal_eq_23 & signal_not_99;
    assign signal_eq_16 = signal_mux_184 == signal_const_7;
    assign signal_not_100 = ~ signal_eq_16;
    assign signal_eq_17 = signal_mux_184 == signal_const_7;
    assign signal_lt_18 = signal_mux_184 < signal_mux_183;
    assign signal_not_101 = ~ signal_lt_18;
    assign signal_lt_19 = signal_mux_184 < signal_mux_183;
    assign signal_eq_18 = signal_mux_184 == signal_mux_183;
    assign signal_not_102 = ~ signal_eq_18;
    assign signal_select_345 = signal_wire_37[21:20];
    always @* begin
        case (signal_select_345)
        0:
            signal_mux_183 <= signal_wire_29;
        1:
            signal_mux_183 <= signal_wire_28;
        2:
            signal_mux_183 <= signal_wire_27;
        default:
            signal_mux_183 <= signal_wire_26;
        endcase
    end
    assign signal_wire_26 = th$regs_3;
    assign signal_wire_27 = th$regs_2;
    assign signal_wire_28 = th$regs_1;
    assign signal_wire_29 = th$regs_0;
    assign signal_select_346 = signal_wire_37[23:22];
    always @* begin
        case (signal_select_346)
        0:
            signal_mux_184 <= signal_wire_29;
        1:
            signal_mux_184 <= signal_wire_28;
        2:
            signal_mux_184 <= signal_wire_27;
        default:
            signal_mux_184 <= signal_wire_26;
        endcase
    end
    assign signal_eq_19 = signal_mux_184 == signal_mux_183;
    always @* begin
        case (signal_select_347)
        0:
            signal_mux_185 <= signal_eq_19;
        1:
            signal_mux_185 <= signal_not_102;
        2:
            signal_mux_185 <= signal_lt_19;
        3:
            signal_mux_185 <= signal_not_101;
        4:
            signal_mux_185 <= signal_eq_17;
        default:
            signal_mux_185 <= signal_not_100;
        endcase
    end
    assign signal_and_140 = signal_and_141 & signal_mux_185;
    assign signal_or_146 = signal_eq_25 | signal_and_140;
    assign signal_or_147 = signal_or_146 | signal_and_139;
    assign signal_or_148 = signal_or_147 | signal_and_138;
    assign signal_or_149 = signal_or_148 | signal_and_136;
    assign taken = signal_or_149 | signal_and_134;
    assign signal_mux_186 = taken ? signal_select_325 : signal_add_1;
    assign signal_mux_187 = signal_or_170 ? signal_wire_21 : signal_mux_186;
    assign signal_mux_188 = stall ? signal_wire_21 : signal_mux_187;
    assign signal_mux_189 = wait_for_deadline ? signal_wire_21 : signal_mux_188;
    assign signal_wire_30 = th$fault;
    assign signal_or_150 = signal_wire_30 | op_illegal;
    assign signal_mux_190 = stall ? signal_wire_30 : signal_or_150;
    assign signal_mux_191 = wait_for_deadline ? signal_wire_30 : signal_mux_190;
    assign signal_wire_31 = th$halted;
    assign signal_const_97 = 5'b10001;
    assign signal_eq_20 = opcode == signal_const_97;
    assign signal_const_98 = 5'b01100;
    assign signal_eq_21 = opcode == signal_const_98;
    assign signal_const_99 = 5'b10011;
    assign signal_eq_22 = opcode == signal_const_99;
    assign signal_const_100 = 5'b01001;
    assign signal_eq_23 = opcode == signal_const_100;
    assign signal_const_101 = 3'b110;
    assign signal_select_347 = signal_wire_37[26:24];
    assign signal_lt_20 = signal_select_347 < signal_const_101;
    assign signal_const_102 = 5'b01000;
    assign signal_eq_24 = opcode == signal_const_102;
    assign signal_and_141 = signal_eq_24 & signal_lt_20;
    assign signal_const_103 = 5'b00111;
    assign signal_eq_25 = opcode == signal_const_103;
    assign signal_const_104 = 5'b00101;
    assign signal_eq_26 = opcode == signal_const_104;
    assign signal_const_105 = 5'b00100;
    assign signal_eq_27 = opcode == signal_const_105;
    assign signal_select_348 = signal_wire_37[26:23];
    assign signal_lt_21 = signal_select_348 < signal_const_73;
    assign signal_const_107 = 5'b00011;
    assign signal_eq_28 = opcode == signal_const_107;
    assign signal_and_142 = signal_eq_28 & signal_lt_21;
    assign signal_const_108 = 5'b00010;
    assign signal_eq_29 = opcode == signal_const_108;
    assign signal_const_109 = 5'b00001;
    assign signal_eq_30 = opcode == signal_const_109;
    assign signal_const_110 = 5'b00000;
    assign signal_eq_31 = opcode == signal_const_110;
    assign signal_or_151 = signal_eq_31 | signal_eq_30;
    assign signal_or_152 = signal_or_151 | signal_eq_29;
    assign signal_or_153 = signal_or_152 | signal_and_142;
    assign signal_or_154 = signal_or_153 | signal_eq_27;
    assign signal_or_155 = signal_or_154 | signal_eq_26;
    assign signal_or_156 = signal_or_155 | signal_eq_39;
    assign signal_or_157 = signal_or_156 | signal_eq_25;
    assign signal_or_158 = signal_or_157 | signal_and_141;
    assign signal_or_159 = signal_or_158 | signal_eq_23;
    assign signal_or_160 = signal_or_159 | signal_eq_38;
    assign signal_or_161 = signal_or_160 | signal_eq_37;
    assign signal_or_162 = signal_or_161 | signal_eq_22;
    assign signal_or_163 = signal_or_162 | signal_eq_21;
    assign signal_or_164 = signal_or_163 | signal_eq_36;
    assign signal_or_165 = signal_or_164 | signal_eq_35;
    assign signal_or_166 = signal_or_165 | signal_eq_34;
    assign signal_or_167 = signal_or_166 | signal_eq_33;
    assign signal_or_168 = signal_or_167 | signal_eq_20;
    assign signal_or_169 = signal_or_168 | signal_eq_32;
    assign op_illegal = ~ signal_or_169;
    assign signal_const_111 = 5'b10010;
    assign signal_eq_32 = opcode == signal_const_111;
    assign signal_or_170 = signal_eq_32 | op_illegal;
    assign signal_mux_192 = stall ? signal_wire_31 : signal_or_170;
    assign signal_mux_193 = wait_for_deadline ? signal_wire_31 : signal_mux_192;
    assign signal_wire_32 = th$enabled;
    assign signal_wire_33 = pull_empty;
    assign signal_const_112 = 5'b10000;
    assign signal_eq_33 = opcode == signal_const_112;
    assign signal_and_143 = signal_eq_33 & signal_wire_33;
    assign signal_wire_34 = push_full;
    assign signal_const_113 = 5'b01111;
    assign signal_eq_34 = opcode == signal_const_113;
    assign signal_and_144 = signal_eq_34 & signal_wire_34;
    assign signal_wire_35 = cfg_busy;
    assign signal_const_114 = 5'b01110;
    assign signal_eq_35 = opcode == signal_const_114;
    assign signal_const_115 = 5'b01101;
    assign signal_eq_36 = opcode == signal_const_115;
    assign signal_or_171 = signal_eq_36 | signal_eq_35;
    assign signal_and_145 = signal_or_171 & signal_wire_35;
    assign signal_or_172 = signal_and_145 | signal_and_144;
    assign stall = signal_or_172 | signal_and_143;
    assign signal_mux_194 = stall ? signal_wire_32 : signal_wire_32;
    assign signal_wire_36 = th$armed;
    assign signal_const_116 = 5'b01011;
    assign signal_eq_37 = opcode == signal_const_116;
    assign signal_const_117 = 5'b01010;
    assign signal_eq_38 = opcode == signal_const_117;
    assign signal_const_118 = 5'b00110;
    assign signal_wire_37 = instr;
    assign opcode = signal_wire_37[31:27];
    assign signal_eq_39 = opcode == signal_const_118;
    assign signal_or_173 = signal_eq_39 | signal_eq_38;
    assign signal_or_174 = signal_or_173 | signal_eq_37;
    assign wait_for_deadline = signal_or_174 & signal_wire_36;
    assign signal_mux_195 = wait_for_deadline ? signal_wire_32 : signal_mux_194;
    assign next$enabled = signal_mux_195;
    assign next$halted = signal_mux_193;
    assign next$fault = signal_mux_191;
    assign next$pc = signal_mux_189;
    assign next$regs_0 = signal_mux_179;
    assign next$regs_1 = signal_mux_127;
    assign next$regs_2 = signal_mux_124;
    assign next$regs_3 = signal_mux_121;
    assign next$clock = signal_mux_118;
    assign next$elapsed = signal_mux_111;
    assign next$target = signal_mux_105;
    assign next$armed = signal_mux_102;
    assign next$sealed = signal_mux_100;
    assign next$next_valid = signal_mux_98;
    assign next$next_dur = signal_mux_96;
    assign next$fresh = signal_mux_93;
    assign next$relaxed = signal_mux_91;
    assign next$overrun = signal_mux_89;
    assign next$ev = signal_mux_36;
    assign next$snapshot = signal_mux_34;
    assign next$staged$value = signal_mux_31;
    assign next$staged$mask = signal_mux_27;
    assign next$staged$oe = signal_mux_24;
    assign next$staged$oe_mask = signal_mux_20;
    assign next$staged$clock_valid = signal_mux_17;
    assign next$staged$clock = signal_mux_14;
    assign next$staged$restart = signal_mux_11;
    assign commit = signal_and_4;
    assign committed$value = signal_mux_6;
    assign committed$mask = signal_mux_5;
    assign committed$oe = signal_mux_4;
    assign committed$oe_mask = signal_mux_3;
    assign committed$clock_valid = signal_mux_2;
    assign committed$clock = signal_mux_1;
    assign committed$restart = signal_mux;
    assign cfg_addr = signal_select;
    assign cfg_write = signal_and_2;
    assign cfg_wdata = signal_mux_184;
    assign push = signal_and_1;
    assign push_data = signal_mux_184;
    assign pull = signal_and;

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
    state$clocks$limit_1,
    state$clocks$ctrl_1,
    state$clocks$phase_1,
    state$clocks$count_1,
    state$clocks$capture_1,
    state$clocks$limit_2,
    state$clocks$ctrl_2,
    state$clocks$phase_2,
    state$clocks$count_2,
    state$clocks$capture_2,
    state$clocks$limit_3,
    state$clocks$ctrl_3,
    state$clocks$phase_3,
    state$clocks$count_3,
    state$clocks$capture_3,
    state$clocks$limit_4,
    state$clocks$ctrl_4,
    state$clocks$phase_4,
    state$clocks$count_4,
    state$clocks$capture_4,
    state$clocks$limit_5,
    state$clocks$ctrl_5,
    state$clocks$phase_5,
    state$clocks$count_5,
    state$clocks$capture_5,
    state$clocks$limit_6,
    state$clocks$ctrl_6,
    state$clocks$phase_6,
    state$clocks$count_6,
    state$clocks$capture_6,
    state$clocks$limit_7,
    state$clocks$ctrl_7,
    state$clocks$phase_7,
    state$clocks$count_7,
    state$clocks$capture_7,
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
    state$lost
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
    output program$write;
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
    output [15:0] state$clocks$limit_1;
    output [15:0] state$clocks$ctrl_1;
    output [15:0] state$clocks$phase_1;
    output [15:0] state$clocks$count_1;
    output [15:0] state$clocks$capture_1;
    output [15:0] state$clocks$limit_2;
    output [15:0] state$clocks$ctrl_2;
    output [15:0] state$clocks$phase_2;
    output [15:0] state$clocks$count_2;
    output [15:0] state$clocks$capture_2;
    output [15:0] state$clocks$limit_3;
    output [15:0] state$clocks$ctrl_3;
    output [15:0] state$clocks$phase_3;
    output [15:0] state$clocks$count_3;
    output [15:0] state$clocks$capture_3;
    output [15:0] state$clocks$limit_4;
    output [15:0] state$clocks$ctrl_4;
    output [15:0] state$clocks$phase_4;
    output [15:0] state$clocks$count_4;
    output [15:0] state$clocks$capture_4;
    output [15:0] state$clocks$limit_5;
    output [15:0] state$clocks$ctrl_5;
    output [15:0] state$clocks$phase_5;
    output [15:0] state$clocks$count_5;
    output [15:0] state$clocks$capture_5;
    output [15:0] state$clocks$limit_6;
    output [15:0] state$clocks$ctrl_6;
    output [15:0] state$clocks$phase_6;
    output [15:0] state$clocks$count_6;
    output [15:0] state$clocks$capture_6;
    output [15:0] state$clocks$limit_7;
    output [15:0] state$clocks$ctrl_7;
    output [15:0] state$clocks$phase_7;
    output [15:0] state$clocks$count_7;
    output [15:0] state$clocks$capture_7;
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
    wire [31:0] signal_const;
    wire [31:0] signal_mux;
    wire signal_and;
    wire [9:0] signal_select_48;
    reg [9:0] signal_mux_1;
    wire [9:0] signal_mux_2;
    wire [3:0] signal_select_49;
    reg [2:0] signal_mux_3;
    wire [28:0] signal_const_2;
    wire [31:0] signal_cat;
    wire [2:0] signal_cat_1;
    wire [6:0] signal_cat_2;
    wire [14:0] signal_cat_3;
    wire [1:0] signal_cat_4;
    wire [3:0] signal_cat_5;
    wire [7:0] signal_cat_6;
    wire [15:0] signal_cat_7;
    wire [30:0] signal_cat_8;
    wire [31:0] signal_cat_9;
    wire [31:0] signal_and_1;
    wire [2:0] signal_select_50;
    wire [3:0] signal_cat_10;
    wire [2:0] signal_select_51;
    wire [3:0] signal_cat_11;
    wire [2:0] signal_select_52;
    wire [3:0] signal_cat_12;
    wire [2:0] signal_select_53;
    wire [3:0] signal_cat_13;
    wire [2:0] signal_select_54;
    wire [3:0] signal_cat_14;
    wire [2:0] signal_select_55;
    wire [3:0] signal_cat_15;
    wire [2:0] signal_select_56;
    wire [3:0] signal_cat_16;
    wire [2:0] signal_select_57;
    wire [3:0] signal_cat_17;
    wire [31:0] signal_cat_18;
    wire [2:0] signal_cat_19;
    wire [6:0] signal_cat_20;
    wire [14:0] signal_cat_21;
    wire [11:0] signal_const_3;
    wire signal_eq;
    wire signal_and_2;
    wire [1:0] signal_cat_22;
    wire [3:0] signal_cat_23;
    wire [7:0] signal_cat_24;
    wire [15:0] signal_cat_25;
    wire [30:0] signal_cat_26;
    wire [31:0] signal_cat_27;
    wire [31:0] signal_and_3;
    wire [31:0] signal_or;
    wire [2:0] signal_select_58;
    wire [3:0] signal_cat_28;
    wire [2:0] signal_select_59;
    wire [3:0] signal_cat_29;
    wire [2:0] signal_select_60;
    wire [3:0] signal_cat_30;
    wire [2:0] signal_select_61;
    wire [3:0] signal_cat_31;
    wire [2:0] signal_select_62;
    wire [3:0] signal_cat_32;
    wire [2:0] signal_select_63;
    wire [3:0] signal_cat_33;
    wire [2:0] signal_select_64;
    wire [3:0] signal_cat_34;
    wire [2:0] signal_select_65;
    wire gnd;
    wire [3:0] signal_cat_35;
    wire [31:0] signal_cat_36;
    wire [2:0] signal_cat_37;
    wire [6:0] signal_cat_38;
    wire [14:0] signal_cat_39;
    wire [11:0] signal_const_4;
    wire signal_eq_1;
    wire signal_and_4;
    wire [1:0] signal_cat_40;
    wire [3:0] signal_cat_41;
    wire [7:0] signal_cat_42;
    wire [15:0] signal_cat_43;
    wire [30:0] signal_cat_44;
    wire [31:0] signal_cat_45;
    wire [31:0] signal_and_5;
    wire [7:0] signal_const_5;
    wire [2:0] signal_const_6;
    wire signal_eq_2;
    wire signal_and_6;
    wire signal_and_7;
    wire signal_and_8;
    wire [2:0] signal_const_7;
    wire signal_eq_3;
    wire signal_and_9;
    wire signal_and_10;
    wire signal_and_11;
    wire [2:0] signal_const_8;
    wire signal_eq_4;
    wire signal_and_12;
    wire signal_and_13;
    wire signal_and_14;
    wire [2:0] signal_const_9;
    wire signal_eq_5;
    wire signal_and_15;
    wire signal_and_16;
    wire signal_and_17;
    wire [2:0] signal_const_10;
    wire signal_eq_6;
    wire signal_and_18;
    wire signal_and_19;
    wire signal_and_20;
    wire [2:0] signal_const_11;
    wire signal_eq_7;
    wire signal_and_21;
    wire signal_and_22;
    wire signal_and_23;
    wire [2:0] signal_const_12;
    wire signal_eq_8;
    wire signal_and_24;
    wire signal_and_25;
    wire signal_and_26;
    wire [2:0] signal_const_13;
    wire signal_eq_9;
    wire signal_and_27;
    wire signal_and_28;
    wire signal_and_29;
    wire [7:0] signal_cat_46;
    wire signal_not;
    wire signal_and_30;
    wire [7:0] signal_mux_4;
    wire [7:0] signal_or_1;
    wire [7:0] signal_wire;
    reg [7:0] lost;
    wire [23:0] signal_const_15;
    wire [31:0] signal_cat_47;
    wire [2:0] signal_cat_48;
    wire [6:0] signal_cat_49;
    wire [14:0] signal_cat_50;
    wire [11:0] signal_const_16;
    wire signal_eq_10;
    wire host_fifo_lost;
    wire [1:0] signal_cat_51;
    wire [3:0] signal_cat_52;
    wire [7:0] signal_cat_53;
    wire [15:0] signal_cat_54;
    wire [30:0] signal_cat_55;
    wire [31:0] signal_cat_56;
    wire [31:0] signal_and_31;
    wire [31:0] signal_or_2;
    wire [31:0] signal_or_3;
    wire signal_not_1;
    wire signal_not_2;
    wire signal_not_3;
    wire signal_not_4;
    wire signal_not_5;
    wire signal_not_6;
    wire signal_not_7;
    wire signal_not_8;
    wire signal_select_66;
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
    wire [15:0] signal_cat_57;
    wire [15:0] signal_const_17;
    wire [31:0] signal_cat_58;
    wire [2:0] signal_cat_59;
    wire [6:0] signal_cat_60;
    wire [14:0] signal_cat_61;
    wire [11:0] signal_const_18;
    wire signal_eq_11;
    wire host_fifo_status;
    wire [1:0] signal_cat_62;
    wire [3:0] signal_cat_63;
    wire [7:0] signal_cat_64;
    wire [15:0] signal_cat_65;
    wire [30:0] signal_cat_66;
    wire [31:0] signal_cat_67;
    wire [31:0] signal_and_32;
    wire [15:0] signal_select_74;
    wire [15:0] signal_select_75;
    wire [15:0] signal_select_76;
    wire [15:0] signal_select_77;
    wire [15:0] signal_select_78;
    wire [15:0] signal_select_79;
    wire [15:0] signal_select_80;
    wire [15:0] signal_select_81;
    reg [15:0] signal_mux_5;
    wire vdd;
    wire [16:0] signal_cat_68;
    wire [14:0] signal_const_19;
    wire [31:0] signal_cat_69;
    wire [2:0] signal_cat_70;
    wire [6:0] signal_cat_71;
    wire [14:0] signal_cat_72;
    wire signal_select_82;
    wire signal_select_83;
    wire signal_select_84;
    wire signal_select_85;
    wire signal_select_86;
    wire signal_select_87;
    wire signal_select_88;
    wire signal_select_89;
    reg signal_mux_6;
    wire signal_not_17;
    wire signal_and_33;
    wire [1:0] signal_cat_73;
    wire [3:0] signal_cat_74;
    wire [7:0] signal_cat_75;
    wire [15:0] signal_cat_76;
    wire [30:0] signal_cat_77;
    wire [31:0] signal_cat_78;
    wire [31:0] signal_and_34;
    wire [31:0] signal_or_4;
    wire signal_select_90;
    wire [15:0] signal_cat_79;
    wire signal_select_91;
    wire [15:0] signal_cat_80;
    wire signal_select_92;
    wire [15:0] signal_cat_81;
    wire signal_select_93;
    wire [15:0] signal_cat_82;
    wire signal_select_94;
    wire [15:0] signal_cat_83;
    wire signal_select_95;
    wire [15:0] signal_cat_84;
    wire signal_select_96;
    wire [15:0] signal_cat_85;
    wire signal_select_97;
    wire [15:0] signal_cat_86;
    reg [15:0] signal_mux_7;
    wire [31:0] signal_cat_87;
    wire [2:0] signal_cat_88;
    wire [6:0] signal_cat_89;
    wire [14:0] signal_cat_90;
    wire [1:0] signal_cat_91;
    wire [3:0] signal_cat_92;
    wire [7:0] signal_cat_93;
    wire [15:0] signal_cat_94;
    wire [30:0] signal_cat_95;
    wire [31:0] signal_cat_96;
    wire [31:0] signal_and_35;
    wire [31:0] signal_cat_97;
    wire [2:0] signal_cat_98;
    wire [6:0] signal_cat_99;
    wire [14:0] signal_cat_100;
    wire [1:0] signal_cat_101;
    wire [3:0] signal_cat_102;
    wire [7:0] signal_cat_103;
    wire [15:0] signal_cat_104;
    wire [30:0] signal_cat_105;
    wire [31:0] signal_cat_106;
    wire [31:0] signal_and_36;
    wire [31:0] signal_or_5;
    wire [31:0] signal_or_6;
    wire [31:0] signal_or_7;
    wire signal_not_18;
    wire signal_and_37;
    wire [31:0] signal_mux_8;
    reg [31:0] rdata;
    wire signal_const_23;
    wire signal_not_19;
    wire signal_and_38;
    reg read_program;
    wire [31:0] signal_mux_9;
    wire [7:0] signal_const_26;
    wire signal_eq_12;
    wire signal_and_39;
    wire [15:0] signal_mux_10;
    wire [15:0] signal_not_20;
    wire [7:0] signal_const_28;
    wire signal_eq_13;
    wire signal_and_40;
    wire [15:0] signal_mux_11;
    wire [15:0] signal_mux_12;
    wire [15:0] signal_and_41;
    wire [15:0] signal_mux_13;
    wire [15:0] signal_not_21;
    wire [15:0] signal_and_42;
    wire [15:0] signal_or_8;
    wire [15:0] signal_mux_14;
    wire [15:0] signal_and_43;
    wire [15:0] signal_mux_15;
    wire [15:0] signal_not_22;
    wire [15:0] signal_and_44;
    wire [15:0] signal_or_9;
    wire [15:0] signal_mux_16;
    wire [15:0] signal_and_45;
    wire [15:0] signal_mux_17;
    wire [15:0] signal_not_23;
    wire [15:0] signal_and_46;
    wire [15:0] signal_or_10;
    wire [15:0] signal_mux_18;
    wire [15:0] signal_and_47;
    wire [15:0] signal_mux_19;
    wire [15:0] signal_not_24;
    wire [15:0] signal_and_48;
    wire [15:0] signal_or_11;
    wire [15:0] signal_mux_20;
    wire [15:0] signal_and_49;
    wire [15:0] signal_mux_21;
    wire [15:0] signal_not_25;
    wire [15:0] signal_and_50;
    wire [15:0] signal_or_12;
    wire [15:0] signal_mux_22;
    wire [15:0] signal_and_51;
    wire [15:0] signal_mux_23;
    wire [15:0] signal_not_26;
    wire [15:0] signal_and_52;
    wire [15:0] signal_or_13;
    wire [15:0] signal_mux_24;
    wire [15:0] signal_and_53;
    wire [15:0] signal_mux_25;
    wire [15:0] signal_not_27;
    wire [15:0] signal_and_54;
    wire [15:0] signal_or_14;
    wire [15:0] signal_select_98;
    wire [15:0] signal_wire_1;
    wire [15:0] signal_mux_26;
    wire [15:0] signal_and_55;
    wire [15:0] signal_select_99;
    wire [15:0] signal_wire_2;
    wire [15:0] signal_mux_27;
    wire [15:0] signal_not_28;
    wire [15:0] signal_and_56;
    wire [15:0] signal_or_15;
    wire [15:0] signal_mux_28;
    wire [15:0] signal_mux_29;
    wire [15:0] signal_mux_30;
    wire [15:0] signal_mux_31;
    wire [15:0] signal_mux_32;
    wire [15:0] signal_mux_33;
    wire [15:0] signal_mux_34;
    wire signal_eq_14;
    wire signal_and_57;
    wire signal_and_58;
    wire [9:0] signal_select_100;
    wire signal_select_101;
    wire signal_eq_15;
    wire signal_and_59;
    wire signal_eq_16;
    wire signal_and_60;
    wire [7:0] signal_cat_107;
    wire [1:0] signal_select_102;
    wire signal_eq_17;
    wire signal_and_61;
    wire signal_and_62;
    wire signal_eq_18;
    wire signal_and_63;
    wire signal_and_64;
    wire signal_and_65;
    wire signal_eq_19;
    wire signal_and_66;
    wire signal_and_67;
    wire signal_and_68;
    wire signal_eq_20;
    wire signal_and_69;
    wire signal_and_70;
    wire signal_and_71;
    wire signal_eq_21;
    wire signal_and_72;
    wire signal_and_73;
    wire signal_and_74;
    wire signal_eq_22;
    wire signal_and_75;
    wire signal_and_76;
    wire signal_and_77;
    wire signal_eq_23;
    wire signal_and_78;
    wire signal_and_79;
    wire signal_and_80;
    wire signal_eq_24;
    wire signal_and_81;
    wire signal_and_82;
    wire signal_and_83;
    wire signal_eq_25;
    wire signal_and_84;
    wire signal_and_85;
    wire signal_and_86;
    wire signal_or_16;
    wire signal_or_17;
    wire signal_or_18;
    wire signal_or_19;
    wire signal_or_20;
    wire signal_or_21;
    wire signal_or_22;
    wire signal_eq_26;
    wire signal_and_87;
    wire signal_and_88;
    wire signal_and_89;
    wire signal_eq_27;
    wire signal_and_90;
    wire signal_and_91;
    wire signal_and_92;
    wire signal_eq_28;
    wire signal_and_93;
    wire signal_and_94;
    wire signal_and_95;
    wire signal_eq_29;
    wire signal_and_96;
    wire signal_and_97;
    wire signal_and_98;
    wire signal_eq_30;
    wire signal_and_99;
    wire signal_and_100;
    wire signal_and_101;
    wire signal_eq_31;
    wire signal_and_102;
    wire signal_and_103;
    wire signal_and_104;
    wire signal_eq_32;
    wire signal_and_105;
    wire signal_and_106;
    wire signal_and_107;
    wire signal_eq_33;
    wire signal_and_108;
    wire signal_and_109;
    wire signal_and_110;
    wire signal_or_23;
    wire signal_or_24;
    wire signal_or_25;
    wire signal_or_26;
    wire signal_or_27;
    wire signal_or_28;
    wire signal_or_29;
    wire signal_eq_34;
    wire signal_and_111;
    wire signal_and_112;
    wire signal_and_113;
    wire signal_eq_35;
    wire signal_and_114;
    wire signal_and_115;
    wire signal_and_116;
    wire signal_eq_36;
    wire signal_and_117;
    wire signal_and_118;
    wire signal_and_119;
    wire signal_eq_37;
    wire signal_and_120;
    wire signal_and_121;
    wire signal_and_122;
    wire signal_eq_38;
    wire signal_and_123;
    wire signal_and_124;
    wire signal_and_125;
    wire signal_eq_39;
    wire signal_and_126;
    wire signal_and_127;
    wire signal_and_128;
    wire signal_eq_40;
    wire signal_and_129;
    wire signal_and_130;
    wire signal_and_131;
    wire signal_eq_41;
    wire signal_and_132;
    wire signal_and_133;
    wire signal_and_134;
    wire signal_or_30;
    wire signal_or_31;
    wire signal_or_32;
    wire signal_or_33;
    wire signal_or_34;
    wire signal_or_35;
    wire signal_or_36;
    wire signal_eq_42;
    wire signal_and_135;
    wire signal_and_136;
    wire signal_and_137;
    wire signal_eq_43;
    wire signal_and_138;
    wire signal_and_139;
    wire signal_and_140;
    wire signal_eq_44;
    wire signal_and_141;
    wire signal_and_142;
    wire signal_and_143;
    wire signal_eq_45;
    wire signal_and_144;
    wire signal_and_145;
    wire signal_and_146;
    wire signal_eq_46;
    wire signal_and_147;
    wire signal_and_148;
    wire signal_and_149;
    wire signal_eq_47;
    wire signal_and_150;
    wire signal_and_151;
    wire signal_and_152;
    wire signal_eq_48;
    wire signal_and_153;
    wire signal_and_154;
    wire signal_and_155;
    wire signal_eq_49;
    wire signal_and_156;
    wire signal_and_157;
    wire signal_and_158;
    wire signal_or_37;
    wire signal_or_38;
    wire signal_or_39;
    wire signal_or_40;
    wire signal_or_41;
    wire signal_or_42;
    wire signal_or_43;
    wire signal_eq_50;
    wire signal_and_159;
    wire signal_and_160;
    wire signal_and_161;
    wire signal_eq_51;
    wire signal_and_162;
    wire signal_and_163;
    wire signal_and_164;
    wire signal_eq_52;
    wire signal_and_165;
    wire signal_and_166;
    wire signal_and_167;
    wire signal_eq_53;
    wire signal_and_168;
    wire signal_and_169;
    wire signal_and_170;
    wire signal_eq_54;
    wire signal_and_171;
    wire signal_and_172;
    wire signal_and_173;
    wire signal_eq_55;
    wire signal_and_174;
    wire signal_and_175;
    wire signal_and_176;
    wire signal_eq_56;
    wire signal_and_177;
    wire signal_and_178;
    wire signal_and_179;
    wire signal_eq_57;
    wire signal_and_180;
    wire signal_and_181;
    wire signal_and_182;
    wire signal_or_44;
    wire signal_or_45;
    wire signal_or_46;
    wire signal_or_47;
    wire signal_or_48;
    wire signal_or_49;
    wire signal_or_50;
    wire signal_eq_58;
    wire signal_and_183;
    wire signal_and_184;
    wire signal_and_185;
    wire signal_eq_59;
    wire signal_and_186;
    wire signal_and_187;
    wire signal_and_188;
    wire signal_eq_60;
    wire signal_and_189;
    wire signal_and_190;
    wire signal_and_191;
    wire signal_eq_61;
    wire signal_and_192;
    wire signal_and_193;
    wire signal_and_194;
    wire signal_eq_62;
    wire signal_and_195;
    wire signal_and_196;
    wire signal_and_197;
    wire signal_eq_63;
    wire signal_and_198;
    wire signal_and_199;
    wire signal_and_200;
    wire signal_eq_64;
    wire signal_and_201;
    wire signal_and_202;
    wire signal_and_203;
    wire signal_eq_65;
    wire signal_and_204;
    wire signal_and_205;
    wire signal_and_206;
    wire signal_or_51;
    wire signal_or_52;
    wire signal_or_53;
    wire signal_or_54;
    wire signal_or_55;
    wire signal_or_56;
    wire signal_or_57;
    wire signal_eq_66;
    wire signal_and_207;
    wire signal_and_208;
    wire signal_and_209;
    wire signal_eq_67;
    wire signal_and_210;
    wire signal_and_211;
    wire signal_and_212;
    wire signal_eq_68;
    wire signal_and_213;
    wire signal_and_214;
    wire signal_and_215;
    wire signal_eq_69;
    wire signal_and_216;
    wire signal_and_217;
    wire signal_and_218;
    wire signal_eq_70;
    wire signal_and_219;
    wire signal_and_220;
    wire signal_and_221;
    wire signal_eq_71;
    wire signal_and_222;
    wire signal_and_223;
    wire signal_and_224;
    wire signal_eq_72;
    wire signal_and_225;
    wire signal_and_226;
    wire signal_and_227;
    wire signal_eq_73;
    wire signal_and_228;
    wire signal_and_229;
    wire signal_and_230;
    wire signal_or_58;
    wire signal_or_59;
    wire signal_or_60;
    wire signal_or_61;
    wire signal_or_62;
    wire signal_or_63;
    wire signal_or_64;
    wire [2:0] signal_mux_35;
    wire signal_eq_74;
    wire signal_mux_36;
    wire signal_mux_37;
    wire signal_and_231;
    wire signal_and_232;
    wire signal_and_233;
    wire [2:0] signal_mux_38;
    wire signal_eq_75;
    wire signal_mux_39;
    wire signal_mux_40;
    wire signal_and_234;
    wire signal_and_235;
    wire signal_and_236;
    wire [2:0] signal_mux_41;
    wire signal_eq_76;
    wire signal_mux_42;
    wire signal_mux_43;
    wire signal_and_237;
    wire signal_and_238;
    wire signal_and_239;
    wire [2:0] signal_mux_44;
    wire signal_eq_77;
    wire signal_mux_45;
    wire signal_mux_46;
    wire signal_and_240;
    wire signal_and_241;
    wire signal_and_242;
    wire [2:0] signal_mux_47;
    wire signal_eq_78;
    wire signal_mux_48;
    wire signal_mux_49;
    wire signal_and_243;
    wire signal_and_244;
    wire signal_and_245;
    wire [2:0] signal_mux_50;
    wire signal_eq_79;
    wire signal_mux_51;
    wire signal_mux_52;
    wire signal_and_246;
    wire signal_and_247;
    wire signal_and_248;
    wire [2:0] signal_mux_53;
    wire signal_eq_80;
    wire signal_mux_54;
    wire signal_mux_55;
    wire signal_and_249;
    wire signal_and_250;
    wire signal_and_251;
    wire [2:0] signal_select_103;
    wire [2:0] signal_wire_3;
    wire [2:0] signal_mux_56;
    wire signal_eq_81;
    wire signal_select_104;
    wire signal_wire_4;
    wire signal_mux_57;
    wire signal_not_29;
    wire signal_and_252;
    wire signal_and_253;
    wire signal_eq_82;
    wire signal_and_254;
    wire signal_and_255;
    wire [20:0] signal_inst;
    wire signal_select_105;
    wire signal_not_30;
    wire signal_and_256;
    wire signal_and_257;
    wire signal_eq_83;
    wire signal_and_258;
    wire signal_and_259;
    wire [20:0] signal_inst_1;
    wire signal_select_106;
    wire signal_not_31;
    wire signal_and_260;
    wire signal_and_261;
    wire signal_eq_84;
    wire signal_and_262;
    wire signal_and_263;
    wire [20:0] signal_inst_2;
    wire signal_select_107;
    wire signal_not_32;
    wire signal_and_264;
    wire signal_and_265;
    wire signal_eq_85;
    wire signal_and_266;
    wire signal_and_267;
    wire [20:0] signal_inst_3;
    wire signal_select_108;
    wire signal_not_33;
    wire signal_and_268;
    wire signal_and_269;
    wire signal_eq_86;
    wire signal_and_270;
    wire signal_and_271;
    wire [20:0] signal_inst_4;
    wire signal_select_109;
    wire signal_not_34;
    wire signal_and_272;
    wire signal_and_273;
    wire signal_eq_87;
    wire signal_and_274;
    wire signal_and_275;
    wire [20:0] signal_inst_5;
    wire signal_select_110;
    wire signal_not_35;
    wire signal_and_276;
    wire signal_and_277;
    wire signal_eq_88;
    wire signal_and_278;
    wire signal_and_279;
    wire [20:0] signal_inst_6;
    wire signal_select_111;
    wire signal_not_36;
    wire signal_and_280;
    wire signal_and_281;
    wire [15:0] signal_select_112;
    wire [15:0] signal_wire_5;
    wire signal_select_113;
    wire signal_wire_6;
    wire signal_eq_89;
    wire signal_and_282;
    wire signal_and_283;
    wire [20:0] signal_inst_7;
    wire signal_select_114;
    reg signal_mux_58;
    wire signal_select_115;
    wire signal_select_116;
    wire signal_select_117;
    wire signal_select_118;
    wire signal_select_119;
    wire signal_select_120;
    wire signal_select_121;
    wire signal_select_122;
    reg signal_mux_59;
    wire signal_eq_90;
    wire signal_and_284;
    wire signal_and_285;
    wire signal_and_286;
    wire signal_and_287;
    wire signal_select_123;
    wire signal_eq_91;
    wire signal_and_288;
    wire signal_and_289;
    wire [20:0] signal_inst_8;
    wire [15:0] signal_select_124;
    wire signal_eq_92;
    wire signal_and_290;
    wire signal_and_291;
    wire signal_and_292;
    wire signal_and_293;
    wire signal_select_125;
    wire signal_eq_93;
    wire signal_and_294;
    wire signal_and_295;
    wire [20:0] signal_inst_9;
    wire [15:0] signal_select_126;
    wire signal_eq_94;
    wire signal_and_296;
    wire signal_and_297;
    wire signal_and_298;
    wire signal_and_299;
    wire signal_select_127;
    wire signal_eq_95;
    wire signal_and_300;
    wire signal_and_301;
    wire [20:0] signal_inst_10;
    wire [15:0] signal_select_128;
    wire signal_eq_96;
    wire signal_and_302;
    wire signal_and_303;
    wire signal_and_304;
    wire signal_and_305;
    wire signal_select_129;
    wire signal_eq_97;
    wire signal_and_306;
    wire signal_and_307;
    wire [20:0] signal_inst_11;
    wire [15:0] signal_select_130;
    wire signal_eq_98;
    wire signal_and_308;
    wire signal_and_309;
    wire signal_and_310;
    wire signal_and_311;
    wire signal_select_131;
    wire signal_eq_99;
    wire signal_and_312;
    wire signal_and_313;
    wire [20:0] signal_inst_12;
    wire [15:0] signal_select_132;
    wire signal_eq_100;
    wire signal_and_314;
    wire signal_and_315;
    wire signal_and_316;
    wire signal_and_317;
    wire signal_select_133;
    wire signal_eq_101;
    wire signal_and_318;
    wire signal_and_319;
    wire [20:0] signal_inst_13;
    wire [15:0] signal_select_134;
    wire signal_eq_102;
    wire signal_and_320;
    wire signal_and_321;
    wire signal_and_322;
    wire signal_and_323;
    wire signal_select_135;
    wire signal_eq_103;
    wire signal_and_324;
    wire signal_and_325;
    wire [20:0] signal_inst_14;
    wire [15:0] signal_select_136;
    wire signal_select_137;
    wire signal_wire_7;
    wire signal_eq_104;
    wire signal_and_326;
    wire signal_and_327;
    wire [8:0] signal_const_120;
    wire [8:0] signal_select_138;
    wire signal_eq_105;
    wire host_fifo;
    wire signal_and_328;
    wire signal_and_329;
    wire signal_select_139;
    wire signal_eq_106;
    wire signal_and_330;
    wire signal_and_331;
    wire [20:0] signal_inst_15;
    wire [15:0] signal_select_140;
    reg [15:0] signal_mux_60;
    wire signal_select_141;
    wire signal_select_142;
    wire signal_select_143;
    wire signal_select_144;
    wire signal_select_145;
    wire signal_select_146;
    wire signal_select_147;
    wire signal_select_148;
    reg signal_mux_61;
    wire [15:0] signal_select_149;
    wire [15:0] signal_select_150;
    wire [15:0] signal_select_151;
    wire [15:0] signal_select_152;
    wire [15:0] signal_select_153;
    wire [15:0] signal_select_154;
    wire [15:0] signal_select_155;
    wire [15:0] signal_select_156;
    wire [15:0] signal_select_157;
    wire [15:0] signal_select_158;
    wire [15:0] signal_select_159;
    wire [15:0] signal_select_160;
    wire [15:0] signal_select_161;
    wire [15:0] signal_select_162;
    wire [15:0] signal_select_163;
    wire [15:0] signal_select_164;
    wire [15:0] signal_select_165;
    wire [15:0] signal_select_166;
    wire [15:0] signal_select_167;
    wire [15:0] signal_select_168;
    wire [15:0] signal_select_169;
    wire [15:0] signal_select_170;
    wire [15:0] signal_select_171;
    wire [15:0] signal_select_172;
    wire [15:0] signal_select_173;
    wire [15:0] signal_select_174;
    wire [15:0] signal_select_175;
    wire [15:0] signal_select_176;
    wire [15:0] signal_select_177;
    wire [15:0] signal_select_178;
    wire [15:0] signal_select_179;
    wire [15:0] signal_select_180;
    wire [4:0] signal_select_181;
    reg [15:0] signal_mux_62;
    wire [15:0] signal_cat_108;
    wire [15:0] signal_cat_109;
    wire [7:0] signal_const_125;
    wire signal_eq_107;
    wire [7:0] signal_const_126;
    wire signal_eq_108;
    wire signal_or_65;
    wire [15:0] signal_mux_63;
    wire signal_eq_109;
    wire signal_eq_110;
    wire signal_or_66;
    wire [15:0] signal_mux_64;
    wire [7:0] signal_const_129;
    wire signal_eq_111;
    wire [15:0] signal_mux_65;
    wire [7:0] signal_const_130;
    wire signal_eq_112;
    wire [15:0] signal_mux_66;
    wire [15:0] cfg_rdata;
    wire signal_eq_113;
    wire signal_and_332;
    wire [7:0] signal_select_182;
    reg [7:0] open_drain;
    wire [7:0] signal_select_183;
    wire signal_eq_114;
    wire signal_and_333;
    wire [7:0] signal_mux_67;
    wire [7:0] signal_not_37;
    wire [7:0] signal_select_184;
    wire signal_eq_115;
    wire signal_and_334;
    wire [7:0] signal_mux_68;
    wire [7:0] signal_mux_69;
    wire [7:0] signal_and_335;
    wire [7:0] signal_mux_70;
    wire [7:0] signal_not_38;
    wire [7:0] signal_and_336;
    wire [7:0] signal_or_67;
    wire [7:0] signal_mux_71;
    wire [7:0] signal_and_337;
    wire [7:0] signal_mux_72;
    wire [7:0] signal_not_39;
    wire [7:0] signal_and_338;
    wire [7:0] signal_or_68;
    wire [7:0] signal_mux_73;
    wire [7:0] signal_and_339;
    wire [7:0] signal_mux_74;
    wire [7:0] signal_not_40;
    wire [7:0] signal_and_340;
    wire [7:0] signal_or_69;
    wire [7:0] signal_mux_75;
    wire [7:0] signal_and_341;
    wire [7:0] signal_mux_76;
    wire [7:0] signal_not_41;
    wire [7:0] signal_and_342;
    wire [7:0] signal_or_70;
    wire [7:0] signal_mux_77;
    wire [7:0] signal_and_343;
    wire [7:0] signal_mux_78;
    wire [7:0] signal_not_42;
    wire [7:0] signal_and_344;
    wire [7:0] signal_or_71;
    wire [7:0] signal_mux_79;
    wire [7:0] signal_and_345;
    wire [7:0] signal_mux_80;
    wire [7:0] signal_not_43;
    wire [7:0] signal_and_346;
    wire [7:0] signal_or_72;
    wire [7:0] signal_mux_81;
    wire [7:0] signal_and_347;
    wire [7:0] signal_mux_82;
    wire [7:0] signal_not_44;
    wire [7:0] signal_and_348;
    wire [7:0] signal_or_73;
    wire [7:0] signal_select_185;
    wire [7:0] signal_wire_8;
    wire [7:0] signal_mux_83;
    wire [7:0] signal_and_349;
    wire [7:0] signal_select_186;
    wire [7:0] signal_wire_9;
    wire [7:0] signal_mux_84;
    wire [7:0] signal_not_45;
    wire [7:0] signal_and_350;
    wire [7:0] signal_or_74;
    wire signal_eq_116;
    wire signal_and_351;
    wire signal_and_352;
    wire signal_select_187;
    wire signal_or_75;
    wire [7:0] signal_mux_85;
    wire signal_eq_117;
    wire signal_and_353;
    wire signal_and_354;
    wire signal_select_188;
    wire signal_or_76;
    wire [7:0] signal_mux_86;
    wire signal_eq_118;
    wire signal_and_355;
    wire signal_and_356;
    wire signal_select_189;
    wire signal_or_77;
    wire [7:0] signal_mux_87;
    wire signal_eq_119;
    wire signal_and_357;
    wire signal_and_358;
    wire signal_select_190;
    wire signal_or_78;
    wire [7:0] signal_mux_88;
    wire signal_eq_120;
    wire signal_and_359;
    wire signal_and_360;
    wire signal_select_191;
    wire signal_or_79;
    wire [7:0] signal_mux_89;
    wire signal_eq_121;
    wire signal_and_361;
    wire signal_and_362;
    wire signal_select_192;
    wire signal_or_80;
    wire [7:0] signal_mux_90;
    wire signal_select_193;
    wire signal_wire_10;
    wire signal_eq_122;
    wire signal_and_363;
    wire signal_and_364;
    wire signal_select_194;
    wire signal_or_81;
    wire [7:0] signal_mux_91;
    wire [7:0] signal_mux_92;
    wire [7:0] signal_or_82;
    wire [7:0] signal_and_365;
    reg [7:0] signal_reg;
    wire [7:0] signal_wire_11;
    wire [31:0] signal_wire_12;
    wire signal_select_195;
    wire signal_select_196;
    wire signal_select_197;
    wire signal_select_198;
    wire signal_select_199;
    wire signal_select_200;
    wire signal_select_201;
    wire signal_select_202;
    reg signal_mux_93;
    wire [2:0] signal_select_203;
    wire [2:0] signal_select_204;
    wire [2:0] signal_select_205;
    wire [2:0] signal_select_206;
    wire [2:0] signal_select_207;
    wire [2:0] signal_select_208;
    wire [2:0] signal_select_209;
    wire [2:0] signal_select_210;
    reg [2:0] signal_mux_94;
    wire signal_select_211;
    wire signal_select_212;
    wire signal_select_213;
    wire signal_select_214;
    wire signal_select_215;
    wire signal_select_216;
    wire signal_select_217;
    wire signal_select_218;
    reg signal_mux_95;
    wire [7:0] signal_select_219;
    wire [7:0] signal_select_220;
    wire [7:0] signal_select_221;
    wire [7:0] signal_select_222;
    wire [7:0] signal_select_223;
    wire [7:0] signal_select_224;
    wire [7:0] signal_select_225;
    wire [7:0] signal_select_226;
    reg [7:0] signal_mux_96;
    wire [7:0] signal_select_227;
    wire [7:0] signal_select_228;
    wire [7:0] signal_select_229;
    wire [7:0] signal_select_230;
    wire [7:0] signal_select_231;
    wire [7:0] signal_select_232;
    wire [7:0] signal_select_233;
    wire [7:0] signal_select_234;
    reg [7:0] signal_mux_97;
    wire [15:0] signal_select_235;
    wire [15:0] signal_select_236;
    wire [15:0] signal_select_237;
    wire [15:0] signal_select_238;
    wire [15:0] signal_select_239;
    wire [15:0] signal_select_240;
    wire [15:0] signal_select_241;
    wire [15:0] signal_select_242;
    reg [15:0] signal_mux_98;
    wire [15:0] signal_select_243;
    wire [15:0] signal_select_244;
    wire [15:0] signal_select_245;
    wire [15:0] signal_select_246;
    wire [15:0] signal_select_247;
    wire [15:0] signal_select_248;
    wire [15:0] signal_select_249;
    wire [15:0] signal_select_250;
    reg [15:0] signal_mux_99;
    wire [15:0] signal_select_251;
    wire [15:0] signal_select_252;
    wire [15:0] signal_select_253;
    wire [15:0] signal_select_254;
    wire [15:0] signal_select_255;
    wire [15:0] signal_select_256;
    wire [15:0] signal_select_257;
    wire [15:0] signal_select_258;
    reg [15:0] signal_mux_100;
    wire signal_select_259;
    wire signal_select_260;
    wire signal_select_261;
    wire signal_select_262;
    wire signal_select_263;
    wire signal_select_264;
    wire signal_select_265;
    wire signal_select_266;
    reg signal_mux_101;
    wire signal_select_267;
    wire signal_select_268;
    wire signal_select_269;
    wire signal_select_270;
    wire signal_select_271;
    wire signal_select_272;
    wire signal_select_273;
    wire signal_select_274;
    reg signal_mux_102;
    wire signal_select_275;
    wire signal_select_276;
    wire signal_select_277;
    wire signal_select_278;
    wire signal_select_279;
    wire signal_select_280;
    wire signal_select_281;
    wire signal_select_282;
    reg signal_mux_103;
    wire signal_select_283;
    wire signal_select_284;
    wire signal_select_285;
    wire signal_select_286;
    wire signal_select_287;
    wire signal_select_288;
    wire signal_select_289;
    wire signal_select_290;
    reg signal_mux_104;
    wire [15:0] signal_select_291;
    wire [15:0] signal_select_292;
    wire [15:0] signal_select_293;
    wire [15:0] signal_select_294;
    wire [15:0] signal_select_295;
    wire [15:0] signal_select_296;
    wire [15:0] signal_select_297;
    wire [15:0] signal_select_298;
    reg [15:0] signal_mux_105;
    wire signal_select_299;
    wire signal_select_300;
    wire signal_select_301;
    wire signal_select_302;
    wire signal_select_303;
    wire signal_select_304;
    wire signal_select_305;
    wire signal_select_306;
    reg signal_mux_106;
    wire signal_select_307;
    wire signal_select_308;
    wire signal_select_309;
    wire signal_select_310;
    wire signal_select_311;
    wire signal_select_312;
    wire signal_select_313;
    wire signal_select_314;
    reg signal_mux_107;
    wire [15:0] signal_select_315;
    wire [15:0] signal_select_316;
    wire [15:0] signal_select_317;
    wire [15:0] signal_select_318;
    wire [15:0] signal_select_319;
    wire [15:0] signal_select_320;
    wire [15:0] signal_select_321;
    wire [15:0] signal_select_322;
    reg [15:0] signal_mux_108;
    wire [15:0] signal_select_323;
    wire [15:0] signal_select_324;
    wire [15:0] signal_select_325;
    wire [15:0] signal_select_326;
    wire [15:0] signal_select_327;
    wire [15:0] signal_select_328;
    wire [15:0] signal_select_329;
    wire [15:0] signal_select_330;
    reg [15:0] signal_mux_109;
    wire [2:0] signal_select_331;
    wire [2:0] signal_select_332;
    wire [2:0] signal_select_333;
    wire [2:0] signal_select_334;
    wire [2:0] signal_select_335;
    wire [2:0] signal_select_336;
    wire [2:0] signal_select_337;
    wire [2:0] signal_select_338;
    reg [2:0] signal_mux_110;
    wire [15:0] signal_select_339;
    wire [15:0] signal_select_340;
    wire [15:0] signal_select_341;
    wire [15:0] signal_select_342;
    wire [15:0] signal_select_343;
    wire [15:0] signal_select_344;
    wire [15:0] signal_select_345;
    wire [15:0] signal_select_346;
    reg [15:0] signal_mux_111;
    wire [15:0] signal_select_347;
    wire [15:0] signal_select_348;
    wire [15:0] signal_select_349;
    wire [15:0] signal_select_350;
    wire [15:0] signal_select_351;
    wire [15:0] signal_select_352;
    wire [15:0] signal_select_353;
    wire [15:0] signal_select_354;
    reg [15:0] signal_mux_112;
    wire [15:0] signal_select_355;
    wire [15:0] signal_select_356;
    wire [15:0] signal_select_357;
    wire [15:0] signal_select_358;
    wire [15:0] signal_select_359;
    wire [15:0] signal_select_360;
    wire [15:0] signal_select_361;
    wire [15:0] signal_select_362;
    reg [15:0] signal_mux_113;
    wire [15:0] signal_select_363;
    wire [15:0] signal_select_364;
    wire [15:0] signal_select_365;
    wire [15:0] signal_select_366;
    wire [15:0] signal_select_367;
    wire [15:0] signal_select_368;
    wire [15:0] signal_select_369;
    wire [15:0] signal_select_370;
    reg [15:0] signal_mux_114;
    wire [9:0] signal_select_371;
    wire [9:0] signal_select_372;
    wire [9:0] signal_select_373;
    wire [9:0] signal_select_374;
    wire [9:0] signal_select_375;
    wire [9:0] signal_select_376;
    wire [9:0] signal_select_377;
    wire [9:0] signal_select_378;
    reg [9:0] signal_mux_115;
    wire signal_select_379;
    wire signal_select_380;
    wire signal_select_381;
    wire signal_select_382;
    wire signal_select_383;
    wire signal_select_384;
    wire signal_select_385;
    wire signal_select_386;
    reg signal_mux_116;
    wire [9:0] signal_select_387;
    wire signal_select_388;
    wire signal_eq_123;
    wire signal_and_366;
    wire signal_eq_124;
    wire signal_and_367;
    wire [7:0] signal_cat_110;
    wire [1:0] signal_select_389;
    wire signal_eq_125;
    wire signal_select_390;
    wire signal_wire_13;
    wire signal_select_391;
    wire signal_select_392;
    wire signal_select_393;
    wire signal_select_394;
    wire signal_select_395;
    wire signal_select_396;
    wire signal_select_397;
    wire signal_select_398;
    reg signal_mux_117;
    wire signal_not_46;
    reg signal_mux_118;
    wire signal_not_47;
    wire signal_eq_126;
    wire signal_and_368;
    wire signal_not_48;
    wire [1:0] signal_const_149;
    wire [1:0] signal_select_399;
    wire signal_eq_127;
    wire host_program;
    wire signal_not_49;
    wire signal_eq_128;
    wire signal_and_369;
    wire signal_not_50;
    wire signal_select_400;
    wire signal_select_401;
    wire signal_select_402;
    wire signal_select_403;
    wire signal_select_404;
    wire signal_select_405;
    wire signal_select_406;
    wire signal_select_407;
    reg signal_mux_119;
    wire signal_not_51;
    wire [9:0] signal_select_408;
    wire signal_select_409;
    wire signal_eq_129;
    wire signal_and_370;
    wire signal_eq_130;
    wire signal_and_371;
    wire [7:0] signal_cat_111;
    wire [7:0] signal_cat_112;
    wire [409:0] signal_inst_16;
    wire signal_select_410;
    wire [9:0] signal_select_411;
    wire signal_select_412;
    wire signal_eq_131;
    wire signal_and_372;
    wire signal_eq_132;
    wire signal_and_373;
    wire [7:0] signal_cat_113;
    wire [7:0] signal_cat_114;
    wire [409:0] signal_inst_17;
    wire signal_select_413;
    wire [9:0] signal_select_414;
    wire signal_select_415;
    wire signal_eq_133;
    wire signal_and_374;
    wire signal_eq_134;
    wire signal_and_375;
    wire [7:0] signal_cat_115;
    wire [7:0] signal_cat_116;
    wire [409:0] signal_inst_18;
    wire signal_select_416;
    wire [9:0] signal_select_417;
    wire signal_select_418;
    wire signal_eq_135;
    wire signal_and_376;
    wire signal_eq_136;
    wire signal_and_377;
    wire [7:0] signal_cat_117;
    wire [7:0] signal_cat_118;
    wire [409:0] signal_inst_19;
    wire signal_select_419;
    wire [9:0] signal_select_420;
    wire signal_select_421;
    wire signal_eq_137;
    wire signal_and_378;
    wire signal_eq_138;
    wire signal_and_379;
    wire [7:0] signal_cat_119;
    wire [7:0] signal_cat_120;
    wire [409:0] signal_inst_20;
    wire signal_select_422;
    wire [9:0] signal_select_423;
    wire signal_select_424;
    wire [2:0] signal_select_425;
    wire signal_eq_139;
    wire signal_select_426;
    wire signal_not_52;
    wire [8:0] signal_const_161;
    wire [8:0] signal_select_427;
    wire signal_eq_140;
    wire host_thread_ctrl;
    wire signal_and_380;
    wire signal_and_381;
    wire signal_and_382;
    wire signal_select_428;
    wire signal_wire_14;
    wire [2:0] signal_select_429;
    wire [2:0] signal_wire_15;
    wire signal_select_430;
    wire signal_wire_16;
    wire [7:0] signal_select_431;
    wire [7:0] signal_wire_17;
    wire [7:0] signal_select_432;
    wire [7:0] signal_wire_18;
    wire [15:0] signal_select_433;
    wire [15:0] signal_wire_19;
    wire [15:0] signal_select_434;
    wire [15:0] signal_wire_20;
    wire [15:0] signal_select_435;
    wire [15:0] signal_wire_21;
    wire signal_select_436;
    wire signal_wire_22;
    wire signal_select_437;
    wire signal_wire_23;
    wire signal_select_438;
    wire signal_wire_24;
    wire signal_select_439;
    wire signal_wire_25;
    wire [15:0] signal_select_440;
    wire [15:0] signal_wire_26;
    wire signal_select_441;
    wire signal_wire_27;
    wire signal_select_442;
    wire signal_wire_28;
    wire signal_select_443;
    wire signal_wire_29;
    wire [15:0] signal_select_444;
    wire [15:0] signal_wire_30;
    wire [15:0] signal_select_445;
    wire [15:0] signal_wire_31;
    wire [2:0] signal_select_446;
    wire [2:0] signal_wire_32;
    wire [15:0] signal_select_447;
    wire [15:0] signal_wire_33;
    wire [15:0] signal_select_448;
    wire [15:0] signal_wire_34;
    wire [15:0] signal_select_449;
    wire [15:0] signal_wire_35;
    wire [15:0] signal_select_450;
    wire [15:0] signal_wire_36;
    wire [9:0] signal_select_451;
    wire [9:0] signal_wire_37;
    wire signal_select_452;
    wire signal_wire_38;
    wire signal_select_453;
    wire signal_wire_39;
    wire signal_select_454;
    wire signal_wire_40;
    wire signal_eq_141;
    wire signal_and_383;
    wire signal_select_455;
    wire signal_select_456;
    wire signal_select_457;
    wire signal_select_458;
    wire signal_select_459;
    wire signal_select_460;
    wire signal_select_461;
    wire signal_select_462;
    wire [7:0] signal_cat_121;
    wire [1:0] signal_select_463;
    wire signal_eq_142;
    wire signal_and_384;
    wire signal_and_385;
    wire signal_select_464;
    wire [81:0] signal_inst_21;
    wire signal_select_465;
    wire [1:0] signal_select_466;
    wire signal_eq_143;
    wire signal_and_386;
    wire signal_and_387;
    wire signal_select_467;
    wire [81:0] signal_inst_22;
    wire signal_select_468;
    wire [1:0] signal_select_469;
    wire signal_eq_144;
    wire signal_and_388;
    wire signal_and_389;
    wire signal_select_470;
    wire [81:0] signal_inst_23;
    wire signal_select_471;
    wire [1:0] signal_select_472;
    wire signal_eq_145;
    wire signal_and_390;
    wire signal_and_391;
    wire signal_select_473;
    wire [81:0] signal_inst_24;
    wire signal_select_474;
    wire [1:0] signal_select_475;
    wire signal_eq_146;
    wire signal_and_392;
    wire signal_and_393;
    wire signal_select_476;
    wire [81:0] signal_inst_25;
    wire signal_select_477;
    wire [15:0] signal_select_478;
    wire [15:0] signal_select_479;
    wire [15:0] signal_wire_41;
    wire [15:0] cfg_wdata;
    wire [1:0] signal_select_480;
    wire [2:0] signal_select_481;
    wire signal_eq_147;
    wire [7:0] signal_select_482;
    wire [7:0] signal_select_483;
    wire [7:0] signal_wire_42;
    wire [7:0] cfg_addr;
    wire signal_lt;
    wire signal_and_394;
    wire signal_and_395;
    wire signal_select_484;
    wire [81:0] signal_inst_26;
    wire signal_select_485;
    wire [7:0] signal_cat_122;
    wire [409:0] signal_inst_27;
    wire signal_select_486;
    reg signal_mux_120;
    wire signal_and_396;
    wire signal_and_397;
    wire signal_and_398;
    wire fetch;
    reg signal_reg_1;
    wire ex_valid;
    wire signal_and_399;
    wire signal_and_400;
    wire signal_and_401;
    wire ex_run;
    wire signal_and_402;
    wire [3:0] signal_const_170;
    wire [3:0] signal_select_487;
    wire signal_eq_148;
    wire host_cfg;
    wire cfg_write;
    wire signal_and_403;
    wire signal_and_404;
    wire signal_select_488;
    wire [81:0] signal_inst_28;
    wire signal_select_489;
    wire [7:0] signal_cat_123;
    wire [409:0] signal_inst_29;
    wire signal_select_490;
    wire signal_select_491;
    wire [3:0] signal_const_172;
    wire [3:0] signal_select_492;
    wire signal_eq_149;
    wire signal_and_405;
    wire signal_and_406;
    wire [2:0] signal_select_493;
    reg [2:0] signal_reg_2;
    wire [3:0] signal_const_174;
    wire [3:0] signal_select_494;
    wire signal_eq_150;
    wire signal_and_407;
    wire signal_and_408;
    wire [2:0] signal_select_495;
    reg [2:0] signal_reg_3;
    wire [3:0] signal_const_176;
    wire [3:0] signal_select_496;
    wire signal_eq_151;
    wire signal_and_409;
    wire signal_and_410;
    wire [2:0] signal_select_497;
    reg [2:0] signal_reg_4;
    wire [3:0] signal_const_178;
    wire [3:0] signal_select_498;
    wire signal_eq_152;
    wire signal_and_411;
    wire signal_and_412;
    wire [2:0] signal_select_499;
    reg [2:0] signal_reg_5;
    wire [3:0] signal_const_180;
    wire [3:0] signal_select_500;
    wire signal_eq_153;
    wire signal_and_413;
    wire signal_and_414;
    wire [2:0] signal_select_501;
    reg [2:0] signal_reg_6;
    wire [3:0] signal_const_182;
    wire [3:0] signal_select_502;
    wire signal_eq_154;
    wire signal_and_415;
    wire signal_and_416;
    wire [2:0] signal_select_503;
    reg [2:0] signal_reg_7;
    wire [3:0] signal_const_184;
    wire [3:0] signal_select_504;
    wire signal_eq_155;
    wire signal_and_417;
    wire signal_and_418;
    wire [2:0] signal_select_505;
    reg [2:0] signal_reg_8;
    wire [3:0] signal_const_186;
    wire [3:0] signal_select_506;
    wire signal_eq_156;
    wire signal_and_419;
    wire signal_and_420;
    wire [2:0] signal_select_507;
    reg [2:0] signal_reg_9;
    wire [3:0] signal_const_188;
    wire [3:0] signal_select_508;
    wire signal_eq_157;
    wire signal_and_421;
    wire signal_and_422;
    wire [2:0] signal_select_509;
    reg [2:0] signal_reg_10;
    wire [3:0] signal_const_190;
    wire [3:0] signal_select_510;
    wire signal_eq_158;
    wire signal_and_423;
    wire signal_and_424;
    wire [2:0] signal_select_511;
    reg [2:0] signal_reg_11;
    wire [3:0] signal_const_192;
    wire [3:0] signal_select_512;
    wire signal_eq_159;
    wire signal_and_425;
    wire signal_and_426;
    wire [2:0] signal_select_513;
    reg [2:0] signal_reg_12;
    wire [3:0] signal_const_194;
    wire [3:0] signal_select_514;
    wire signal_eq_160;
    wire signal_and_427;
    wire signal_and_428;
    wire [2:0] signal_select_515;
    reg [2:0] signal_reg_13;
    wire [3:0] signal_const_196;
    wire [3:0] signal_select_516;
    wire signal_eq_161;
    wire signal_and_429;
    wire signal_and_430;
    wire [2:0] signal_select_517;
    reg [2:0] signal_reg_14;
    wire [3:0] signal_const_198;
    wire [3:0] signal_select_518;
    wire signal_eq_162;
    wire signal_and_431;
    wire signal_and_432;
    wire [2:0] signal_select_519;
    reg [2:0] signal_reg_15;
    wire [3:0] signal_const_200;
    wire [3:0] signal_select_520;
    wire signal_eq_163;
    wire signal_and_433;
    wire signal_and_434;
    wire [2:0] signal_select_521;
    reg [2:0] signal_reg_16;
    wire [3:0] signal_select_522;
    wire signal_eq_164;
    wire signal_wire_43;
    wire [7:0] signal_const_203;
    wire [11:0] signal_wire_44;
    wire [7:0] signal_select_523;
    wire signal_eq_165;
    wire signal_wire_45;
    wire host_slot;
    wire signal_and_435;
    wire signal_and_436;
    wire [31:0] signal_wire_46;
    wire [2:0] signal_select_524;
    reg [2:0] signal_reg_17;
    wire [3:0] signal_add;
    wire [3:0] signal_wire_47;
    reg [3:0] slot;
    reg [2:0] fetch_thread;
    reg [2:0] signal_reg_18;
    wire [2:0] ex_thread;
    reg signal_mux_121;
    wire [300:0] signal_inst_30;
    wire signal_select_525;
    wire signal_wire_48;
    wire signal_mux_122;
    wire signal_and_437;
    wire signal_and_438;
    wire signal_and_439;
    wire signal_or_83;
    wire signal_or_84;
    wire signal_or_85;
    wire signal_or_86;
    wire signal_or_87;
    wire signal_or_88;
    wire signal_or_89;
    wire [7:0] signal_cat_124;
    wire [7:0] signal_wire_49;
    wire signal_select_526;
    wire [15:0] signal_not_53;
    wire [15:0] signal_and_440;
    reg [15:0] prev_in;
    wire [15:0] signal_not_54;
    wire [15:0] signal_and_441;
    wire [15:0] signal_wire_50;
    reg [15:0] sync0;
    reg [15:0] pin_in;
    wire [81:0] signal_inst_31;
    wire signal_select_527;
    wire [7:0] signal_cat_125;
    wire signal_wire_51;
    wire signal_wire_52;
    wire [409:0] signal_inst_32;
    wire signal_select_528;
    wire signal_or_90;
    wire [15:0] signal_mux_123;
    wire [15:0] signal_or_91;
    wire [15:0] signal_and_442;
    reg [15:0] signal_reg_19;
    wire [15:0] signal_wire_53;
    assign signal_select = signal_inst_16[150:135];
    assign signal_select_1 = signal_inst_16[134:134];
    assign signal_select_2 = signal_inst_16[132:132];
    assign signal_select_3 = signal_inst_16[131:131];
    assign signal_select_4 = signal_inst_16[95:80];
    assign signal_select_5 = signal_inst_17[150:135];
    assign signal_select_6 = signal_inst_17[134:134];
    assign signal_select_7 = signal_inst_17[132:132];
    assign signal_select_8 = signal_inst_17[131:131];
    assign signal_select_9 = signal_inst_17[95:80];
    assign signal_select_10 = signal_inst_18[150:135];
    assign signal_select_11 = signal_inst_18[134:134];
    assign signal_select_12 = signal_inst_18[132:132];
    assign signal_select_13 = signal_inst_18[131:131];
    assign signal_select_14 = signal_inst_18[95:80];
    assign signal_select_15 = signal_inst_19[150:135];
    assign signal_select_16 = signal_inst_19[134:134];
    assign signal_select_17 = signal_inst_19[132:132];
    assign signal_select_18 = signal_inst_19[131:131];
    assign signal_select_19 = signal_inst_19[95:80];
    assign signal_select_20 = signal_inst_20[150:135];
    assign signal_select_21 = signal_inst_20[134:134];
    assign signal_select_22 = signal_inst_20[132:132];
    assign signal_select_23 = signal_inst_20[131:131];
    assign signal_select_24 = signal_inst_20[95:80];
    assign signal_select_25 = signal_inst_27[150:135];
    assign signal_select_26 = signal_inst_27[134:134];
    assign signal_select_27 = signal_inst_27[132:132];
    assign signal_select_28 = signal_inst_27[131:131];
    assign signal_select_29 = signal_inst_27[95:80];
    assign signal_select_30 = signal_inst_29[150:135];
    assign signal_select_31 = signal_inst_29[134:134];
    assign signal_select_32 = signal_inst_29[132:132];
    assign signal_select_33 = signal_inst_29[131:131];
    assign signal_select_34 = signal_inst_29[95:80];
    assign signal_select_35 = signal_inst_32[150:135];
    assign signal_select_36 = signal_inst_32[134:134];
    assign signal_select_37 = signal_inst_32[132:132];
    assign signal_select_38 = signal_inst_32[131:131];
    assign signal_select_39 = signal_inst_32[95:80];
    assign signal_select_40 = signal_inst_31[65:50];
    assign signal_select_41 = signal_inst_28[65:50];
    assign signal_select_42 = signal_inst_26[65:50];
    assign signal_select_43 = signal_inst_25[65:50];
    assign signal_select_44 = signal_inst_24[65:50];
    assign signal_select_45 = signal_inst_23[65:50];
    assign signal_select_46 = signal_inst_22[65:50];
    assign signal_select_47 = signal_inst_21[65:50];
    assign signal_const = 32'b00000000000000000000000000000000;
    assign signal_mux = ex_valid ? signal_wire_12 : signal_const;
    assign signal_and = host_program & signal_wire_43;
    assign signal_select_48 = signal_wire_44[9:0];
    always @* begin
        case (fetch_thread)
        0:
            signal_mux_1 <= signal_select_378;
        1:
            signal_mux_1 <= signal_select_377;
        2:
            signal_mux_1 <= signal_select_376;
        3:
            signal_mux_1 <= signal_select_375;
        4:
            signal_mux_1 <= signal_select_374;
        5:
            signal_mux_1 <= signal_select_373;
        6:
            signal_mux_1 <= signal_select_372;
        default:
            signal_mux_1 <= signal_select_371;
        endcase
    end
    assign signal_mux_2 = host_program ? signal_select_48 : signal_mux_1;
    assign signal_select_49 = signal_wire_44[3:0];
    always @* begin
        case (signal_select_49)
        0:
            signal_mux_3 <= signal_reg_17;
        1:
            signal_mux_3 <= signal_reg_16;
        2:
            signal_mux_3 <= signal_reg_15;
        3:
            signal_mux_3 <= signal_reg_14;
        4:
            signal_mux_3 <= signal_reg_13;
        5:
            signal_mux_3 <= signal_reg_12;
        6:
            signal_mux_3 <= signal_reg_11;
        7:
            signal_mux_3 <= signal_reg_10;
        8:
            signal_mux_3 <= signal_reg_9;
        9:
            signal_mux_3 <= signal_reg_8;
        10:
            signal_mux_3 <= signal_reg_7;
        11:
            signal_mux_3 <= signal_reg_6;
        12:
            signal_mux_3 <= signal_reg_5;
        13:
            signal_mux_3 <= signal_reg_4;
        14:
            signal_mux_3 <= signal_reg_3;
        default:
            signal_mux_3 <= signal_reg_2;
        endcase
    end
    assign signal_const_2 = 29'b00000000000000000000000000000;
    assign signal_cat = { signal_const_2,
                          signal_mux_3 };
    assign signal_cat_1 = { signal_cat_4,
                            host_slot };
    assign signal_cat_2 = { signal_cat_5,
                            signal_cat_1 };
    assign signal_cat_3 = { signal_cat_6,
                            signal_cat_2 };
    assign signal_cat_4 = { host_slot,
                            host_slot };
    assign signal_cat_5 = { signal_cat_4,
                            signal_cat_4 };
    assign signal_cat_6 = { signal_cat_5,
                            signal_cat_5 };
    assign signal_cat_7 = { signal_cat_6,
                            signal_cat_6 };
    assign signal_cat_8 = { signal_cat_7,
                            signal_cat_3 };
    assign signal_cat_9 = { signal_cat_8,
                            host_slot };
    assign signal_and_1 = signal_cat_9 & signal_cat;
    assign signal_select_50 = signal_inst_15[20:18];
    assign signal_cat_10 = { gnd,
                             signal_select_50 };
    assign signal_select_51 = signal_inst_14[20:18];
    assign signal_cat_11 = { gnd,
                             signal_select_51 };
    assign signal_select_52 = signal_inst_13[20:18];
    assign signal_cat_12 = { gnd,
                             signal_select_52 };
    assign signal_select_53 = signal_inst_12[20:18];
    assign signal_cat_13 = { gnd,
                             signal_select_53 };
    assign signal_select_54 = signal_inst_11[20:18];
    assign signal_cat_14 = { gnd,
                             signal_select_54 };
    assign signal_select_55 = signal_inst_10[20:18];
    assign signal_cat_15 = { gnd,
                             signal_select_55 };
    assign signal_select_56 = signal_inst_9[20:18];
    assign signal_cat_16 = { gnd,
                             signal_select_56 };
    assign signal_select_57 = signal_inst_8[20:18];
    assign signal_cat_17 = { gnd,
                             signal_select_57 };
    assign signal_cat_18 = { signal_cat_17,
                             signal_cat_16,
                             signal_cat_15,
                             signal_cat_14,
                             signal_cat_13,
                             signal_cat_12,
                             signal_cat_11,
                             signal_cat_10 };
    assign signal_cat_19 = { signal_cat_22,
                             signal_and_2 };
    assign signal_cat_20 = { signal_cat_23,
                             signal_cat_19 };
    assign signal_cat_21 = { signal_cat_24,
                             signal_cat_20 };
    assign signal_const_3 = 12'b000100011011;
    assign signal_eq = signal_wire_44 == signal_const_3;
    assign signal_and_2 = signal_wire_45 & signal_eq;
    assign signal_cat_22 = { signal_and_2,
                             signal_and_2 };
    assign signal_cat_23 = { signal_cat_22,
                             signal_cat_22 };
    assign signal_cat_24 = { signal_cat_23,
                             signal_cat_23 };
    assign signal_cat_25 = { signal_cat_24,
                             signal_cat_24 };
    assign signal_cat_26 = { signal_cat_25,
                             signal_cat_21 };
    assign signal_cat_27 = { signal_cat_26,
                             signal_and_2 };
    assign signal_and_3 = signal_cat_27 & signal_cat_18;
    assign signal_or = signal_and_3 | signal_and_1;
    assign signal_select_58 = signal_inst_7[20:18];
    assign signal_cat_28 = { gnd,
                             signal_select_58 };
    assign signal_select_59 = signal_inst_6[20:18];
    assign signal_cat_29 = { gnd,
                             signal_select_59 };
    assign signal_select_60 = signal_inst_5[20:18];
    assign signal_cat_30 = { gnd,
                             signal_select_60 };
    assign signal_select_61 = signal_inst_4[20:18];
    assign signal_cat_31 = { gnd,
                             signal_select_61 };
    assign signal_select_62 = signal_inst_3[20:18];
    assign signal_cat_32 = { gnd,
                             signal_select_62 };
    assign signal_select_63 = signal_inst_2[20:18];
    assign signal_cat_33 = { gnd,
                             signal_select_63 };
    assign signal_select_64 = signal_inst_1[20:18];
    assign signal_cat_34 = { gnd,
                             signal_select_64 };
    assign signal_select_65 = signal_inst[20:18];
    assign gnd = 1'b0;
    assign signal_cat_35 = { gnd,
                             signal_select_65 };
    assign signal_cat_36 = { signal_cat_35,
                             signal_cat_34,
                             signal_cat_33,
                             signal_cat_32,
                             signal_cat_31,
                             signal_cat_30,
                             signal_cat_29,
                             signal_cat_28 };
    assign signal_cat_37 = { signal_cat_40,
                             signal_and_4 };
    assign signal_cat_38 = { signal_cat_41,
                             signal_cat_37 };
    assign signal_cat_39 = { signal_cat_42,
                             signal_cat_38 };
    assign signal_const_4 = 12'b000100011010;
    assign signal_eq_1 = signal_wire_44 == signal_const_4;
    assign signal_and_4 = signal_wire_45 & signal_eq_1;
    assign signal_cat_40 = { signal_and_4,
                             signal_and_4 };
    assign signal_cat_41 = { signal_cat_40,
                             signal_cat_40 };
    assign signal_cat_42 = { signal_cat_41,
                             signal_cat_41 };
    assign signal_cat_43 = { signal_cat_42,
                             signal_cat_42 };
    assign signal_cat_44 = { signal_cat_43,
                             signal_cat_39 };
    assign signal_cat_45 = { signal_cat_44,
                             signal_and_4 };
    assign signal_and_5 = signal_cat_45 & signal_cat_36;
    assign signal_const_5 = 8'b00000000;
    assign signal_const_6 = 3'b000;
    assign signal_eq_2 = signal_select_425 == signal_const_6;
    assign signal_and_6 = host_fifo & signal_wire_43;
    assign signal_and_7 = signal_and_6 & signal_eq_2;
    assign signal_and_8 = signal_and_7 & signal_select_66;
    assign signal_const_7 = 3'b001;
    assign signal_eq_3 = signal_select_425 == signal_const_7;
    assign signal_and_9 = host_fifo & signal_wire_43;
    assign signal_and_10 = signal_and_9 & signal_eq_3;
    assign signal_and_11 = signal_and_10 & signal_select_67;
    assign signal_const_8 = 3'b010;
    assign signal_eq_4 = signal_select_425 == signal_const_8;
    assign signal_and_12 = host_fifo & signal_wire_43;
    assign signal_and_13 = signal_and_12 & signal_eq_4;
    assign signal_and_14 = signal_and_13 & signal_select_68;
    assign signal_const_9 = 3'b011;
    assign signal_eq_5 = signal_select_425 == signal_const_9;
    assign signal_and_15 = host_fifo & signal_wire_43;
    assign signal_and_16 = signal_and_15 & signal_eq_5;
    assign signal_and_17 = signal_and_16 & signal_select_69;
    assign signal_const_10 = 3'b100;
    assign signal_eq_6 = signal_select_425 == signal_const_10;
    assign signal_and_18 = host_fifo & signal_wire_43;
    assign signal_and_19 = signal_and_18 & signal_eq_6;
    assign signal_and_20 = signal_and_19 & signal_select_70;
    assign signal_const_11 = 3'b101;
    assign signal_eq_7 = signal_select_425 == signal_const_11;
    assign signal_and_21 = host_fifo & signal_wire_43;
    assign signal_and_22 = signal_and_21 & signal_eq_7;
    assign signal_and_23 = signal_and_22 & signal_select_71;
    assign signal_const_12 = 3'b110;
    assign signal_eq_8 = signal_select_425 == signal_const_12;
    assign signal_and_24 = host_fifo & signal_wire_43;
    assign signal_and_25 = signal_and_24 & signal_eq_8;
    assign signal_and_26 = signal_and_25 & signal_select_72;
    assign signal_const_13 = 3'b111;
    assign signal_eq_9 = signal_select_425 == signal_const_13;
    assign signal_and_27 = host_fifo & signal_wire_43;
    assign signal_and_28 = signal_and_27 & signal_eq_9;
    assign signal_and_29 = signal_and_28 & signal_select_73;
    assign signal_cat_46 = { signal_and_29,
                             signal_and_26,
                             signal_and_23,
                             signal_and_20,
                             signal_and_17,
                             signal_and_14,
                             signal_and_11,
                             signal_and_8 };
    assign signal_not = ~ signal_wire_43;
    assign signal_and_30 = host_fifo_lost & signal_not;
    assign signal_mux_4 = signal_and_30 ? signal_const_5 : lost;
    assign signal_or_1 = signal_mux_4 | signal_cat_46;
    assign signal_wire = signal_or_1;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            lost <= signal_const_5;
        else
            lost <= signal_wire;
    end
    assign signal_const_15 = 24'b000000000000000000000000;
    assign signal_cat_47 = { signal_const_15,
                             lost };
    assign signal_cat_48 = { signal_cat_51,
                             host_fifo_lost };
    assign signal_cat_49 = { signal_cat_52,
                             signal_cat_48 };
    assign signal_cat_50 = { signal_cat_53,
                             signal_cat_49 };
    assign signal_const_16 = 12'b000100011001;
    assign signal_eq_10 = signal_wire_44 == signal_const_16;
    assign host_fifo_lost = signal_wire_45 & signal_eq_10;
    assign signal_cat_51 = { host_fifo_lost,
                             host_fifo_lost };
    assign signal_cat_52 = { signal_cat_51,
                             signal_cat_51 };
    assign signal_cat_53 = { signal_cat_52,
                             signal_cat_52 };
    assign signal_cat_54 = { signal_cat_53,
                             signal_cat_53 };
    assign signal_cat_55 = { signal_cat_54,
                             signal_cat_50 };
    assign signal_cat_56 = { signal_cat_55,
                             host_fifo_lost };
    assign signal_and_31 = signal_cat_56 & signal_cat_47;
    assign signal_or_2 = signal_and_31 | signal_and_5;
    assign signal_or_3 = signal_or_2 | signal_or;
    assign signal_not_1 = ~ signal_select_89;
    assign signal_not_2 = ~ signal_select_88;
    assign signal_not_3 = ~ signal_select_87;
    assign signal_not_4 = ~ signal_select_86;
    assign signal_not_5 = ~ signal_select_85;
    assign signal_not_6 = ~ signal_select_84;
    assign signal_not_7 = ~ signal_select_83;
    assign signal_not_8 = ~ signal_select_82;
    assign signal_select_66 = signal_inst_15[17:17];
    assign signal_not_9 = ~ signal_select_66;
    assign signal_select_67 = signal_inst_14[17:17];
    assign signal_not_10 = ~ signal_select_67;
    assign signal_select_68 = signal_inst_13[17:17];
    assign signal_not_11 = ~ signal_select_68;
    assign signal_select_69 = signal_inst_12[17:17];
    assign signal_not_12 = ~ signal_select_69;
    assign signal_select_70 = signal_inst_11[17:17];
    assign signal_not_13 = ~ signal_select_70;
    assign signal_select_71 = signal_inst_10[17:17];
    assign signal_not_14 = ~ signal_select_71;
    assign signal_select_72 = signal_inst_9[17:17];
    assign signal_not_15 = ~ signal_select_72;
    assign signal_select_73 = signal_inst_8[17:17];
    assign signal_not_16 = ~ signal_select_73;
    assign signal_cat_57 = { signal_not_16,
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
                             signal_not_2,
                             signal_not_1 };
    assign signal_const_17 = 16'b0000000000000000;
    assign signal_cat_58 = { signal_const_17,
                             signal_cat_57 };
    assign signal_cat_59 = { signal_cat_62,
                             host_fifo_status };
    assign signal_cat_60 = { signal_cat_63,
                             signal_cat_59 };
    assign signal_cat_61 = { signal_cat_64,
                             signal_cat_60 };
    assign signal_const_18 = 12'b000100011000;
    assign signal_eq_11 = signal_wire_44 == signal_const_18;
    assign host_fifo_status = signal_wire_45 & signal_eq_11;
    assign signal_cat_62 = { host_fifo_status,
                             host_fifo_status };
    assign signal_cat_63 = { signal_cat_62,
                             signal_cat_62 };
    assign signal_cat_64 = { signal_cat_63,
                             signal_cat_63 };
    assign signal_cat_65 = { signal_cat_64,
                             signal_cat_64 };
    assign signal_cat_66 = { signal_cat_65,
                             signal_cat_61 };
    assign signal_cat_67 = { signal_cat_66,
                             host_fifo_status };
    assign signal_and_32 = signal_cat_67 & signal_cat_58;
    assign signal_select_74 = signal_inst[15:0];
    assign signal_select_75 = signal_inst_1[15:0];
    assign signal_select_76 = signal_inst_2[15:0];
    assign signal_select_77 = signal_inst_3[15:0];
    assign signal_select_78 = signal_inst_4[15:0];
    assign signal_select_79 = signal_inst_5[15:0];
    assign signal_select_80 = signal_inst_6[15:0];
    assign signal_select_81 = signal_inst_7[15:0];
    always @* begin
        case (signal_select_425)
        0:
            signal_mux_5 <= signal_select_81;
        1:
            signal_mux_5 <= signal_select_80;
        2:
            signal_mux_5 <= signal_select_79;
        3:
            signal_mux_5 <= signal_select_78;
        4:
            signal_mux_5 <= signal_select_77;
        5:
            signal_mux_5 <= signal_select_76;
        6:
            signal_mux_5 <= signal_select_75;
        default:
            signal_mux_5 <= signal_select_74;
        endcase
    end
    assign vdd = 1'b1;
    assign signal_cat_68 = { vdd,
                             signal_mux_5 };
    assign signal_const_19 = 15'b000000000000000;
    assign signal_cat_69 = { signal_const_19,
                             signal_cat_68 };
    assign signal_cat_70 = { signal_cat_73,
                             signal_and_33 };
    assign signal_cat_71 = { signal_cat_74,
                             signal_cat_70 };
    assign signal_cat_72 = { signal_cat_75,
                             signal_cat_71 };
    assign signal_select_82 = signal_inst[16:16];
    assign signal_select_83 = signal_inst_1[16:16];
    assign signal_select_84 = signal_inst_2[16:16];
    assign signal_select_85 = signal_inst_3[16:16];
    assign signal_select_86 = signal_inst_4[16:16];
    assign signal_select_87 = signal_inst_5[16:16];
    assign signal_select_88 = signal_inst_6[16:16];
    assign signal_select_89 = signal_inst_7[16:16];
    always @* begin
        case (signal_select_425)
        0:
            signal_mux_6 <= signal_select_89;
        1:
            signal_mux_6 <= signal_select_88;
        2:
            signal_mux_6 <= signal_select_87;
        3:
            signal_mux_6 <= signal_select_86;
        4:
            signal_mux_6 <= signal_select_85;
        5:
            signal_mux_6 <= signal_select_84;
        6:
            signal_mux_6 <= signal_select_83;
        default:
            signal_mux_6 <= signal_select_82;
        endcase
    end
    assign signal_not_17 = ~ signal_mux_6;
    assign signal_and_33 = host_fifo & signal_not_17;
    assign signal_cat_73 = { signal_and_33,
                             signal_and_33 };
    assign signal_cat_74 = { signal_cat_73,
                             signal_cat_73 };
    assign signal_cat_75 = { signal_cat_74,
                             signal_cat_74 };
    assign signal_cat_76 = { signal_cat_75,
                             signal_cat_75 };
    assign signal_cat_77 = { signal_cat_76,
                             signal_cat_72 };
    assign signal_cat_78 = { signal_cat_77,
                             signal_and_33 };
    assign signal_and_34 = signal_cat_78 & signal_cat_69;
    assign signal_or_4 = signal_and_34 | signal_and_32;
    assign signal_select_90 = signal_inst_16[112:112];
    assign signal_cat_79 = { signal_select_410,
                             signal_select_400,
                             signal_select_379,
                             signal_select_267,
                             signal_select_391,
                             signal_select_90,
                             signal_select_371 };
    assign signal_select_91 = signal_inst_17[112:112];
    assign signal_cat_80 = { signal_select_413,
                             signal_select_401,
                             signal_select_380,
                             signal_select_268,
                             signal_select_392,
                             signal_select_91,
                             signal_select_372 };
    assign signal_select_92 = signal_inst_18[112:112];
    assign signal_cat_81 = { signal_select_416,
                             signal_select_402,
                             signal_select_381,
                             signal_select_269,
                             signal_select_393,
                             signal_select_92,
                             signal_select_373 };
    assign signal_select_93 = signal_inst_19[112:112];
    assign signal_cat_82 = { signal_select_419,
                             signal_select_403,
                             signal_select_382,
                             signal_select_270,
                             signal_select_394,
                             signal_select_93,
                             signal_select_374 };
    assign signal_select_94 = signal_inst_20[112:112];
    assign signal_cat_83 = { signal_select_422,
                             signal_select_404,
                             signal_select_383,
                             signal_select_271,
                             signal_select_395,
                             signal_select_94,
                             signal_select_375 };
    assign signal_select_95 = signal_inst_27[112:112];
    assign signal_cat_84 = { signal_select_486,
                             signal_select_405,
                             signal_select_384,
                             signal_select_272,
                             signal_select_396,
                             signal_select_95,
                             signal_select_376 };
    assign signal_select_96 = signal_inst_29[112:112];
    assign signal_cat_85 = { signal_select_490,
                             signal_select_406,
                             signal_select_385,
                             signal_select_273,
                             signal_select_397,
                             signal_select_96,
                             signal_select_377 };
    assign signal_select_97 = signal_inst_32[112:112];
    assign signal_cat_86 = { signal_select_491,
                             signal_select_407,
                             signal_select_386,
                             signal_select_274,
                             signal_select_398,
                             signal_select_97,
                             signal_select_378 };
    always @* begin
        case (signal_select_425)
        0:
            signal_mux_7 <= signal_cat_86;
        1:
            signal_mux_7 <= signal_cat_85;
        2:
            signal_mux_7 <= signal_cat_84;
        3:
            signal_mux_7 <= signal_cat_83;
        4:
            signal_mux_7 <= signal_cat_82;
        5:
            signal_mux_7 <= signal_cat_81;
        6:
            signal_mux_7 <= signal_cat_80;
        default:
            signal_mux_7 <= signal_cat_79;
        endcase
    end
    assign signal_cat_87 = { signal_const_17,
                             signal_mux_7 };
    assign signal_cat_88 = { signal_cat_91,
                             host_thread_ctrl };
    assign signal_cat_89 = { signal_cat_92,
                             signal_cat_88 };
    assign signal_cat_90 = { signal_cat_93,
                             signal_cat_89 };
    assign signal_cat_91 = { host_thread_ctrl,
                             host_thread_ctrl };
    assign signal_cat_92 = { signal_cat_91,
                             signal_cat_91 };
    assign signal_cat_93 = { signal_cat_92,
                             signal_cat_92 };
    assign signal_cat_94 = { signal_cat_93,
                             signal_cat_93 };
    assign signal_cat_95 = { signal_cat_94,
                             signal_cat_90 };
    assign signal_cat_96 = { signal_cat_95,
                             host_thread_ctrl };
    assign signal_and_35 = signal_cat_96 & signal_cat_87;
    assign signal_cat_97 = { signal_const_17,
                             cfg_rdata };
    assign signal_cat_98 = { signal_cat_101,
                             host_cfg };
    assign signal_cat_99 = { signal_cat_102,
                             signal_cat_98 };
    assign signal_cat_100 = { signal_cat_103,
                              signal_cat_99 };
    assign signal_cat_101 = { host_cfg,
                              host_cfg };
    assign signal_cat_102 = { signal_cat_101,
                              signal_cat_101 };
    assign signal_cat_103 = { signal_cat_102,
                              signal_cat_102 };
    assign signal_cat_104 = { signal_cat_103,
                              signal_cat_103 };
    assign signal_cat_105 = { signal_cat_104,
                              signal_cat_100 };
    assign signal_cat_106 = { signal_cat_105,
                              host_cfg };
    assign signal_and_36 = signal_cat_106 & signal_cat_97;
    assign signal_or_5 = signal_and_36 | signal_and_35;
    assign signal_or_6 = signal_or_5 | signal_or_4;
    assign signal_or_7 = signal_or_6 | signal_or_3;
    assign signal_not_18 = ~ signal_wire_43;
    assign signal_and_37 = signal_wire_45 & signal_not_18;
    assign signal_mux_8 = signal_and_37 ? signal_or_7 : signal_const;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            rdata <= signal_const;
        else
            rdata <= signal_mux_8;
    end
    assign signal_const_23 = 1'b0;
    assign signal_not_19 = ~ signal_wire_43;
    assign signal_and_38 = host_program & signal_not_19;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            read_program <= signal_const_23;
        else
            read_program <= signal_and_38;
    end
    assign signal_mux_9 = read_program ? signal_wire_12 : rdata;
    assign signal_const_26 = 8'b00100011;
    assign signal_eq_12 = cfg_addr == signal_const_26;
    assign signal_and_39 = cfg_write & signal_eq_12;
    assign signal_mux_10 = signal_and_39 ? cfg_wdata : signal_const_17;
    assign signal_not_20 = ~ signal_mux_10;
    assign signal_const_28 = 8'b00100010;
    assign signal_eq_13 = cfg_addr == signal_const_28;
    assign signal_and_40 = cfg_write & signal_eq_13;
    assign signal_mux_11 = signal_and_40 ? cfg_wdata : signal_const_17;
    assign signal_mux_12 = signal_select_528 ? signal_select_250 : signal_wire_1;
    assign signal_and_41 = signal_mux_12 & signal_mux_13;
    assign signal_mux_13 = signal_select_528 ? signal_select_242 : signal_wire_2;
    assign signal_not_21 = ~ signal_mux_13;
    assign signal_and_42 = signal_mux_34 & signal_not_21;
    assign signal_or_8 = signal_and_42 | signal_and_41;
    assign signal_mux_14 = signal_select_194 ? signal_select_249 : signal_wire_1;
    assign signal_and_43 = signal_mux_14 & signal_mux_15;
    assign signal_mux_15 = signal_select_194 ? signal_select_241 : signal_wire_2;
    assign signal_not_22 = ~ signal_mux_15;
    assign signal_and_44 = signal_mux_33 & signal_not_22;
    assign signal_or_9 = signal_and_44 | signal_and_43;
    assign signal_mux_16 = signal_select_192 ? signal_select_248 : signal_wire_1;
    assign signal_and_45 = signal_mux_16 & signal_mux_17;
    assign signal_mux_17 = signal_select_192 ? signal_select_240 : signal_wire_2;
    assign signal_not_23 = ~ signal_mux_17;
    assign signal_and_46 = signal_mux_32 & signal_not_23;
    assign signal_or_10 = signal_and_46 | signal_and_45;
    assign signal_mux_18 = signal_select_191 ? signal_select_247 : signal_wire_1;
    assign signal_and_47 = signal_mux_18 & signal_mux_19;
    assign signal_mux_19 = signal_select_191 ? signal_select_239 : signal_wire_2;
    assign signal_not_24 = ~ signal_mux_19;
    assign signal_and_48 = signal_mux_31 & signal_not_24;
    assign signal_or_11 = signal_and_48 | signal_and_47;
    assign signal_mux_20 = signal_select_190 ? signal_select_246 : signal_wire_1;
    assign signal_and_49 = signal_mux_20 & signal_mux_21;
    assign signal_mux_21 = signal_select_190 ? signal_select_238 : signal_wire_2;
    assign signal_not_25 = ~ signal_mux_21;
    assign signal_and_50 = signal_mux_30 & signal_not_25;
    assign signal_or_12 = signal_and_50 | signal_and_49;
    assign signal_mux_22 = signal_select_189 ? signal_select_245 : signal_wire_1;
    assign signal_and_51 = signal_mux_22 & signal_mux_23;
    assign signal_mux_23 = signal_select_189 ? signal_select_237 : signal_wire_2;
    assign signal_not_26 = ~ signal_mux_23;
    assign signal_and_52 = signal_mux_29 & signal_not_26;
    assign signal_or_13 = signal_and_52 | signal_and_51;
    assign signal_mux_24 = signal_select_188 ? signal_select_244 : signal_wire_1;
    assign signal_and_53 = signal_mux_24 & signal_mux_25;
    assign signal_mux_25 = signal_select_188 ? signal_select_236 : signal_wire_2;
    assign signal_not_27 = ~ signal_mux_25;
    assign signal_and_54 = signal_mux_28 & signal_not_27;
    assign signal_or_14 = signal_and_54 | signal_and_53;
    assign signal_select_98 = signal_inst_30[220:205];
    assign signal_wire_1 = signal_select_98;
    assign signal_mux_26 = signal_select_187 ? signal_select_243 : signal_wire_1;
    assign signal_and_55 = signal_mux_26 & signal_mux_27;
    assign signal_select_99 = signal_inst_30[236:221];
    assign signal_wire_2 = signal_select_99;
    assign signal_mux_27 = signal_select_187 ? signal_select_235 : signal_wire_2;
    assign signal_not_28 = ~ signal_mux_27;
    assign signal_and_56 = signal_wire_53 & signal_not_28;
    assign signal_or_15 = signal_and_56 | signal_and_55;
    assign signal_mux_28 = signal_or_75 ? signal_or_15 : signal_wire_53;
    assign signal_mux_29 = signal_or_76 ? signal_or_14 : signal_mux_28;
    assign signal_mux_30 = signal_or_77 ? signal_or_13 : signal_mux_29;
    assign signal_mux_31 = signal_or_78 ? signal_or_12 : signal_mux_30;
    assign signal_mux_32 = signal_or_79 ? signal_or_11 : signal_mux_31;
    assign signal_mux_33 = signal_or_80 ? signal_or_10 : signal_mux_32;
    assign signal_mux_34 = signal_or_81 ? signal_or_9 : signal_mux_33;
    assign signal_eq_14 = ex_thread == signal_const_6;
    assign signal_and_57 = ex_run & signal_eq_14;
    assign signal_and_58 = signal_and_57 & signal_wire_10;
    assign signal_select_100 = signal_wire_46[9:0];
    assign signal_select_101 = signal_wire_46[15:15];
    assign signal_eq_15 = signal_select_425 == signal_const_6;
    assign signal_and_59 = signal_and_381 & signal_eq_15;
    assign signal_eq_16 = ex_thread == signal_const_6;
    assign signal_and_60 = ex_run & signal_eq_16;
    assign signal_cat_107 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_select_102 = cfg_addr[1:0];
    assign signal_eq_17 = signal_select_481 == signal_const_13;
    assign signal_and_61 = cfg_write & signal_lt;
    assign signal_and_62 = signal_and_61 & signal_eq_17;
    assign signal_eq_18 = signal_mux_35 == signal_const_6;
    assign signal_and_63 = signal_or_75 & signal_mux_37;
    assign signal_and_64 = signal_and_63 & signal_mux_36;
    assign signal_and_65 = signal_and_64 & signal_eq_18;
    assign signal_eq_19 = signal_mux_38 == signal_const_6;
    assign signal_and_66 = signal_or_76 & signal_mux_40;
    assign signal_and_67 = signal_and_66 & signal_mux_39;
    assign signal_and_68 = signal_and_67 & signal_eq_19;
    assign signal_eq_20 = signal_mux_41 == signal_const_6;
    assign signal_and_69 = signal_or_77 & signal_mux_43;
    assign signal_and_70 = signal_and_69 & signal_mux_42;
    assign signal_and_71 = signal_and_70 & signal_eq_20;
    assign signal_eq_21 = signal_mux_44 == signal_const_6;
    assign signal_and_72 = signal_or_78 & signal_mux_46;
    assign signal_and_73 = signal_and_72 & signal_mux_45;
    assign signal_and_74 = signal_and_73 & signal_eq_21;
    assign signal_eq_22 = signal_mux_47 == signal_const_6;
    assign signal_and_75 = signal_or_79 & signal_mux_49;
    assign signal_and_76 = signal_and_75 & signal_mux_48;
    assign signal_and_77 = signal_and_76 & signal_eq_22;
    assign signal_eq_23 = signal_mux_50 == signal_const_6;
    assign signal_and_78 = signal_or_80 & signal_mux_52;
    assign signal_and_79 = signal_and_78 & signal_mux_51;
    assign signal_and_80 = signal_and_79 & signal_eq_23;
    assign signal_eq_24 = signal_mux_53 == signal_const_6;
    assign signal_and_81 = signal_or_81 & signal_mux_55;
    assign signal_and_82 = signal_and_81 & signal_mux_54;
    assign signal_and_83 = signal_and_82 & signal_eq_24;
    assign signal_eq_25 = signal_mux_56 == signal_const_6;
    assign signal_and_84 = signal_or_90 & signal_mux_122;
    assign signal_and_85 = signal_and_84 & signal_mux_57;
    assign signal_and_86 = signal_and_85 & signal_eq_25;
    assign signal_or_16 = signal_and_86 | signal_and_83;
    assign signal_or_17 = signal_or_16 | signal_and_80;
    assign signal_or_18 = signal_or_17 | signal_and_77;
    assign signal_or_19 = signal_or_18 | signal_and_74;
    assign signal_or_20 = signal_or_19 | signal_and_71;
    assign signal_or_21 = signal_or_20 | signal_and_68;
    assign signal_or_22 = signal_or_21 | signal_and_65;
    assign signal_eq_26 = signal_mux_35 == signal_const_7;
    assign signal_and_87 = signal_or_75 & signal_mux_37;
    assign signal_and_88 = signal_and_87 & signal_mux_36;
    assign signal_and_89 = signal_and_88 & signal_eq_26;
    assign signal_eq_27 = signal_mux_38 == signal_const_7;
    assign signal_and_90 = signal_or_76 & signal_mux_40;
    assign signal_and_91 = signal_and_90 & signal_mux_39;
    assign signal_and_92 = signal_and_91 & signal_eq_27;
    assign signal_eq_28 = signal_mux_41 == signal_const_7;
    assign signal_and_93 = signal_or_77 & signal_mux_43;
    assign signal_and_94 = signal_and_93 & signal_mux_42;
    assign signal_and_95 = signal_and_94 & signal_eq_28;
    assign signal_eq_29 = signal_mux_44 == signal_const_7;
    assign signal_and_96 = signal_or_78 & signal_mux_46;
    assign signal_and_97 = signal_and_96 & signal_mux_45;
    assign signal_and_98 = signal_and_97 & signal_eq_29;
    assign signal_eq_30 = signal_mux_47 == signal_const_7;
    assign signal_and_99 = signal_or_79 & signal_mux_49;
    assign signal_and_100 = signal_and_99 & signal_mux_48;
    assign signal_and_101 = signal_and_100 & signal_eq_30;
    assign signal_eq_31 = signal_mux_50 == signal_const_7;
    assign signal_and_102 = signal_or_80 & signal_mux_52;
    assign signal_and_103 = signal_and_102 & signal_mux_51;
    assign signal_and_104 = signal_and_103 & signal_eq_31;
    assign signal_eq_32 = signal_mux_53 == signal_const_7;
    assign signal_and_105 = signal_or_81 & signal_mux_55;
    assign signal_and_106 = signal_and_105 & signal_mux_54;
    assign signal_and_107 = signal_and_106 & signal_eq_32;
    assign signal_eq_33 = signal_mux_56 == signal_const_7;
    assign signal_and_108 = signal_or_90 & signal_mux_122;
    assign signal_and_109 = signal_and_108 & signal_mux_57;
    assign signal_and_110 = signal_and_109 & signal_eq_33;
    assign signal_or_23 = signal_and_110 | signal_and_107;
    assign signal_or_24 = signal_or_23 | signal_and_104;
    assign signal_or_25 = signal_or_24 | signal_and_101;
    assign signal_or_26 = signal_or_25 | signal_and_98;
    assign signal_or_27 = signal_or_26 | signal_and_95;
    assign signal_or_28 = signal_or_27 | signal_and_92;
    assign signal_or_29 = signal_or_28 | signal_and_89;
    assign signal_eq_34 = signal_mux_35 == signal_const_8;
    assign signal_and_111 = signal_or_75 & signal_mux_37;
    assign signal_and_112 = signal_and_111 & signal_mux_36;
    assign signal_and_113 = signal_and_112 & signal_eq_34;
    assign signal_eq_35 = signal_mux_38 == signal_const_8;
    assign signal_and_114 = signal_or_76 & signal_mux_40;
    assign signal_and_115 = signal_and_114 & signal_mux_39;
    assign signal_and_116 = signal_and_115 & signal_eq_35;
    assign signal_eq_36 = signal_mux_41 == signal_const_8;
    assign signal_and_117 = signal_or_77 & signal_mux_43;
    assign signal_and_118 = signal_and_117 & signal_mux_42;
    assign signal_and_119 = signal_and_118 & signal_eq_36;
    assign signal_eq_37 = signal_mux_44 == signal_const_8;
    assign signal_and_120 = signal_or_78 & signal_mux_46;
    assign signal_and_121 = signal_and_120 & signal_mux_45;
    assign signal_and_122 = signal_and_121 & signal_eq_37;
    assign signal_eq_38 = signal_mux_47 == signal_const_8;
    assign signal_and_123 = signal_or_79 & signal_mux_49;
    assign signal_and_124 = signal_and_123 & signal_mux_48;
    assign signal_and_125 = signal_and_124 & signal_eq_38;
    assign signal_eq_39 = signal_mux_50 == signal_const_8;
    assign signal_and_126 = signal_or_80 & signal_mux_52;
    assign signal_and_127 = signal_and_126 & signal_mux_51;
    assign signal_and_128 = signal_and_127 & signal_eq_39;
    assign signal_eq_40 = signal_mux_53 == signal_const_8;
    assign signal_and_129 = signal_or_81 & signal_mux_55;
    assign signal_and_130 = signal_and_129 & signal_mux_54;
    assign signal_and_131 = signal_and_130 & signal_eq_40;
    assign signal_eq_41 = signal_mux_56 == signal_const_8;
    assign signal_and_132 = signal_or_90 & signal_mux_122;
    assign signal_and_133 = signal_and_132 & signal_mux_57;
    assign signal_and_134 = signal_and_133 & signal_eq_41;
    assign signal_or_30 = signal_and_134 | signal_and_131;
    assign signal_or_31 = signal_or_30 | signal_and_128;
    assign signal_or_32 = signal_or_31 | signal_and_125;
    assign signal_or_33 = signal_or_32 | signal_and_122;
    assign signal_or_34 = signal_or_33 | signal_and_119;
    assign signal_or_35 = signal_or_34 | signal_and_116;
    assign signal_or_36 = signal_or_35 | signal_and_113;
    assign signal_eq_42 = signal_mux_35 == signal_const_9;
    assign signal_and_135 = signal_or_75 & signal_mux_37;
    assign signal_and_136 = signal_and_135 & signal_mux_36;
    assign signal_and_137 = signal_and_136 & signal_eq_42;
    assign signal_eq_43 = signal_mux_38 == signal_const_9;
    assign signal_and_138 = signal_or_76 & signal_mux_40;
    assign signal_and_139 = signal_and_138 & signal_mux_39;
    assign signal_and_140 = signal_and_139 & signal_eq_43;
    assign signal_eq_44 = signal_mux_41 == signal_const_9;
    assign signal_and_141 = signal_or_77 & signal_mux_43;
    assign signal_and_142 = signal_and_141 & signal_mux_42;
    assign signal_and_143 = signal_and_142 & signal_eq_44;
    assign signal_eq_45 = signal_mux_44 == signal_const_9;
    assign signal_and_144 = signal_or_78 & signal_mux_46;
    assign signal_and_145 = signal_and_144 & signal_mux_45;
    assign signal_and_146 = signal_and_145 & signal_eq_45;
    assign signal_eq_46 = signal_mux_47 == signal_const_9;
    assign signal_and_147 = signal_or_79 & signal_mux_49;
    assign signal_and_148 = signal_and_147 & signal_mux_48;
    assign signal_and_149 = signal_and_148 & signal_eq_46;
    assign signal_eq_47 = signal_mux_50 == signal_const_9;
    assign signal_and_150 = signal_or_80 & signal_mux_52;
    assign signal_and_151 = signal_and_150 & signal_mux_51;
    assign signal_and_152 = signal_and_151 & signal_eq_47;
    assign signal_eq_48 = signal_mux_53 == signal_const_9;
    assign signal_and_153 = signal_or_81 & signal_mux_55;
    assign signal_and_154 = signal_and_153 & signal_mux_54;
    assign signal_and_155 = signal_and_154 & signal_eq_48;
    assign signal_eq_49 = signal_mux_56 == signal_const_9;
    assign signal_and_156 = signal_or_90 & signal_mux_122;
    assign signal_and_157 = signal_and_156 & signal_mux_57;
    assign signal_and_158 = signal_and_157 & signal_eq_49;
    assign signal_or_37 = signal_and_158 | signal_and_155;
    assign signal_or_38 = signal_or_37 | signal_and_152;
    assign signal_or_39 = signal_or_38 | signal_and_149;
    assign signal_or_40 = signal_or_39 | signal_and_146;
    assign signal_or_41 = signal_or_40 | signal_and_143;
    assign signal_or_42 = signal_or_41 | signal_and_140;
    assign signal_or_43 = signal_or_42 | signal_and_137;
    assign signal_eq_50 = signal_mux_35 == signal_const_10;
    assign signal_and_159 = signal_or_75 & signal_mux_37;
    assign signal_and_160 = signal_and_159 & signal_mux_36;
    assign signal_and_161 = signal_and_160 & signal_eq_50;
    assign signal_eq_51 = signal_mux_38 == signal_const_10;
    assign signal_and_162 = signal_or_76 & signal_mux_40;
    assign signal_and_163 = signal_and_162 & signal_mux_39;
    assign signal_and_164 = signal_and_163 & signal_eq_51;
    assign signal_eq_52 = signal_mux_41 == signal_const_10;
    assign signal_and_165 = signal_or_77 & signal_mux_43;
    assign signal_and_166 = signal_and_165 & signal_mux_42;
    assign signal_and_167 = signal_and_166 & signal_eq_52;
    assign signal_eq_53 = signal_mux_44 == signal_const_10;
    assign signal_and_168 = signal_or_78 & signal_mux_46;
    assign signal_and_169 = signal_and_168 & signal_mux_45;
    assign signal_and_170 = signal_and_169 & signal_eq_53;
    assign signal_eq_54 = signal_mux_47 == signal_const_10;
    assign signal_and_171 = signal_or_79 & signal_mux_49;
    assign signal_and_172 = signal_and_171 & signal_mux_48;
    assign signal_and_173 = signal_and_172 & signal_eq_54;
    assign signal_eq_55 = signal_mux_50 == signal_const_10;
    assign signal_and_174 = signal_or_80 & signal_mux_52;
    assign signal_and_175 = signal_and_174 & signal_mux_51;
    assign signal_and_176 = signal_and_175 & signal_eq_55;
    assign signal_eq_56 = signal_mux_53 == signal_const_10;
    assign signal_and_177 = signal_or_81 & signal_mux_55;
    assign signal_and_178 = signal_and_177 & signal_mux_54;
    assign signal_and_179 = signal_and_178 & signal_eq_56;
    assign signal_eq_57 = signal_mux_56 == signal_const_10;
    assign signal_and_180 = signal_or_90 & signal_mux_122;
    assign signal_and_181 = signal_and_180 & signal_mux_57;
    assign signal_and_182 = signal_and_181 & signal_eq_57;
    assign signal_or_44 = signal_and_182 | signal_and_179;
    assign signal_or_45 = signal_or_44 | signal_and_176;
    assign signal_or_46 = signal_or_45 | signal_and_173;
    assign signal_or_47 = signal_or_46 | signal_and_170;
    assign signal_or_48 = signal_or_47 | signal_and_167;
    assign signal_or_49 = signal_or_48 | signal_and_164;
    assign signal_or_50 = signal_or_49 | signal_and_161;
    assign signal_eq_58 = signal_mux_35 == signal_const_11;
    assign signal_and_183 = signal_or_75 & signal_mux_37;
    assign signal_and_184 = signal_and_183 & signal_mux_36;
    assign signal_and_185 = signal_and_184 & signal_eq_58;
    assign signal_eq_59 = signal_mux_38 == signal_const_11;
    assign signal_and_186 = signal_or_76 & signal_mux_40;
    assign signal_and_187 = signal_and_186 & signal_mux_39;
    assign signal_and_188 = signal_and_187 & signal_eq_59;
    assign signal_eq_60 = signal_mux_41 == signal_const_11;
    assign signal_and_189 = signal_or_77 & signal_mux_43;
    assign signal_and_190 = signal_and_189 & signal_mux_42;
    assign signal_and_191 = signal_and_190 & signal_eq_60;
    assign signal_eq_61 = signal_mux_44 == signal_const_11;
    assign signal_and_192 = signal_or_78 & signal_mux_46;
    assign signal_and_193 = signal_and_192 & signal_mux_45;
    assign signal_and_194 = signal_and_193 & signal_eq_61;
    assign signal_eq_62 = signal_mux_47 == signal_const_11;
    assign signal_and_195 = signal_or_79 & signal_mux_49;
    assign signal_and_196 = signal_and_195 & signal_mux_48;
    assign signal_and_197 = signal_and_196 & signal_eq_62;
    assign signal_eq_63 = signal_mux_50 == signal_const_11;
    assign signal_and_198 = signal_or_80 & signal_mux_52;
    assign signal_and_199 = signal_and_198 & signal_mux_51;
    assign signal_and_200 = signal_and_199 & signal_eq_63;
    assign signal_eq_64 = signal_mux_53 == signal_const_11;
    assign signal_and_201 = signal_or_81 & signal_mux_55;
    assign signal_and_202 = signal_and_201 & signal_mux_54;
    assign signal_and_203 = signal_and_202 & signal_eq_64;
    assign signal_eq_65 = signal_mux_56 == signal_const_11;
    assign signal_and_204 = signal_or_90 & signal_mux_122;
    assign signal_and_205 = signal_and_204 & signal_mux_57;
    assign signal_and_206 = signal_and_205 & signal_eq_65;
    assign signal_or_51 = signal_and_206 | signal_and_203;
    assign signal_or_52 = signal_or_51 | signal_and_200;
    assign signal_or_53 = signal_or_52 | signal_and_197;
    assign signal_or_54 = signal_or_53 | signal_and_194;
    assign signal_or_55 = signal_or_54 | signal_and_191;
    assign signal_or_56 = signal_or_55 | signal_and_188;
    assign signal_or_57 = signal_or_56 | signal_and_185;
    assign signal_eq_66 = signal_mux_35 == signal_const_12;
    assign signal_and_207 = signal_or_75 & signal_mux_37;
    assign signal_and_208 = signal_and_207 & signal_mux_36;
    assign signal_and_209 = signal_and_208 & signal_eq_66;
    assign signal_eq_67 = signal_mux_38 == signal_const_12;
    assign signal_and_210 = signal_or_76 & signal_mux_40;
    assign signal_and_211 = signal_and_210 & signal_mux_39;
    assign signal_and_212 = signal_and_211 & signal_eq_67;
    assign signal_eq_68 = signal_mux_41 == signal_const_12;
    assign signal_and_213 = signal_or_77 & signal_mux_43;
    assign signal_and_214 = signal_and_213 & signal_mux_42;
    assign signal_and_215 = signal_and_214 & signal_eq_68;
    assign signal_eq_69 = signal_mux_44 == signal_const_12;
    assign signal_and_216 = signal_or_78 & signal_mux_46;
    assign signal_and_217 = signal_and_216 & signal_mux_45;
    assign signal_and_218 = signal_and_217 & signal_eq_69;
    assign signal_eq_70 = signal_mux_47 == signal_const_12;
    assign signal_and_219 = signal_or_79 & signal_mux_49;
    assign signal_and_220 = signal_and_219 & signal_mux_48;
    assign signal_and_221 = signal_and_220 & signal_eq_70;
    assign signal_eq_71 = signal_mux_50 == signal_const_12;
    assign signal_and_222 = signal_or_80 & signal_mux_52;
    assign signal_and_223 = signal_and_222 & signal_mux_51;
    assign signal_and_224 = signal_and_223 & signal_eq_71;
    assign signal_eq_72 = signal_mux_53 == signal_const_12;
    assign signal_and_225 = signal_or_81 & signal_mux_55;
    assign signal_and_226 = signal_and_225 & signal_mux_54;
    assign signal_and_227 = signal_and_226 & signal_eq_72;
    assign signal_eq_73 = signal_mux_56 == signal_const_12;
    assign signal_and_228 = signal_or_90 & signal_mux_122;
    assign signal_and_229 = signal_and_228 & signal_mux_57;
    assign signal_and_230 = signal_and_229 & signal_eq_73;
    assign signal_or_58 = signal_and_230 | signal_and_227;
    assign signal_or_59 = signal_or_58 | signal_and_224;
    assign signal_or_60 = signal_or_59 | signal_and_221;
    assign signal_or_61 = signal_or_60 | signal_and_218;
    assign signal_or_62 = signal_or_61 | signal_and_215;
    assign signal_or_63 = signal_or_62 | signal_and_212;
    assign signal_or_64 = signal_or_63 | signal_and_209;
    assign signal_mux_35 = signal_select_187 ? signal_select_203 : signal_wire_3;
    assign signal_eq_74 = signal_mux_35 == signal_const_13;
    assign signal_mux_36 = signal_select_187 ? signal_select_195 : signal_wire_4;
    assign signal_mux_37 = signal_select_187 ? signal_select_211 : signal_wire_48;
    assign signal_and_231 = signal_or_75 & signal_mux_37;
    assign signal_and_232 = signal_and_231 & signal_mux_36;
    assign signal_and_233 = signal_and_232 & signal_eq_74;
    assign signal_mux_38 = signal_select_188 ? signal_select_204 : signal_wire_3;
    assign signal_eq_75 = signal_mux_38 == signal_const_13;
    assign signal_mux_39 = signal_select_188 ? signal_select_196 : signal_wire_4;
    assign signal_mux_40 = signal_select_188 ? signal_select_212 : signal_wire_48;
    assign signal_and_234 = signal_or_76 & signal_mux_40;
    assign signal_and_235 = signal_and_234 & signal_mux_39;
    assign signal_and_236 = signal_and_235 & signal_eq_75;
    assign signal_mux_41 = signal_select_189 ? signal_select_205 : signal_wire_3;
    assign signal_eq_76 = signal_mux_41 == signal_const_13;
    assign signal_mux_42 = signal_select_189 ? signal_select_197 : signal_wire_4;
    assign signal_mux_43 = signal_select_189 ? signal_select_213 : signal_wire_48;
    assign signal_and_237 = signal_or_77 & signal_mux_43;
    assign signal_and_238 = signal_and_237 & signal_mux_42;
    assign signal_and_239 = signal_and_238 & signal_eq_76;
    assign signal_mux_44 = signal_select_190 ? signal_select_206 : signal_wire_3;
    assign signal_eq_77 = signal_mux_44 == signal_const_13;
    assign signal_mux_45 = signal_select_190 ? signal_select_198 : signal_wire_4;
    assign signal_mux_46 = signal_select_190 ? signal_select_214 : signal_wire_48;
    assign signal_and_240 = signal_or_78 & signal_mux_46;
    assign signal_and_241 = signal_and_240 & signal_mux_45;
    assign signal_and_242 = signal_and_241 & signal_eq_77;
    assign signal_mux_47 = signal_select_191 ? signal_select_207 : signal_wire_3;
    assign signal_eq_78 = signal_mux_47 == signal_const_13;
    assign signal_mux_48 = signal_select_191 ? signal_select_199 : signal_wire_4;
    assign signal_mux_49 = signal_select_191 ? signal_select_215 : signal_wire_48;
    assign signal_and_243 = signal_or_79 & signal_mux_49;
    assign signal_and_244 = signal_and_243 & signal_mux_48;
    assign signal_and_245 = signal_and_244 & signal_eq_78;
    assign signal_mux_50 = signal_select_192 ? signal_select_208 : signal_wire_3;
    assign signal_eq_79 = signal_mux_50 == signal_const_13;
    assign signal_mux_51 = signal_select_192 ? signal_select_200 : signal_wire_4;
    assign signal_mux_52 = signal_select_192 ? signal_select_216 : signal_wire_48;
    assign signal_and_246 = signal_or_80 & signal_mux_52;
    assign signal_and_247 = signal_and_246 & signal_mux_51;
    assign signal_and_248 = signal_and_247 & signal_eq_79;
    assign signal_mux_53 = signal_select_194 ? signal_select_209 : signal_wire_3;
    assign signal_eq_80 = signal_mux_53 == signal_const_13;
    assign signal_mux_54 = signal_select_194 ? signal_select_201 : signal_wire_4;
    assign signal_mux_55 = signal_select_194 ? signal_select_217 : signal_wire_48;
    assign signal_and_249 = signal_or_81 & signal_mux_55;
    assign signal_and_250 = signal_and_249 & signal_mux_54;
    assign signal_and_251 = signal_and_250 & signal_eq_80;
    assign signal_select_103 = signal_inst_30[256:254];
    assign signal_wire_3 = signal_select_103;
    assign signal_mux_56 = signal_select_528 ? signal_select_210 : signal_wire_3;
    assign signal_eq_81 = signal_mux_56 == signal_const_13;
    assign signal_select_104 = signal_inst_30[257:257];
    assign signal_wire_4 = signal_select_104;
    assign signal_mux_57 = signal_select_528 ? signal_select_202 : signal_wire_4;
    assign signal_not_29 = ~ signal_wire_43;
    assign signal_and_252 = host_fifo & signal_not_29;
    assign signal_and_253 = signal_and_252 & signal_eq_91;
    assign signal_eq_82 = ex_thread == signal_const_13;
    assign signal_and_254 = ex_run & signal_eq_82;
    assign signal_and_255 = signal_and_254 & signal_wire_6;
    word_fifo
        to_host_7
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_289),
          .push(signal_and_255),
          .push_data(signal_wire_5),
          .pop(signal_and_253),
          .head(signal_inst[15:0]),
          .empty(signal_inst[16:16]),
          .full(signal_inst[17:17]),
          .count(signal_inst[20:18]) );
    assign signal_select_105 = signal_inst[17:17];
    assign signal_not_30 = ~ signal_wire_43;
    assign signal_and_256 = host_fifo & signal_not_30;
    assign signal_and_257 = signal_and_256 & signal_eq_93;
    assign signal_eq_83 = ex_thread == signal_const_12;
    assign signal_and_258 = ex_run & signal_eq_83;
    assign signal_and_259 = signal_and_258 & signal_wire_6;
    word_fifo
        to_host_6
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_295),
          .push(signal_and_259),
          .push_data(signal_wire_5),
          .pop(signal_and_257),
          .head(signal_inst_1[15:0]),
          .empty(signal_inst_1[16:16]),
          .full(signal_inst_1[17:17]),
          .count(signal_inst_1[20:18]) );
    assign signal_select_106 = signal_inst_1[17:17];
    assign signal_not_31 = ~ signal_wire_43;
    assign signal_and_260 = host_fifo & signal_not_31;
    assign signal_and_261 = signal_and_260 & signal_eq_95;
    assign signal_eq_84 = ex_thread == signal_const_11;
    assign signal_and_262 = ex_run & signal_eq_84;
    assign signal_and_263 = signal_and_262 & signal_wire_6;
    word_fifo
        to_host_5
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_301),
          .push(signal_and_263),
          .push_data(signal_wire_5),
          .pop(signal_and_261),
          .head(signal_inst_2[15:0]),
          .empty(signal_inst_2[16:16]),
          .full(signal_inst_2[17:17]),
          .count(signal_inst_2[20:18]) );
    assign signal_select_107 = signal_inst_2[17:17];
    assign signal_not_32 = ~ signal_wire_43;
    assign signal_and_264 = host_fifo & signal_not_32;
    assign signal_and_265 = signal_and_264 & signal_eq_97;
    assign signal_eq_85 = ex_thread == signal_const_10;
    assign signal_and_266 = ex_run & signal_eq_85;
    assign signal_and_267 = signal_and_266 & signal_wire_6;
    word_fifo
        to_host_4
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_307),
          .push(signal_and_267),
          .push_data(signal_wire_5),
          .pop(signal_and_265),
          .head(signal_inst_3[15:0]),
          .empty(signal_inst_3[16:16]),
          .full(signal_inst_3[17:17]),
          .count(signal_inst_3[20:18]) );
    assign signal_select_108 = signal_inst_3[17:17];
    assign signal_not_33 = ~ signal_wire_43;
    assign signal_and_268 = host_fifo & signal_not_33;
    assign signal_and_269 = signal_and_268 & signal_eq_99;
    assign signal_eq_86 = ex_thread == signal_const_9;
    assign signal_and_270 = ex_run & signal_eq_86;
    assign signal_and_271 = signal_and_270 & signal_wire_6;
    word_fifo
        to_host_3
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_313),
          .push(signal_and_271),
          .push_data(signal_wire_5),
          .pop(signal_and_269),
          .head(signal_inst_4[15:0]),
          .empty(signal_inst_4[16:16]),
          .full(signal_inst_4[17:17]),
          .count(signal_inst_4[20:18]) );
    assign signal_select_109 = signal_inst_4[17:17];
    assign signal_not_34 = ~ signal_wire_43;
    assign signal_and_272 = host_fifo & signal_not_34;
    assign signal_and_273 = signal_and_272 & signal_eq_101;
    assign signal_eq_87 = ex_thread == signal_const_8;
    assign signal_and_274 = ex_run & signal_eq_87;
    assign signal_and_275 = signal_and_274 & signal_wire_6;
    word_fifo
        to_host_2
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_319),
          .push(signal_and_275),
          .push_data(signal_wire_5),
          .pop(signal_and_273),
          .head(signal_inst_5[15:0]),
          .empty(signal_inst_5[16:16]),
          .full(signal_inst_5[17:17]),
          .count(signal_inst_5[20:18]) );
    assign signal_select_110 = signal_inst_5[17:17];
    assign signal_not_35 = ~ signal_wire_43;
    assign signal_and_276 = host_fifo & signal_not_35;
    assign signal_and_277 = signal_and_276 & signal_eq_103;
    assign signal_eq_88 = ex_thread == signal_const_7;
    assign signal_and_278 = ex_run & signal_eq_88;
    assign signal_and_279 = signal_and_278 & signal_wire_6;
    word_fifo
        to_host_1
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_325),
          .push(signal_and_279),
          .push_data(signal_wire_5),
          .pop(signal_and_277),
          .head(signal_inst_6[15:0]),
          .empty(signal_inst_6[16:16]),
          .full(signal_inst_6[17:17]),
          .count(signal_inst_6[20:18]) );
    assign signal_select_111 = signal_inst_6[17:17];
    assign signal_not_36 = ~ signal_wire_43;
    assign signal_and_280 = host_fifo & signal_not_36;
    assign signal_and_281 = signal_and_280 & signal_eq_106;
    assign signal_select_112 = signal_inst_30[299:284];
    assign signal_wire_5 = signal_select_112;
    assign signal_select_113 = signal_inst_30[283:283];
    assign signal_wire_6 = signal_select_113;
    assign signal_eq_89 = ex_thread == signal_const_6;
    assign signal_and_282 = ex_run & signal_eq_89;
    assign signal_and_283 = signal_and_282 & signal_wire_6;
    word_fifo
        to_host_0
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_331),
          .push(signal_and_283),
          .push_data(signal_wire_5),
          .pop(signal_and_281),
          .head(signal_inst_7[15:0]),
          .empty(signal_inst_7[16:16]),
          .full(signal_inst_7[17:17]),
          .count(signal_inst_7[20:18]) );
    assign signal_select_114 = signal_inst_7[17:17];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_58 <= signal_select_114;
        1:
            signal_mux_58 <= signal_select_111;
        2:
            signal_mux_58 <= signal_select_110;
        3:
            signal_mux_58 <= signal_select_109;
        4:
            signal_mux_58 <= signal_select_108;
        5:
            signal_mux_58 <= signal_select_107;
        6:
            signal_mux_58 <= signal_select_106;
        default:
            signal_mux_58 <= signal_select_105;
        endcase
    end
    assign signal_select_115 = signal_inst_8[16:16];
    assign signal_select_116 = signal_inst_9[16:16];
    assign signal_select_117 = signal_inst_10[16:16];
    assign signal_select_118 = signal_inst_11[16:16];
    assign signal_select_119 = signal_inst_12[16:16];
    assign signal_select_120 = signal_inst_13[16:16];
    assign signal_select_121 = signal_inst_14[16:16];
    assign signal_select_122 = signal_inst_15[16:16];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_59 <= signal_select_122;
        1:
            signal_mux_59 <= signal_select_121;
        2:
            signal_mux_59 <= signal_select_120;
        3:
            signal_mux_59 <= signal_select_119;
        4:
            signal_mux_59 <= signal_select_118;
        5:
            signal_mux_59 <= signal_select_117;
        6:
            signal_mux_59 <= signal_select_116;
        default:
            signal_mux_59 <= signal_select_115;
        endcase
    end
    assign signal_eq_90 = ex_thread == signal_const_13;
    assign signal_and_284 = ex_run & signal_eq_90;
    assign signal_and_285 = signal_and_284 & signal_wire_7;
    assign signal_and_286 = host_fifo & signal_wire_43;
    assign signal_and_287 = signal_and_286 & signal_eq_91;
    assign signal_select_123 = signal_wire_46[14:14];
    assign signal_eq_91 = signal_select_425 == signal_const_13;
    assign signal_and_288 = signal_and_380 & signal_eq_91;
    assign signal_and_289 = signal_and_288 & signal_select_123;
    word_fifo
        to_thread_7
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_289),
          .push(signal_and_287),
          .push_data(signal_select_478),
          .pop(signal_and_285),
          .head(signal_inst_8[15:0]),
          .empty(signal_inst_8[16:16]),
          .full(signal_inst_8[17:17]),
          .count(signal_inst_8[20:18]) );
    assign signal_select_124 = signal_inst_8[15:0];
    assign signal_eq_92 = ex_thread == signal_const_12;
    assign signal_and_290 = ex_run & signal_eq_92;
    assign signal_and_291 = signal_and_290 & signal_wire_7;
    assign signal_and_292 = host_fifo & signal_wire_43;
    assign signal_and_293 = signal_and_292 & signal_eq_93;
    assign signal_select_125 = signal_wire_46[14:14];
    assign signal_eq_93 = signal_select_425 == signal_const_12;
    assign signal_and_294 = signal_and_380 & signal_eq_93;
    assign signal_and_295 = signal_and_294 & signal_select_125;
    word_fifo
        to_thread_6
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_295),
          .push(signal_and_293),
          .push_data(signal_select_478),
          .pop(signal_and_291),
          .head(signal_inst_9[15:0]),
          .empty(signal_inst_9[16:16]),
          .full(signal_inst_9[17:17]),
          .count(signal_inst_9[20:18]) );
    assign signal_select_126 = signal_inst_9[15:0];
    assign signal_eq_94 = ex_thread == signal_const_11;
    assign signal_and_296 = ex_run & signal_eq_94;
    assign signal_and_297 = signal_and_296 & signal_wire_7;
    assign signal_and_298 = host_fifo & signal_wire_43;
    assign signal_and_299 = signal_and_298 & signal_eq_95;
    assign signal_select_127 = signal_wire_46[14:14];
    assign signal_eq_95 = signal_select_425 == signal_const_11;
    assign signal_and_300 = signal_and_380 & signal_eq_95;
    assign signal_and_301 = signal_and_300 & signal_select_127;
    word_fifo
        to_thread_5
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_301),
          .push(signal_and_299),
          .push_data(signal_select_478),
          .pop(signal_and_297),
          .head(signal_inst_10[15:0]),
          .empty(signal_inst_10[16:16]),
          .full(signal_inst_10[17:17]),
          .count(signal_inst_10[20:18]) );
    assign signal_select_128 = signal_inst_10[15:0];
    assign signal_eq_96 = ex_thread == signal_const_10;
    assign signal_and_302 = ex_run & signal_eq_96;
    assign signal_and_303 = signal_and_302 & signal_wire_7;
    assign signal_and_304 = host_fifo & signal_wire_43;
    assign signal_and_305 = signal_and_304 & signal_eq_97;
    assign signal_select_129 = signal_wire_46[14:14];
    assign signal_eq_97 = signal_select_425 == signal_const_10;
    assign signal_and_306 = signal_and_380 & signal_eq_97;
    assign signal_and_307 = signal_and_306 & signal_select_129;
    word_fifo
        to_thread_4
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_307),
          .push(signal_and_305),
          .push_data(signal_select_478),
          .pop(signal_and_303),
          .head(signal_inst_11[15:0]),
          .empty(signal_inst_11[16:16]),
          .full(signal_inst_11[17:17]),
          .count(signal_inst_11[20:18]) );
    assign signal_select_130 = signal_inst_11[15:0];
    assign signal_eq_98 = ex_thread == signal_const_9;
    assign signal_and_308 = ex_run & signal_eq_98;
    assign signal_and_309 = signal_and_308 & signal_wire_7;
    assign signal_and_310 = host_fifo & signal_wire_43;
    assign signal_and_311 = signal_and_310 & signal_eq_99;
    assign signal_select_131 = signal_wire_46[14:14];
    assign signal_eq_99 = signal_select_425 == signal_const_9;
    assign signal_and_312 = signal_and_380 & signal_eq_99;
    assign signal_and_313 = signal_and_312 & signal_select_131;
    word_fifo
        to_thread_3
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_313),
          .push(signal_and_311),
          .push_data(signal_select_478),
          .pop(signal_and_309),
          .head(signal_inst_12[15:0]),
          .empty(signal_inst_12[16:16]),
          .full(signal_inst_12[17:17]),
          .count(signal_inst_12[20:18]) );
    assign signal_select_132 = signal_inst_12[15:0];
    assign signal_eq_100 = ex_thread == signal_const_8;
    assign signal_and_314 = ex_run & signal_eq_100;
    assign signal_and_315 = signal_and_314 & signal_wire_7;
    assign signal_and_316 = host_fifo & signal_wire_43;
    assign signal_and_317 = signal_and_316 & signal_eq_101;
    assign signal_select_133 = signal_wire_46[14:14];
    assign signal_eq_101 = signal_select_425 == signal_const_8;
    assign signal_and_318 = signal_and_380 & signal_eq_101;
    assign signal_and_319 = signal_and_318 & signal_select_133;
    word_fifo
        to_thread_2
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_319),
          .push(signal_and_317),
          .push_data(signal_select_478),
          .pop(signal_and_315),
          .head(signal_inst_13[15:0]),
          .empty(signal_inst_13[16:16]),
          .full(signal_inst_13[17:17]),
          .count(signal_inst_13[20:18]) );
    assign signal_select_134 = signal_inst_13[15:0];
    assign signal_eq_102 = ex_thread == signal_const_7;
    assign signal_and_320 = ex_run & signal_eq_102;
    assign signal_and_321 = signal_and_320 & signal_wire_7;
    assign signal_and_322 = host_fifo & signal_wire_43;
    assign signal_and_323 = signal_and_322 & signal_eq_103;
    assign signal_select_135 = signal_wire_46[14:14];
    assign signal_eq_103 = signal_select_425 == signal_const_7;
    assign signal_and_324 = signal_and_380 & signal_eq_103;
    assign signal_and_325 = signal_and_324 & signal_select_135;
    word_fifo
        to_thread_1
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_325),
          .push(signal_and_323),
          .push_data(signal_select_478),
          .pop(signal_and_321),
          .head(signal_inst_14[15:0]),
          .empty(signal_inst_14[16:16]),
          .full(signal_inst_14[17:17]),
          .count(signal_inst_14[20:18]) );
    assign signal_select_136 = signal_inst_14[15:0];
    assign signal_select_137 = signal_inst_30[300:300];
    assign signal_wire_7 = signal_select_137;
    assign signal_eq_104 = ex_thread == signal_const_6;
    assign signal_and_326 = ex_run & signal_eq_104;
    assign signal_and_327 = signal_and_326 & signal_wire_7;
    assign signal_const_120 = 9'b000100010;
    assign signal_select_138 = signal_wire_44[11:3];
    assign signal_eq_105 = signal_select_138 == signal_const_120;
    assign host_fifo = signal_wire_45 & signal_eq_105;
    assign signal_and_328 = host_fifo & signal_wire_43;
    assign signal_and_329 = signal_and_328 & signal_eq_106;
    assign signal_select_139 = signal_wire_46[14:14];
    assign signal_eq_106 = signal_select_425 == signal_const_6;
    assign signal_and_330 = signal_and_380 & signal_eq_106;
    assign signal_and_331 = signal_and_330 & signal_select_139;
    word_fifo
        to_thread_0
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .flush(signal_and_331),
          .push(signal_and_329),
          .push_data(signal_select_478),
          .pop(signal_and_327),
          .head(signal_inst_15[15:0]),
          .empty(signal_inst_15[16:16]),
          .full(signal_inst_15[17:17]),
          .count(signal_inst_15[20:18]) );
    assign signal_select_140 = signal_inst_15[15:0];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_60 <= signal_select_140;
        1:
            signal_mux_60 <= signal_select_136;
        2:
            signal_mux_60 <= signal_select_134;
        3:
            signal_mux_60 <= signal_select_132;
        4:
            signal_mux_60 <= signal_select_130;
        5:
            signal_mux_60 <= signal_select_128;
        6:
            signal_mux_60 <= signal_select_126;
        default:
            signal_mux_60 <= signal_select_124;
        endcase
    end
    assign signal_select_141 = signal_inst_16[409:409];
    assign signal_select_142 = signal_inst_17[409:409];
    assign signal_select_143 = signal_inst_18[409:409];
    assign signal_select_144 = signal_inst_19[409:409];
    assign signal_select_145 = signal_inst_20[409:409];
    assign signal_select_146 = signal_inst_27[409:409];
    assign signal_select_147 = signal_inst_29[409:409];
    assign signal_select_148 = signal_inst_32[409:409];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_61 <= signal_select_148;
        1:
            signal_mux_61 <= signal_select_147;
        2:
            signal_mux_61 <= signal_select_146;
        3:
            signal_mux_61 <= signal_select_145;
        4:
            signal_mux_61 <= signal_select_144;
        5:
            signal_mux_61 <= signal_select_143;
        6:
            signal_mux_61 <= signal_select_142;
        default:
            signal_mux_61 <= signal_select_141;
        endcase
    end
    assign signal_select_149 = signal_inst_31[81:66];
    assign signal_select_150 = signal_inst_31[49:34];
    assign signal_select_151 = signal_inst_31[33:18];
    assign signal_select_152 = signal_inst_31[17:2];
    assign signal_select_153 = signal_inst_28[81:66];
    assign signal_select_154 = signal_inst_28[49:34];
    assign signal_select_155 = signal_inst_28[33:18];
    assign signal_select_156 = signal_inst_28[17:2];
    assign signal_select_157 = signal_inst_26[81:66];
    assign signal_select_158 = signal_inst_26[49:34];
    assign signal_select_159 = signal_inst_26[33:18];
    assign signal_select_160 = signal_inst_26[17:2];
    assign signal_select_161 = signal_inst_25[81:66];
    assign signal_select_162 = signal_inst_25[49:34];
    assign signal_select_163 = signal_inst_25[33:18];
    assign signal_select_164 = signal_inst_25[17:2];
    assign signal_select_165 = signal_inst_24[81:66];
    assign signal_select_166 = signal_inst_24[49:34];
    assign signal_select_167 = signal_inst_24[33:18];
    assign signal_select_168 = signal_inst_24[17:2];
    assign signal_select_169 = signal_inst_23[81:66];
    assign signal_select_170 = signal_inst_23[49:34];
    assign signal_select_171 = signal_inst_23[33:18];
    assign signal_select_172 = signal_inst_23[17:2];
    assign signal_select_173 = signal_inst_22[81:66];
    assign signal_select_174 = signal_inst_22[49:34];
    assign signal_select_175 = signal_inst_22[33:18];
    assign signal_select_176 = signal_inst_22[17:2];
    assign signal_select_177 = signal_inst_21[81:66];
    assign signal_select_178 = signal_inst_21[49:34];
    assign signal_select_179 = signal_inst_21[33:18];
    assign signal_select_180 = signal_inst_21[17:2];
    assign signal_select_181 = cfg_addr[4:0];
    always @* begin
        case (signal_select_181)
        0:
            signal_mux_62 <= signal_select_180;
        1:
            signal_mux_62 <= signal_select_179;
        2:
            signal_mux_62 <= signal_select_178;
        3:
            signal_mux_62 <= signal_select_177;
        4:
            signal_mux_62 <= signal_select_176;
        5:
            signal_mux_62 <= signal_select_175;
        6:
            signal_mux_62 <= signal_select_174;
        7:
            signal_mux_62 <= signal_select_173;
        8:
            signal_mux_62 <= signal_select_172;
        9:
            signal_mux_62 <= signal_select_171;
        10:
            signal_mux_62 <= signal_select_170;
        11:
            signal_mux_62 <= signal_select_169;
        12:
            signal_mux_62 <= signal_select_168;
        13:
            signal_mux_62 <= signal_select_167;
        14:
            signal_mux_62 <= signal_select_166;
        15:
            signal_mux_62 <= signal_select_165;
        16:
            signal_mux_62 <= signal_select_164;
        17:
            signal_mux_62 <= signal_select_163;
        18:
            signal_mux_62 <= signal_select_162;
        19:
            signal_mux_62 <= signal_select_161;
        20:
            signal_mux_62 <= signal_select_160;
        21:
            signal_mux_62 <= signal_select_159;
        22:
            signal_mux_62 <= signal_select_158;
        23:
            signal_mux_62 <= signal_select_157;
        24:
            signal_mux_62 <= signal_select_156;
        25:
            signal_mux_62 <= signal_select_155;
        26:
            signal_mux_62 <= signal_select_154;
        27:
            signal_mux_62 <= signal_select_153;
        28:
            signal_mux_62 <= signal_select_152;
        29:
            signal_mux_62 <= signal_select_151;
        30:
            signal_mux_62 <= signal_select_150;
        default:
            signal_mux_62 <= signal_select_149;
        endcase
    end
    assign signal_cat_108 = { signal_const_5,
                              open_drain };
    assign signal_cat_109 = { signal_const_5,
                              signal_wire_11 };
    assign signal_const_125 = 8'b00100101;
    assign signal_eq_107 = cfg_addr == signal_const_125;
    assign signal_const_126 = 8'b00100100;
    assign signal_eq_108 = cfg_addr == signal_const_126;
    assign signal_or_65 = signal_eq_108 | signal_eq_107;
    assign signal_mux_63 = signal_or_65 ? signal_cat_109 : signal_const_17;
    assign signal_eq_109 = cfg_addr == signal_const_26;
    assign signal_eq_110 = cfg_addr == signal_const_28;
    assign signal_or_66 = signal_eq_110 | signal_eq_109;
    assign signal_mux_64 = signal_or_66 ? signal_wire_53 : signal_mux_63;
    assign signal_const_129 = 8'b00100001;
    assign signal_eq_111 = cfg_addr == signal_const_129;
    assign signal_mux_65 = signal_eq_111 ? pin_in : signal_mux_64;
    assign signal_const_130 = 8'b00100000;
    assign signal_eq_112 = cfg_addr == signal_const_130;
    assign signal_mux_66 = signal_eq_112 ? signal_cat_108 : signal_mux_65;
    assign cfg_rdata = signal_lt ? signal_mux_62 : signal_mux_66;
    assign signal_eq_113 = cfg_addr == signal_const_130;
    assign signal_and_332 = cfg_write & signal_eq_113;
    assign signal_select_182 = cfg_wdata[7:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            open_drain <= signal_const_5;
        else
            if (signal_and_332)
                open_drain <= signal_select_182;
    end
    assign signal_select_183 = cfg_wdata[7:0];
    assign signal_eq_114 = cfg_addr == signal_const_125;
    assign signal_and_333 = cfg_write & signal_eq_114;
    assign signal_mux_67 = signal_and_333 ? signal_select_183 : signal_const_5;
    assign signal_not_37 = ~ signal_mux_67;
    assign signal_select_184 = cfg_wdata[7:0];
    assign signal_eq_115 = cfg_addr == signal_const_126;
    assign signal_and_334 = cfg_write & signal_eq_115;
    assign signal_mux_68 = signal_and_334 ? signal_select_184 : signal_const_5;
    assign signal_mux_69 = signal_select_528 ? signal_select_234 : signal_wire_8;
    assign signal_and_335 = signal_mux_69 & signal_mux_70;
    assign signal_mux_70 = signal_select_528 ? signal_select_226 : signal_wire_9;
    assign signal_not_38 = ~ signal_mux_70;
    assign signal_and_336 = signal_mux_91 & signal_not_38;
    assign signal_or_67 = signal_and_336 | signal_and_335;
    assign signal_mux_71 = signal_select_194 ? signal_select_233 : signal_wire_8;
    assign signal_and_337 = signal_mux_71 & signal_mux_72;
    assign signal_mux_72 = signal_select_194 ? signal_select_225 : signal_wire_9;
    assign signal_not_39 = ~ signal_mux_72;
    assign signal_and_338 = signal_mux_90 & signal_not_39;
    assign signal_or_68 = signal_and_338 | signal_and_337;
    assign signal_mux_73 = signal_select_192 ? signal_select_232 : signal_wire_8;
    assign signal_and_339 = signal_mux_73 & signal_mux_74;
    assign signal_mux_74 = signal_select_192 ? signal_select_224 : signal_wire_9;
    assign signal_not_40 = ~ signal_mux_74;
    assign signal_and_340 = signal_mux_89 & signal_not_40;
    assign signal_or_69 = signal_and_340 | signal_and_339;
    assign signal_mux_75 = signal_select_191 ? signal_select_231 : signal_wire_8;
    assign signal_and_341 = signal_mux_75 & signal_mux_76;
    assign signal_mux_76 = signal_select_191 ? signal_select_223 : signal_wire_9;
    assign signal_not_41 = ~ signal_mux_76;
    assign signal_and_342 = signal_mux_88 & signal_not_41;
    assign signal_or_70 = signal_and_342 | signal_and_341;
    assign signal_mux_77 = signal_select_190 ? signal_select_230 : signal_wire_8;
    assign signal_and_343 = signal_mux_77 & signal_mux_78;
    assign signal_mux_78 = signal_select_190 ? signal_select_222 : signal_wire_9;
    assign signal_not_42 = ~ signal_mux_78;
    assign signal_and_344 = signal_mux_87 & signal_not_42;
    assign signal_or_71 = signal_and_344 | signal_and_343;
    assign signal_mux_79 = signal_select_189 ? signal_select_229 : signal_wire_8;
    assign signal_and_345 = signal_mux_79 & signal_mux_80;
    assign signal_mux_80 = signal_select_189 ? signal_select_221 : signal_wire_9;
    assign signal_not_43 = ~ signal_mux_80;
    assign signal_and_346 = signal_mux_86 & signal_not_43;
    assign signal_or_72 = signal_and_346 | signal_and_345;
    assign signal_mux_81 = signal_select_188 ? signal_select_228 : signal_wire_8;
    assign signal_and_347 = signal_mux_81 & signal_mux_82;
    assign signal_mux_82 = signal_select_188 ? signal_select_220 : signal_wire_9;
    assign signal_not_44 = ~ signal_mux_82;
    assign signal_and_348 = signal_mux_85 & signal_not_44;
    assign signal_or_73 = signal_and_348 | signal_and_347;
    assign signal_select_185 = signal_inst_30[244:237];
    assign signal_wire_8 = signal_select_185;
    assign signal_mux_83 = signal_select_187 ? signal_select_227 : signal_wire_8;
    assign signal_and_349 = signal_mux_83 & signal_mux_84;
    assign signal_select_186 = signal_inst_30[252:245];
    assign signal_wire_9 = signal_select_186;
    assign signal_mux_84 = signal_select_187 ? signal_select_219 : signal_wire_9;
    assign signal_not_45 = ~ signal_mux_84;
    assign signal_and_350 = signal_wire_11 & signal_not_45;
    assign signal_or_74 = signal_and_350 | signal_and_349;
    assign signal_eq_116 = ex_thread == signal_const_13;
    assign signal_and_351 = ex_run & signal_eq_116;
    assign signal_and_352 = signal_and_351 & signal_wire_10;
    assign signal_select_187 = signal_inst_16[408:408];
    assign signal_or_75 = signal_select_187 | signal_and_352;
    assign signal_mux_85 = signal_or_75 ? signal_or_74 : signal_wire_11;
    assign signal_eq_117 = ex_thread == signal_const_12;
    assign signal_and_353 = ex_run & signal_eq_117;
    assign signal_and_354 = signal_and_353 & signal_wire_10;
    assign signal_select_188 = signal_inst_17[408:408];
    assign signal_or_76 = signal_select_188 | signal_and_354;
    assign signal_mux_86 = signal_or_76 ? signal_or_73 : signal_mux_85;
    assign signal_eq_118 = ex_thread == signal_const_11;
    assign signal_and_355 = ex_run & signal_eq_118;
    assign signal_and_356 = signal_and_355 & signal_wire_10;
    assign signal_select_189 = signal_inst_18[408:408];
    assign signal_or_77 = signal_select_189 | signal_and_356;
    assign signal_mux_87 = signal_or_77 ? signal_or_72 : signal_mux_86;
    assign signal_eq_119 = ex_thread == signal_const_10;
    assign signal_and_357 = ex_run & signal_eq_119;
    assign signal_and_358 = signal_and_357 & signal_wire_10;
    assign signal_select_190 = signal_inst_19[408:408];
    assign signal_or_78 = signal_select_190 | signal_and_358;
    assign signal_mux_88 = signal_or_78 ? signal_or_71 : signal_mux_87;
    assign signal_eq_120 = ex_thread == signal_const_9;
    assign signal_and_359 = ex_run & signal_eq_120;
    assign signal_and_360 = signal_and_359 & signal_wire_10;
    assign signal_select_191 = signal_inst_20[408:408];
    assign signal_or_79 = signal_select_191 | signal_and_360;
    assign signal_mux_89 = signal_or_79 ? signal_or_70 : signal_mux_88;
    assign signal_eq_121 = ex_thread == signal_const_8;
    assign signal_and_361 = ex_run & signal_eq_121;
    assign signal_and_362 = signal_and_361 & signal_wire_10;
    assign signal_select_192 = signal_inst_27[408:408];
    assign signal_or_80 = signal_select_192 | signal_and_362;
    assign signal_mux_90 = signal_or_80 ? signal_or_69 : signal_mux_89;
    assign signal_select_193 = signal_inst_30[204:204];
    assign signal_wire_10 = signal_select_193;
    assign signal_eq_122 = ex_thread == signal_const_7;
    assign signal_and_363 = ex_run & signal_eq_122;
    assign signal_and_364 = signal_and_363 & signal_wire_10;
    assign signal_select_194 = signal_inst_29[408:408];
    assign signal_or_81 = signal_select_194 | signal_and_364;
    assign signal_mux_91 = signal_or_81 ? signal_or_68 : signal_mux_90;
    assign signal_mux_92 = signal_or_90 ? signal_or_67 : signal_mux_91;
    assign signal_or_82 = signal_mux_92 | signal_mux_68;
    assign signal_and_365 = signal_or_82 & signal_not_37;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg <= signal_const_5;
        else
            signal_reg <= signal_and_365;
    end
    assign signal_wire_11 = signal_reg;
    assign signal_wire_12 = program_rdata;
    assign signal_select_195 = signal_inst_16[203:203];
    assign signal_select_196 = signal_inst_17[203:203];
    assign signal_select_197 = signal_inst_18[203:203];
    assign signal_select_198 = signal_inst_19[203:203];
    assign signal_select_199 = signal_inst_20[203:203];
    assign signal_select_200 = signal_inst_27[203:203];
    assign signal_select_201 = signal_inst_29[203:203];
    assign signal_select_202 = signal_inst_32[203:203];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_93 <= signal_select_202;
        1:
            signal_mux_93 <= signal_select_201;
        2:
            signal_mux_93 <= signal_select_200;
        3:
            signal_mux_93 <= signal_select_199;
        4:
            signal_mux_93 <= signal_select_198;
        5:
            signal_mux_93 <= signal_select_197;
        6:
            signal_mux_93 <= signal_select_196;
        default:
            signal_mux_93 <= signal_select_195;
        endcase
    end
    assign signal_select_203 = signal_inst_16[202:200];
    assign signal_select_204 = signal_inst_17[202:200];
    assign signal_select_205 = signal_inst_18[202:200];
    assign signal_select_206 = signal_inst_19[202:200];
    assign signal_select_207 = signal_inst_20[202:200];
    assign signal_select_208 = signal_inst_27[202:200];
    assign signal_select_209 = signal_inst_29[202:200];
    assign signal_select_210 = signal_inst_32[202:200];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_94 <= signal_select_210;
        1:
            signal_mux_94 <= signal_select_209;
        2:
            signal_mux_94 <= signal_select_208;
        3:
            signal_mux_94 <= signal_select_207;
        4:
            signal_mux_94 <= signal_select_206;
        5:
            signal_mux_94 <= signal_select_205;
        6:
            signal_mux_94 <= signal_select_204;
        default:
            signal_mux_94 <= signal_select_203;
        endcase
    end
    assign signal_select_211 = signal_inst_16[199:199];
    assign signal_select_212 = signal_inst_17[199:199];
    assign signal_select_213 = signal_inst_18[199:199];
    assign signal_select_214 = signal_inst_19[199:199];
    assign signal_select_215 = signal_inst_20[199:199];
    assign signal_select_216 = signal_inst_27[199:199];
    assign signal_select_217 = signal_inst_29[199:199];
    assign signal_select_218 = signal_inst_32[199:199];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_95 <= signal_select_218;
        1:
            signal_mux_95 <= signal_select_217;
        2:
            signal_mux_95 <= signal_select_216;
        3:
            signal_mux_95 <= signal_select_215;
        4:
            signal_mux_95 <= signal_select_214;
        5:
            signal_mux_95 <= signal_select_213;
        6:
            signal_mux_95 <= signal_select_212;
        default:
            signal_mux_95 <= signal_select_211;
        endcase
    end
    assign signal_select_219 = signal_inst_16[198:191];
    assign signal_select_220 = signal_inst_17[198:191];
    assign signal_select_221 = signal_inst_18[198:191];
    assign signal_select_222 = signal_inst_19[198:191];
    assign signal_select_223 = signal_inst_20[198:191];
    assign signal_select_224 = signal_inst_27[198:191];
    assign signal_select_225 = signal_inst_29[198:191];
    assign signal_select_226 = signal_inst_32[198:191];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_96 <= signal_select_226;
        1:
            signal_mux_96 <= signal_select_225;
        2:
            signal_mux_96 <= signal_select_224;
        3:
            signal_mux_96 <= signal_select_223;
        4:
            signal_mux_96 <= signal_select_222;
        5:
            signal_mux_96 <= signal_select_221;
        6:
            signal_mux_96 <= signal_select_220;
        default:
            signal_mux_96 <= signal_select_219;
        endcase
    end
    assign signal_select_227 = signal_inst_16[190:183];
    assign signal_select_228 = signal_inst_17[190:183];
    assign signal_select_229 = signal_inst_18[190:183];
    assign signal_select_230 = signal_inst_19[190:183];
    assign signal_select_231 = signal_inst_20[190:183];
    assign signal_select_232 = signal_inst_27[190:183];
    assign signal_select_233 = signal_inst_29[190:183];
    assign signal_select_234 = signal_inst_32[190:183];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_97 <= signal_select_234;
        1:
            signal_mux_97 <= signal_select_233;
        2:
            signal_mux_97 <= signal_select_232;
        3:
            signal_mux_97 <= signal_select_231;
        4:
            signal_mux_97 <= signal_select_230;
        5:
            signal_mux_97 <= signal_select_229;
        6:
            signal_mux_97 <= signal_select_228;
        default:
            signal_mux_97 <= signal_select_227;
        endcase
    end
    assign signal_select_235 = signal_inst_16[182:167];
    assign signal_select_236 = signal_inst_17[182:167];
    assign signal_select_237 = signal_inst_18[182:167];
    assign signal_select_238 = signal_inst_19[182:167];
    assign signal_select_239 = signal_inst_20[182:167];
    assign signal_select_240 = signal_inst_27[182:167];
    assign signal_select_241 = signal_inst_29[182:167];
    assign signal_select_242 = signal_inst_32[182:167];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_98 <= signal_select_242;
        1:
            signal_mux_98 <= signal_select_241;
        2:
            signal_mux_98 <= signal_select_240;
        3:
            signal_mux_98 <= signal_select_239;
        4:
            signal_mux_98 <= signal_select_238;
        5:
            signal_mux_98 <= signal_select_237;
        6:
            signal_mux_98 <= signal_select_236;
        default:
            signal_mux_98 <= signal_select_235;
        endcase
    end
    assign signal_select_243 = signal_inst_16[166:151];
    assign signal_select_244 = signal_inst_17[166:151];
    assign signal_select_245 = signal_inst_18[166:151];
    assign signal_select_246 = signal_inst_19[166:151];
    assign signal_select_247 = signal_inst_20[166:151];
    assign signal_select_248 = signal_inst_27[166:151];
    assign signal_select_249 = signal_inst_29[166:151];
    assign signal_select_250 = signal_inst_32[166:151];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_99 <= signal_select_250;
        1:
            signal_mux_99 <= signal_select_249;
        2:
            signal_mux_99 <= signal_select_248;
        3:
            signal_mux_99 <= signal_select_247;
        4:
            signal_mux_99 <= signal_select_246;
        5:
            signal_mux_99 <= signal_select_245;
        6:
            signal_mux_99 <= signal_select_244;
        default:
            signal_mux_99 <= signal_select_243;
        endcase
    end
    assign signal_select_251 = signal_inst_16[354:339];
    assign signal_select_252 = signal_inst_17[354:339];
    assign signal_select_253 = signal_inst_18[354:339];
    assign signal_select_254 = signal_inst_19[354:339];
    assign signal_select_255 = signal_inst_20[354:339];
    assign signal_select_256 = signal_inst_27[354:339];
    assign signal_select_257 = signal_inst_29[354:339];
    assign signal_select_258 = signal_inst_32[354:339];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_100 <= signal_select_258;
        1:
            signal_mux_100 <= signal_select_257;
        2:
            signal_mux_100 <= signal_select_256;
        3:
            signal_mux_100 <= signal_select_255;
        4:
            signal_mux_100 <= signal_select_254;
        5:
            signal_mux_100 <= signal_select_253;
        6:
            signal_mux_100 <= signal_select_252;
        default:
            signal_mux_100 <= signal_select_251;
        endcase
    end
    assign signal_select_259 = signal_inst_16[338:338];
    assign signal_select_260 = signal_inst_17[338:338];
    assign signal_select_261 = signal_inst_18[338:338];
    assign signal_select_262 = signal_inst_19[338:338];
    assign signal_select_263 = signal_inst_20[338:338];
    assign signal_select_264 = signal_inst_27[338:338];
    assign signal_select_265 = signal_inst_29[338:338];
    assign signal_select_266 = signal_inst_32[338:338];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_101 <= signal_select_266;
        1:
            signal_mux_101 <= signal_select_265;
        2:
            signal_mux_101 <= signal_select_264;
        3:
            signal_mux_101 <= signal_select_263;
        4:
            signal_mux_101 <= signal_select_262;
        5:
            signal_mux_101 <= signal_select_261;
        6:
            signal_mux_101 <= signal_select_260;
        default:
            signal_mux_101 <= signal_select_259;
        endcase
    end
    assign signal_select_267 = signal_inst_16[133:133];
    assign signal_select_268 = signal_inst_17[133:133];
    assign signal_select_269 = signal_inst_18[133:133];
    assign signal_select_270 = signal_inst_19[133:133];
    assign signal_select_271 = signal_inst_20[133:133];
    assign signal_select_272 = signal_inst_27[133:133];
    assign signal_select_273 = signal_inst_29[133:133];
    assign signal_select_274 = signal_inst_32[133:133];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_102 <= signal_select_274;
        1:
            signal_mux_102 <= signal_select_273;
        2:
            signal_mux_102 <= signal_select_272;
        3:
            signal_mux_102 <= signal_select_271;
        4:
            signal_mux_102 <= signal_select_270;
        5:
            signal_mux_102 <= signal_select_269;
        6:
            signal_mux_102 <= signal_select_268;
        default:
            signal_mux_102 <= signal_select_267;
        endcase
    end
    assign signal_select_275 = signal_inst_16[336:336];
    assign signal_select_276 = signal_inst_17[336:336];
    assign signal_select_277 = signal_inst_18[336:336];
    assign signal_select_278 = signal_inst_19[336:336];
    assign signal_select_279 = signal_inst_20[336:336];
    assign signal_select_280 = signal_inst_27[336:336];
    assign signal_select_281 = signal_inst_29[336:336];
    assign signal_select_282 = signal_inst_32[336:336];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_103 <= signal_select_282;
        1:
            signal_mux_103 <= signal_select_281;
        2:
            signal_mux_103 <= signal_select_280;
        3:
            signal_mux_103 <= signal_select_279;
        4:
            signal_mux_103 <= signal_select_278;
        5:
            signal_mux_103 <= signal_select_277;
        6:
            signal_mux_103 <= signal_select_276;
        default:
            signal_mux_103 <= signal_select_275;
        endcase
    end
    assign signal_select_283 = signal_inst_16[335:335];
    assign signal_select_284 = signal_inst_17[335:335];
    assign signal_select_285 = signal_inst_18[335:335];
    assign signal_select_286 = signal_inst_19[335:335];
    assign signal_select_287 = signal_inst_20[335:335];
    assign signal_select_288 = signal_inst_27[335:335];
    assign signal_select_289 = signal_inst_29[335:335];
    assign signal_select_290 = signal_inst_32[335:335];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_104 <= signal_select_290;
        1:
            signal_mux_104 <= signal_select_289;
        2:
            signal_mux_104 <= signal_select_288;
        3:
            signal_mux_104 <= signal_select_287;
        4:
            signal_mux_104 <= signal_select_286;
        5:
            signal_mux_104 <= signal_select_285;
        6:
            signal_mux_104 <= signal_select_284;
        default:
            signal_mux_104 <= signal_select_283;
        endcase
    end
    assign signal_select_291 = signal_inst_16[130:115];
    assign signal_select_292 = signal_inst_17[130:115];
    assign signal_select_293 = signal_inst_18[130:115];
    assign signal_select_294 = signal_inst_19[130:115];
    assign signal_select_295 = signal_inst_20[130:115];
    assign signal_select_296 = signal_inst_27[130:115];
    assign signal_select_297 = signal_inst_29[130:115];
    assign signal_select_298 = signal_inst_32[130:115];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_105 <= signal_select_298;
        1:
            signal_mux_105 <= signal_select_297;
        2:
            signal_mux_105 <= signal_select_296;
        3:
            signal_mux_105 <= signal_select_295;
        4:
            signal_mux_105 <= signal_select_294;
        5:
            signal_mux_105 <= signal_select_293;
        6:
            signal_mux_105 <= signal_select_292;
        default:
            signal_mux_105 <= signal_select_291;
        endcase
    end
    assign signal_select_299 = signal_inst_16[114:114];
    assign signal_select_300 = signal_inst_17[114:114];
    assign signal_select_301 = signal_inst_18[114:114];
    assign signal_select_302 = signal_inst_19[114:114];
    assign signal_select_303 = signal_inst_20[114:114];
    assign signal_select_304 = signal_inst_27[114:114];
    assign signal_select_305 = signal_inst_29[114:114];
    assign signal_select_306 = signal_inst_32[114:114];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_106 <= signal_select_306;
        1:
            signal_mux_106 <= signal_select_305;
        2:
            signal_mux_106 <= signal_select_304;
        3:
            signal_mux_106 <= signal_select_303;
        4:
            signal_mux_106 <= signal_select_302;
        5:
            signal_mux_106 <= signal_select_301;
        6:
            signal_mux_106 <= signal_select_300;
        default:
            signal_mux_106 <= signal_select_299;
        endcase
    end
    assign signal_select_307 = signal_inst_16[316:316];
    assign signal_select_308 = signal_inst_17[316:316];
    assign signal_select_309 = signal_inst_18[316:316];
    assign signal_select_310 = signal_inst_19[316:316];
    assign signal_select_311 = signal_inst_20[316:316];
    assign signal_select_312 = signal_inst_27[316:316];
    assign signal_select_313 = signal_inst_29[316:316];
    assign signal_select_314 = signal_inst_32[316:316];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_107 <= signal_select_314;
        1:
            signal_mux_107 <= signal_select_313;
        2:
            signal_mux_107 <= signal_select_312;
        3:
            signal_mux_107 <= signal_select_311;
        4:
            signal_mux_107 <= signal_select_310;
        5:
            signal_mux_107 <= signal_select_309;
        6:
            signal_mux_107 <= signal_select_308;
        default:
            signal_mux_107 <= signal_select_307;
        endcase
    end
    assign signal_select_315 = signal_inst_16[111:96];
    assign signal_select_316 = signal_inst_17[111:96];
    assign signal_select_317 = signal_inst_18[111:96];
    assign signal_select_318 = signal_inst_19[111:96];
    assign signal_select_319 = signal_inst_20[111:96];
    assign signal_select_320 = signal_inst_27[111:96];
    assign signal_select_321 = signal_inst_29[111:96];
    assign signal_select_322 = signal_inst_32[111:96];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_108 <= signal_select_322;
        1:
            signal_mux_108 <= signal_select_321;
        2:
            signal_mux_108 <= signal_select_320;
        3:
            signal_mux_108 <= signal_select_319;
        4:
            signal_mux_108 <= signal_select_318;
        5:
            signal_mux_108 <= signal_select_317;
        6:
            signal_mux_108 <= signal_select_316;
        default:
            signal_mux_108 <= signal_select_315;
        endcase
    end
    assign signal_select_323 = signal_inst_16[299:284];
    assign signal_select_324 = signal_inst_17[299:284];
    assign signal_select_325 = signal_inst_18[299:284];
    assign signal_select_326 = signal_inst_19[299:284];
    assign signal_select_327 = signal_inst_20[299:284];
    assign signal_select_328 = signal_inst_27[299:284];
    assign signal_select_329 = signal_inst_29[299:284];
    assign signal_select_330 = signal_inst_32[299:284];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_109 <= signal_select_330;
        1:
            signal_mux_109 <= signal_select_329;
        2:
            signal_mux_109 <= signal_select_328;
        3:
            signal_mux_109 <= signal_select_327;
        4:
            signal_mux_109 <= signal_select_326;
        5:
            signal_mux_109 <= signal_select_325;
        6:
            signal_mux_109 <= signal_select_324;
        default:
            signal_mux_109 <= signal_select_323;
        endcase
    end
    assign signal_select_331 = signal_inst_16[79:77];
    assign signal_select_332 = signal_inst_17[79:77];
    assign signal_select_333 = signal_inst_18[79:77];
    assign signal_select_334 = signal_inst_19[79:77];
    assign signal_select_335 = signal_inst_20[79:77];
    assign signal_select_336 = signal_inst_27[79:77];
    assign signal_select_337 = signal_inst_29[79:77];
    assign signal_select_338 = signal_inst_32[79:77];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_110 <= signal_select_338;
        1:
            signal_mux_110 <= signal_select_337;
        2:
            signal_mux_110 <= signal_select_336;
        3:
            signal_mux_110 <= signal_select_335;
        4:
            signal_mux_110 <= signal_select_334;
        5:
            signal_mux_110 <= signal_select_333;
        6:
            signal_mux_110 <= signal_select_332;
        default:
            signal_mux_110 <= signal_select_331;
        endcase
    end
    assign signal_select_339 = signal_inst_16[76:61];
    assign signal_select_340 = signal_inst_17[76:61];
    assign signal_select_341 = signal_inst_18[76:61];
    assign signal_select_342 = signal_inst_19[76:61];
    assign signal_select_343 = signal_inst_20[76:61];
    assign signal_select_344 = signal_inst_27[76:61];
    assign signal_select_345 = signal_inst_29[76:61];
    assign signal_select_346 = signal_inst_32[76:61];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_111 <= signal_select_346;
        1:
            signal_mux_111 <= signal_select_345;
        2:
            signal_mux_111 <= signal_select_344;
        3:
            signal_mux_111 <= signal_select_343;
        4:
            signal_mux_111 <= signal_select_342;
        5:
            signal_mux_111 <= signal_select_341;
        6:
            signal_mux_111 <= signal_select_340;
        default:
            signal_mux_111 <= signal_select_339;
        endcase
    end
    assign signal_select_347 = signal_inst_16[60:45];
    assign signal_select_348 = signal_inst_17[60:45];
    assign signal_select_349 = signal_inst_18[60:45];
    assign signal_select_350 = signal_inst_19[60:45];
    assign signal_select_351 = signal_inst_20[60:45];
    assign signal_select_352 = signal_inst_27[60:45];
    assign signal_select_353 = signal_inst_29[60:45];
    assign signal_select_354 = signal_inst_32[60:45];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_112 <= signal_select_354;
        1:
            signal_mux_112 <= signal_select_353;
        2:
            signal_mux_112 <= signal_select_352;
        3:
            signal_mux_112 <= signal_select_351;
        4:
            signal_mux_112 <= signal_select_350;
        5:
            signal_mux_112 <= signal_select_349;
        6:
            signal_mux_112 <= signal_select_348;
        default:
            signal_mux_112 <= signal_select_347;
        endcase
    end
    assign signal_select_355 = signal_inst_16[44:29];
    assign signal_select_356 = signal_inst_17[44:29];
    assign signal_select_357 = signal_inst_18[44:29];
    assign signal_select_358 = signal_inst_19[44:29];
    assign signal_select_359 = signal_inst_20[44:29];
    assign signal_select_360 = signal_inst_27[44:29];
    assign signal_select_361 = signal_inst_29[44:29];
    assign signal_select_362 = signal_inst_32[44:29];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_113 <= signal_select_362;
        1:
            signal_mux_113 <= signal_select_361;
        2:
            signal_mux_113 <= signal_select_360;
        3:
            signal_mux_113 <= signal_select_359;
        4:
            signal_mux_113 <= signal_select_358;
        5:
            signal_mux_113 <= signal_select_357;
        6:
            signal_mux_113 <= signal_select_356;
        default:
            signal_mux_113 <= signal_select_355;
        endcase
    end
    assign signal_select_363 = signal_inst_16[28:13];
    assign signal_select_364 = signal_inst_17[28:13];
    assign signal_select_365 = signal_inst_18[28:13];
    assign signal_select_366 = signal_inst_19[28:13];
    assign signal_select_367 = signal_inst_20[28:13];
    assign signal_select_368 = signal_inst_27[28:13];
    assign signal_select_369 = signal_inst_29[28:13];
    assign signal_select_370 = signal_inst_32[28:13];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_114 <= signal_select_370;
        1:
            signal_mux_114 <= signal_select_369;
        2:
            signal_mux_114 <= signal_select_368;
        3:
            signal_mux_114 <= signal_select_367;
        4:
            signal_mux_114 <= signal_select_366;
        5:
            signal_mux_114 <= signal_select_365;
        6:
            signal_mux_114 <= signal_select_364;
        default:
            signal_mux_114 <= signal_select_363;
        endcase
    end
    assign signal_select_371 = signal_inst_16[12:3];
    assign signal_select_372 = signal_inst_17[12:3];
    assign signal_select_373 = signal_inst_18[12:3];
    assign signal_select_374 = signal_inst_19[12:3];
    assign signal_select_375 = signal_inst_20[12:3];
    assign signal_select_376 = signal_inst_27[12:3];
    assign signal_select_377 = signal_inst_29[12:3];
    assign signal_select_378 = signal_inst_32[12:3];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_115 <= signal_select_378;
        1:
            signal_mux_115 <= signal_select_377;
        2:
            signal_mux_115 <= signal_select_376;
        3:
            signal_mux_115 <= signal_select_375;
        4:
            signal_mux_115 <= signal_select_374;
        5:
            signal_mux_115 <= signal_select_373;
        6:
            signal_mux_115 <= signal_select_372;
        default:
            signal_mux_115 <= signal_select_371;
        endcase
    end
    assign signal_select_379 = signal_inst_16[2:2];
    assign signal_select_380 = signal_inst_17[2:2];
    assign signal_select_381 = signal_inst_18[2:2];
    assign signal_select_382 = signal_inst_19[2:2];
    assign signal_select_383 = signal_inst_20[2:2];
    assign signal_select_384 = signal_inst_27[2:2];
    assign signal_select_385 = signal_inst_29[2:2];
    assign signal_select_386 = signal_inst_32[2:2];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_116 <= signal_select_386;
        1:
            signal_mux_116 <= signal_select_385;
        2:
            signal_mux_116 <= signal_select_384;
        3:
            signal_mux_116 <= signal_select_383;
        4:
            signal_mux_116 <= signal_select_382;
        5:
            signal_mux_116 <= signal_select_381;
        6:
            signal_mux_116 <= signal_select_380;
        default:
            signal_mux_116 <= signal_select_379;
        endcase
    end
    assign signal_select_387 = signal_wire_46[9:0];
    assign signal_select_388 = signal_wire_46[15:15];
    assign signal_eq_123 = signal_select_425 == signal_const_7;
    assign signal_and_366 = signal_and_381 & signal_eq_123;
    assign signal_eq_124 = ex_thread == signal_const_7;
    assign signal_and_367 = ex_run & signal_eq_124;
    assign signal_cat_110 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_select_389 = cfg_addr[1:0];
    assign signal_eq_125 = signal_select_481 == signal_const_12;
    assign signal_select_390 = signal_inst_30[266:266];
    assign signal_wire_13 = signal_select_390;
    assign signal_select_391 = signal_inst_16[113:113];
    assign signal_select_392 = signal_inst_17[113:113];
    assign signal_select_393 = signal_inst_18[113:113];
    assign signal_select_394 = signal_inst_19[113:113];
    assign signal_select_395 = signal_inst_20[113:113];
    assign signal_select_396 = signal_inst_27[113:113];
    assign signal_select_397 = signal_inst_29[113:113];
    assign signal_select_398 = signal_inst_32[113:113];
    always @* begin
        case (ex_thread)
        0:
            signal_mux_117 <= signal_select_398;
        1:
            signal_mux_117 <= signal_select_397;
        2:
            signal_mux_117 <= signal_select_396;
        3:
            signal_mux_117 <= signal_select_395;
        4:
            signal_mux_117 <= signal_select_394;
        5:
            signal_mux_117 <= signal_select_393;
        6:
            signal_mux_117 <= signal_select_392;
        default:
            signal_mux_117 <= signal_select_391;
        endcase
    end
    assign signal_not_46 = ~ signal_mux_117;
    always @* begin
        case (ex_thread)
        0:
            signal_mux_118 <= signal_select_407;
        1:
            signal_mux_118 <= signal_select_406;
        2:
            signal_mux_118 <= signal_select_405;
        3:
            signal_mux_118 <= signal_select_404;
        4:
            signal_mux_118 <= signal_select_403;
        5:
            signal_mux_118 <= signal_select_402;
        6:
            signal_mux_118 <= signal_select_401;
        default:
            signal_mux_118 <= signal_select_400;
        endcase
    end
    assign signal_not_47 = ~ signal_mux_118;
    assign signal_eq_126 = signal_select_425 == fetch_thread;
    assign signal_and_368 = signal_and_381 & signal_eq_126;
    assign signal_not_48 = ~ signal_and_368;
    assign signal_const_149 = 2'b01;
    assign signal_select_399 = signal_wire_44[11:10];
    assign signal_eq_127 = signal_select_399 == signal_const_149;
    assign host_program = signal_wire_45 & signal_eq_127;
    assign signal_not_49 = ~ host_program;
    assign signal_eq_128 = ex_thread == fetch_thread;
    assign signal_and_369 = ex_valid & signal_eq_128;
    assign signal_not_50 = ~ signal_and_369;
    assign signal_select_400 = signal_inst_16[1:1];
    assign signal_select_401 = signal_inst_17[1:1];
    assign signal_select_402 = signal_inst_18[1:1];
    assign signal_select_403 = signal_inst_19[1:1];
    assign signal_select_404 = signal_inst_20[1:1];
    assign signal_select_405 = signal_inst_27[1:1];
    assign signal_select_406 = signal_inst_29[1:1];
    assign signal_select_407 = signal_inst_32[1:1];
    always @* begin
        case (fetch_thread)
        0:
            signal_mux_119 <= signal_select_407;
        1:
            signal_mux_119 <= signal_select_406;
        2:
            signal_mux_119 <= signal_select_405;
        3:
            signal_mux_119 <= signal_select_404;
        4:
            signal_mux_119 <= signal_select_403;
        5:
            signal_mux_119 <= signal_select_402;
        6:
            signal_mux_119 <= signal_select_401;
        default:
            signal_mux_119 <= signal_select_400;
        endcase
    end
    assign signal_not_51 = ~ signal_mux_119;
    assign signal_select_408 = signal_wire_46[9:0];
    assign signal_select_409 = signal_wire_46[15:15];
    assign signal_eq_129 = signal_select_425 == signal_const_13;
    assign signal_and_370 = signal_and_381 & signal_eq_129;
    assign signal_eq_130 = ex_thread == signal_const_13;
    assign signal_and_371 = ex_run & signal_eq_130;
    assign signal_cat_111 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_cat_112 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_7
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_112),
          .ticks_from_edge(signal_cat_111),
          .pin_in(pin_in),
          .execute(signal_and_371),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_370),
          .host_run(signal_select_409),
          .host_pc(signal_select_408),
          .state$enabled(signal_inst_16[0:0]),
          .state$halted(signal_inst_16[1:1]),
          .state$fault(signal_inst_16[2:2]),
          .state$pc(signal_inst_16[12:3]),
          .state$regs_0(signal_inst_16[28:13]),
          .state$regs_1(signal_inst_16[44:29]),
          .state$regs_2(signal_inst_16[60:45]),
          .state$regs_3(signal_inst_16[76:61]),
          .state$clock(signal_inst_16[79:77]),
          .state$elapsed(signal_inst_16[95:80]),
          .state$target(signal_inst_16[111:96]),
          .state$armed(signal_inst_16[112:112]),
          .state$sealed(signal_inst_16[113:113]),
          .state$next_valid(signal_inst_16[114:114]),
          .state$next_dur(signal_inst_16[130:115]),
          .state$fresh(signal_inst_16[131:131]),
          .state$relaxed(signal_inst_16[132:132]),
          .state$overrun(signal_inst_16[133:133]),
          .state$ev(signal_inst_16[134:134]),
          .state$snapshot(signal_inst_16[150:135]),
          .state$staged$value(signal_inst_16[166:151]),
          .state$staged$mask(signal_inst_16[182:167]),
          .state$staged$oe(signal_inst_16[190:183]),
          .state$staged$oe_mask(signal_inst_16[198:191]),
          .state$staged$clock_valid(signal_inst_16[199:199]),
          .state$staged$clock(signal_inst_16[202:200]),
          .state$staged$restart(signal_inst_16[203:203]),
          .after_deadline$enabled(signal_inst_16[204:204]),
          .after_deadline$halted(signal_inst_16[205:205]),
          .after_deadline$fault(signal_inst_16[206:206]),
          .after_deadline$pc(signal_inst_16[216:207]),
          .after_deadline$regs_0(signal_inst_16[232:217]),
          .after_deadline$regs_1(signal_inst_16[248:233]),
          .after_deadline$regs_2(signal_inst_16[264:249]),
          .after_deadline$regs_3(signal_inst_16[280:265]),
          .after_deadline$clock(signal_inst_16[283:281]),
          .after_deadline$elapsed(signal_inst_16[299:284]),
          .after_deadline$target(signal_inst_16[315:300]),
          .after_deadline$armed(signal_inst_16[316:316]),
          .after_deadline$sealed(signal_inst_16[317:317]),
          .after_deadline$next_valid(signal_inst_16[318:318]),
          .after_deadline$next_dur(signal_inst_16[334:319]),
          .after_deadline$fresh(signal_inst_16[335:335]),
          .after_deadline$relaxed(signal_inst_16[336:336]),
          .after_deadline$overrun(signal_inst_16[337:337]),
          .after_deadline$ev(signal_inst_16[338:338]),
          .after_deadline$snapshot(signal_inst_16[354:339]),
          .after_deadline$staged$value(signal_inst_16[370:355]),
          .after_deadline$staged$mask(signal_inst_16[386:371]),
          .after_deadline$staged$oe(signal_inst_16[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_16[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_16[403:403]),
          .after_deadline$staged$clock(signal_inst_16[406:404]),
          .after_deadline$staged$restart(signal_inst_16[407:407]),
          .commit(signal_inst_16[408:408]),
          .deadline_now(signal_inst_16[409:409]) );
    assign signal_select_410 = signal_inst_16[0:0];
    assign signal_select_411 = signal_wire_46[9:0];
    assign signal_select_412 = signal_wire_46[15:15];
    assign signal_eq_131 = signal_select_425 == signal_const_12;
    assign signal_and_372 = signal_and_381 & signal_eq_131;
    assign signal_eq_132 = ex_thread == signal_const_12;
    assign signal_and_373 = ex_run & signal_eq_132;
    assign signal_cat_113 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_cat_114 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_6
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_114),
          .ticks_from_edge(signal_cat_113),
          .pin_in(pin_in),
          .execute(signal_and_373),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_372),
          .host_run(signal_select_412),
          .host_pc(signal_select_411),
          .state$enabled(signal_inst_17[0:0]),
          .state$halted(signal_inst_17[1:1]),
          .state$fault(signal_inst_17[2:2]),
          .state$pc(signal_inst_17[12:3]),
          .state$regs_0(signal_inst_17[28:13]),
          .state$regs_1(signal_inst_17[44:29]),
          .state$regs_2(signal_inst_17[60:45]),
          .state$regs_3(signal_inst_17[76:61]),
          .state$clock(signal_inst_17[79:77]),
          .state$elapsed(signal_inst_17[95:80]),
          .state$target(signal_inst_17[111:96]),
          .state$armed(signal_inst_17[112:112]),
          .state$sealed(signal_inst_17[113:113]),
          .state$next_valid(signal_inst_17[114:114]),
          .state$next_dur(signal_inst_17[130:115]),
          .state$fresh(signal_inst_17[131:131]),
          .state$relaxed(signal_inst_17[132:132]),
          .state$overrun(signal_inst_17[133:133]),
          .state$ev(signal_inst_17[134:134]),
          .state$snapshot(signal_inst_17[150:135]),
          .state$staged$value(signal_inst_17[166:151]),
          .state$staged$mask(signal_inst_17[182:167]),
          .state$staged$oe(signal_inst_17[190:183]),
          .state$staged$oe_mask(signal_inst_17[198:191]),
          .state$staged$clock_valid(signal_inst_17[199:199]),
          .state$staged$clock(signal_inst_17[202:200]),
          .state$staged$restart(signal_inst_17[203:203]),
          .after_deadline$enabled(signal_inst_17[204:204]),
          .after_deadline$halted(signal_inst_17[205:205]),
          .after_deadline$fault(signal_inst_17[206:206]),
          .after_deadline$pc(signal_inst_17[216:207]),
          .after_deadline$regs_0(signal_inst_17[232:217]),
          .after_deadline$regs_1(signal_inst_17[248:233]),
          .after_deadline$regs_2(signal_inst_17[264:249]),
          .after_deadline$regs_3(signal_inst_17[280:265]),
          .after_deadline$clock(signal_inst_17[283:281]),
          .after_deadline$elapsed(signal_inst_17[299:284]),
          .after_deadline$target(signal_inst_17[315:300]),
          .after_deadline$armed(signal_inst_17[316:316]),
          .after_deadline$sealed(signal_inst_17[317:317]),
          .after_deadline$next_valid(signal_inst_17[318:318]),
          .after_deadline$next_dur(signal_inst_17[334:319]),
          .after_deadline$fresh(signal_inst_17[335:335]),
          .after_deadline$relaxed(signal_inst_17[336:336]),
          .after_deadline$overrun(signal_inst_17[337:337]),
          .after_deadline$ev(signal_inst_17[338:338]),
          .after_deadline$snapshot(signal_inst_17[354:339]),
          .after_deadline$staged$value(signal_inst_17[370:355]),
          .after_deadline$staged$mask(signal_inst_17[386:371]),
          .after_deadline$staged$oe(signal_inst_17[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_17[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_17[403:403]),
          .after_deadline$staged$clock(signal_inst_17[406:404]),
          .after_deadline$staged$restart(signal_inst_17[407:407]),
          .commit(signal_inst_17[408:408]),
          .deadline_now(signal_inst_17[409:409]) );
    assign signal_select_413 = signal_inst_17[0:0];
    assign signal_select_414 = signal_wire_46[9:0];
    assign signal_select_415 = signal_wire_46[15:15];
    assign signal_eq_133 = signal_select_425 == signal_const_11;
    assign signal_and_374 = signal_and_381 & signal_eq_133;
    assign signal_eq_134 = ex_thread == signal_const_11;
    assign signal_and_375 = ex_run & signal_eq_134;
    assign signal_cat_115 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_cat_116 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_5
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_116),
          .ticks_from_edge(signal_cat_115),
          .pin_in(pin_in),
          .execute(signal_and_375),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_374),
          .host_run(signal_select_415),
          .host_pc(signal_select_414),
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
    assign signal_select_416 = signal_inst_18[0:0];
    assign signal_select_417 = signal_wire_46[9:0];
    assign signal_select_418 = signal_wire_46[15:15];
    assign signal_eq_135 = signal_select_425 == signal_const_10;
    assign signal_and_376 = signal_and_381 & signal_eq_135;
    assign signal_eq_136 = ex_thread == signal_const_10;
    assign signal_and_377 = ex_run & signal_eq_136;
    assign signal_cat_117 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_cat_118 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_4
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_118),
          .ticks_from_edge(signal_cat_117),
          .pin_in(pin_in),
          .execute(signal_and_377),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_376),
          .host_run(signal_select_418),
          .host_pc(signal_select_417),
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
    assign signal_select_419 = signal_inst_19[0:0];
    assign signal_select_420 = signal_wire_46[9:0];
    assign signal_select_421 = signal_wire_46[15:15];
    assign signal_eq_137 = signal_select_425 == signal_const_9;
    assign signal_and_378 = signal_and_381 & signal_eq_137;
    assign signal_eq_138 = ex_thread == signal_const_9;
    assign signal_and_379 = ex_run & signal_eq_138;
    assign signal_cat_119 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_cat_120 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_3
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_120),
          .ticks_from_edge(signal_cat_119),
          .pin_in(pin_in),
          .execute(signal_and_379),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_378),
          .host_run(signal_select_421),
          .host_pc(signal_select_420),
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
    assign signal_select_422 = signal_inst_20[0:0];
    assign signal_select_423 = signal_wire_46[9:0];
    assign signal_select_424 = signal_wire_46[15:15];
    assign signal_select_425 = signal_wire_44[2:0];
    assign signal_eq_139 = signal_select_425 == signal_const_8;
    assign signal_select_426 = signal_wire_46[13:13];
    assign signal_not_52 = ~ signal_select_426;
    assign signal_const_161 = 9'b000100000;
    assign signal_select_427 = signal_wire_44[11:3];
    assign signal_eq_140 = signal_select_427 == signal_const_161;
    assign host_thread_ctrl = signal_wire_45 & signal_eq_140;
    assign signal_and_380 = host_thread_ctrl & signal_wire_43;
    assign signal_and_381 = signal_and_380 & signal_not_52;
    assign signal_and_382 = signal_and_381 & signal_eq_139;
    assign signal_select_428 = signal_inst_30[203:203];
    assign signal_wire_14 = signal_select_428;
    assign signal_select_429 = signal_inst_30[202:200];
    assign signal_wire_15 = signal_select_429;
    assign signal_select_430 = signal_inst_30[199:199];
    assign signal_wire_16 = signal_select_430;
    assign signal_select_431 = signal_inst_30[198:191];
    assign signal_wire_17 = signal_select_431;
    assign signal_select_432 = signal_inst_30[190:183];
    assign signal_wire_18 = signal_select_432;
    assign signal_select_433 = signal_inst_30[182:167];
    assign signal_wire_19 = signal_select_433;
    assign signal_select_434 = signal_inst_30[166:151];
    assign signal_wire_20 = signal_select_434;
    assign signal_select_435 = signal_inst_30[150:135];
    assign signal_wire_21 = signal_select_435;
    assign signal_select_436 = signal_inst_30[134:134];
    assign signal_wire_22 = signal_select_436;
    assign signal_select_437 = signal_inst_30[133:133];
    assign signal_wire_23 = signal_select_437;
    assign signal_select_438 = signal_inst_30[132:132];
    assign signal_wire_24 = signal_select_438;
    assign signal_select_439 = signal_inst_30[131:131];
    assign signal_wire_25 = signal_select_439;
    assign signal_select_440 = signal_inst_30[130:115];
    assign signal_wire_26 = signal_select_440;
    assign signal_select_441 = signal_inst_30[114:114];
    assign signal_wire_27 = signal_select_441;
    assign signal_select_442 = signal_inst_30[113:113];
    assign signal_wire_28 = signal_select_442;
    assign signal_select_443 = signal_inst_30[112:112];
    assign signal_wire_29 = signal_select_443;
    assign signal_select_444 = signal_inst_30[111:96];
    assign signal_wire_30 = signal_select_444;
    assign signal_select_445 = signal_inst_30[95:80];
    assign signal_wire_31 = signal_select_445;
    assign signal_select_446 = signal_inst_30[79:77];
    assign signal_wire_32 = signal_select_446;
    assign signal_select_447 = signal_inst_30[76:61];
    assign signal_wire_33 = signal_select_447;
    assign signal_select_448 = signal_inst_30[60:45];
    assign signal_wire_34 = signal_select_448;
    assign signal_select_449 = signal_inst_30[44:29];
    assign signal_wire_35 = signal_select_449;
    assign signal_select_450 = signal_inst_30[28:13];
    assign signal_wire_36 = signal_select_450;
    assign signal_select_451 = signal_inst_30[12:3];
    assign signal_wire_37 = signal_select_451;
    assign signal_select_452 = signal_inst_30[2:2];
    assign signal_wire_38 = signal_select_452;
    assign signal_select_453 = signal_inst_30[1:1];
    assign signal_wire_39 = signal_select_453;
    assign signal_select_454 = signal_inst_30[0:0];
    assign signal_wire_40 = signal_select_454;
    assign signal_eq_141 = ex_thread == signal_const_8;
    assign signal_and_383 = ex_run & signal_eq_141;
    assign signal_select_455 = signal_inst_21[1:1];
    assign signal_select_456 = signal_inst_22[1:1];
    assign signal_select_457 = signal_inst_23[1:1];
    assign signal_select_458 = signal_inst_24[1:1];
    assign signal_select_459 = signal_inst_25[1:1];
    assign signal_select_460 = signal_inst_26[1:1];
    assign signal_select_461 = signal_inst_28[1:1];
    assign signal_select_462 = signal_inst_31[1:1];
    assign signal_cat_121 = { signal_select_462,
                              signal_select_461,
                              signal_select_460,
                              signal_select_459,
                              signal_select_458,
                              signal_select_457,
                              signal_select_456,
                              signal_select_455 };
    assign signal_select_463 = cfg_addr[1:0];
    assign signal_eq_142 = signal_select_481 == signal_const_6;
    assign signal_and_384 = cfg_write & signal_lt;
    assign signal_and_385 = signal_and_384 & signal_eq_142;
    assign signal_select_464 = signal_wire_49[0:0];
    clock_unit
        clock_0
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_464),
          .write(signal_and_385),
          .write_reg(signal_select_463),
          .write_data(cfg_wdata),
          .tick(signal_inst_21[0:0]),
          .tick_from_edge(signal_inst_21[1:1]),
          .state$limit(signal_inst_21[17:2]),
          .state$ctrl(signal_inst_21[33:18]),
          .state$phase(signal_inst_21[49:34]),
          .state$count(signal_inst_21[65:50]),
          .state$capture(signal_inst_21[81:66]) );
    assign signal_select_465 = signal_inst_21[0:0];
    assign signal_select_466 = cfg_addr[1:0];
    assign signal_eq_143 = signal_select_481 == signal_const_7;
    assign signal_and_386 = cfg_write & signal_lt;
    assign signal_and_387 = signal_and_386 & signal_eq_143;
    assign signal_select_467 = signal_wire_49[1:1];
    clock_unit
        clock_1
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_467),
          .write(signal_and_387),
          .write_reg(signal_select_466),
          .write_data(cfg_wdata),
          .tick(signal_inst_22[0:0]),
          .tick_from_edge(signal_inst_22[1:1]),
          .state$limit(signal_inst_22[17:2]),
          .state$ctrl(signal_inst_22[33:18]),
          .state$phase(signal_inst_22[49:34]),
          .state$count(signal_inst_22[65:50]),
          .state$capture(signal_inst_22[81:66]) );
    assign signal_select_468 = signal_inst_22[0:0];
    assign signal_select_469 = cfg_addr[1:0];
    assign signal_eq_144 = signal_select_481 == signal_const_8;
    assign signal_and_388 = cfg_write & signal_lt;
    assign signal_and_389 = signal_and_388 & signal_eq_144;
    assign signal_select_470 = signal_wire_49[2:2];
    clock_unit
        clock_2
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_470),
          .write(signal_and_389),
          .write_reg(signal_select_469),
          .write_data(cfg_wdata),
          .tick(signal_inst_23[0:0]),
          .tick_from_edge(signal_inst_23[1:1]),
          .state$limit(signal_inst_23[17:2]),
          .state$ctrl(signal_inst_23[33:18]),
          .state$phase(signal_inst_23[49:34]),
          .state$count(signal_inst_23[65:50]),
          .state$capture(signal_inst_23[81:66]) );
    assign signal_select_471 = signal_inst_23[0:0];
    assign signal_select_472 = cfg_addr[1:0];
    assign signal_eq_145 = signal_select_481 == signal_const_9;
    assign signal_and_390 = cfg_write & signal_lt;
    assign signal_and_391 = signal_and_390 & signal_eq_145;
    assign signal_select_473 = signal_wire_49[3:3];
    clock_unit
        clock_3
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_473),
          .write(signal_and_391),
          .write_reg(signal_select_472),
          .write_data(cfg_wdata),
          .tick(signal_inst_24[0:0]),
          .tick_from_edge(signal_inst_24[1:1]),
          .state$limit(signal_inst_24[17:2]),
          .state$ctrl(signal_inst_24[33:18]),
          .state$phase(signal_inst_24[49:34]),
          .state$count(signal_inst_24[65:50]),
          .state$capture(signal_inst_24[81:66]) );
    assign signal_select_474 = signal_inst_24[0:0];
    assign signal_select_475 = cfg_addr[1:0];
    assign signal_eq_146 = signal_select_481 == signal_const_10;
    assign signal_and_392 = cfg_write & signal_lt;
    assign signal_and_393 = signal_and_392 & signal_eq_146;
    assign signal_select_476 = signal_wire_49[4:4];
    clock_unit
        clock_4
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_476),
          .write(signal_and_393),
          .write_reg(signal_select_475),
          .write_data(cfg_wdata),
          .tick(signal_inst_25[0:0]),
          .tick_from_edge(signal_inst_25[1:1]),
          .state$limit(signal_inst_25[17:2]),
          .state$ctrl(signal_inst_25[33:18]),
          .state$phase(signal_inst_25[49:34]),
          .state$count(signal_inst_25[65:50]),
          .state$capture(signal_inst_25[81:66]) );
    assign signal_select_477 = signal_inst_25[0:0];
    assign signal_select_478 = signal_wire_46[15:0];
    assign signal_select_479 = signal_inst_30[282:267];
    assign signal_wire_41 = signal_select_479;
    assign cfg_wdata = host_cfg ? signal_select_478 : signal_wire_41;
    assign signal_select_480 = cfg_addr[1:0];
    assign signal_select_481 = cfg_addr[4:2];
    assign signal_eq_147 = signal_select_481 == signal_const_11;
    assign signal_select_482 = signal_wire_44[7:0];
    assign signal_select_483 = signal_inst_30[265:258];
    assign signal_wire_42 = signal_select_483;
    assign cfg_addr = host_cfg ? signal_select_482 : signal_wire_42;
    assign signal_lt = cfg_addr < signal_const_130;
    assign signal_and_394 = cfg_write & signal_lt;
    assign signal_and_395 = signal_and_394 & signal_eq_147;
    assign signal_select_484 = signal_wire_49[5:5];
    clock_unit
        clock_5
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_484),
          .write(signal_and_395),
          .write_reg(signal_select_480),
          .write_data(cfg_wdata),
          .tick(signal_inst_26[0:0]),
          .tick_from_edge(signal_inst_26[1:1]),
          .state$limit(signal_inst_26[17:2]),
          .state$ctrl(signal_inst_26[33:18]),
          .state$phase(signal_inst_26[49:34]),
          .state$count(signal_inst_26[65:50]),
          .state$capture(signal_inst_26[81:66]) );
    assign signal_select_485 = signal_inst_26[0:0];
    assign signal_cat_122 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_2
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_122),
          .ticks_from_edge(signal_cat_121),
          .pin_in(pin_in),
          .execute(signal_and_383),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_382),
          .host_run(signal_select_424),
          .host_pc(signal_select_423),
          .state$enabled(signal_inst_27[0:0]),
          .state$halted(signal_inst_27[1:1]),
          .state$fault(signal_inst_27[2:2]),
          .state$pc(signal_inst_27[12:3]),
          .state$regs_0(signal_inst_27[28:13]),
          .state$regs_1(signal_inst_27[44:29]),
          .state$regs_2(signal_inst_27[60:45]),
          .state$regs_3(signal_inst_27[76:61]),
          .state$clock(signal_inst_27[79:77]),
          .state$elapsed(signal_inst_27[95:80]),
          .state$target(signal_inst_27[111:96]),
          .state$armed(signal_inst_27[112:112]),
          .state$sealed(signal_inst_27[113:113]),
          .state$next_valid(signal_inst_27[114:114]),
          .state$next_dur(signal_inst_27[130:115]),
          .state$fresh(signal_inst_27[131:131]),
          .state$relaxed(signal_inst_27[132:132]),
          .state$overrun(signal_inst_27[133:133]),
          .state$ev(signal_inst_27[134:134]),
          .state$snapshot(signal_inst_27[150:135]),
          .state$staged$value(signal_inst_27[166:151]),
          .state$staged$mask(signal_inst_27[182:167]),
          .state$staged$oe(signal_inst_27[190:183]),
          .state$staged$oe_mask(signal_inst_27[198:191]),
          .state$staged$clock_valid(signal_inst_27[199:199]),
          .state$staged$clock(signal_inst_27[202:200]),
          .state$staged$restart(signal_inst_27[203:203]),
          .after_deadline$enabled(signal_inst_27[204:204]),
          .after_deadline$halted(signal_inst_27[205:205]),
          .after_deadline$fault(signal_inst_27[206:206]),
          .after_deadline$pc(signal_inst_27[216:207]),
          .after_deadline$regs_0(signal_inst_27[232:217]),
          .after_deadline$regs_1(signal_inst_27[248:233]),
          .after_deadline$regs_2(signal_inst_27[264:249]),
          .after_deadline$regs_3(signal_inst_27[280:265]),
          .after_deadline$clock(signal_inst_27[283:281]),
          .after_deadline$elapsed(signal_inst_27[299:284]),
          .after_deadline$target(signal_inst_27[315:300]),
          .after_deadline$armed(signal_inst_27[316:316]),
          .after_deadline$sealed(signal_inst_27[317:317]),
          .after_deadline$next_valid(signal_inst_27[318:318]),
          .after_deadline$next_dur(signal_inst_27[334:319]),
          .after_deadline$fresh(signal_inst_27[335:335]),
          .after_deadline$relaxed(signal_inst_27[336:336]),
          .after_deadline$overrun(signal_inst_27[337:337]),
          .after_deadline$ev(signal_inst_27[338:338]),
          .after_deadline$snapshot(signal_inst_27[354:339]),
          .after_deadline$staged$value(signal_inst_27[370:355]),
          .after_deadline$staged$mask(signal_inst_27[386:371]),
          .after_deadline$staged$oe(signal_inst_27[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_27[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_27[403:403]),
          .after_deadline$staged$clock(signal_inst_27[406:404]),
          .after_deadline$staged$restart(signal_inst_27[407:407]),
          .commit(signal_inst_27[408:408]),
          .deadline_now(signal_inst_27[409:409]) );
    assign signal_select_486 = signal_inst_27[0:0];
    always @* begin
        case (fetch_thread)
        0:
            signal_mux_120 <= signal_select_491;
        1:
            signal_mux_120 <= signal_select_490;
        2:
            signal_mux_120 <= signal_select_486;
        3:
            signal_mux_120 <= signal_select_422;
        4:
            signal_mux_120 <= signal_select_419;
        5:
            signal_mux_120 <= signal_select_416;
        6:
            signal_mux_120 <= signal_select_413;
        default:
            signal_mux_120 <= signal_select_410;
        endcase
    end
    assign signal_and_396 = signal_mux_120 & signal_not_51;
    assign signal_and_397 = signal_and_396 & signal_not_50;
    assign signal_and_398 = signal_and_397 & signal_not_49;
    assign fetch = signal_and_398 & signal_not_48;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_1 <= signal_const_23;
        else
            signal_reg_1 <= fetch;
    end
    assign ex_valid = signal_reg_1;
    assign signal_and_399 = ex_valid & signal_mux_121;
    assign signal_and_400 = signal_and_399 & signal_not_47;
    assign signal_and_401 = signal_and_400 & signal_not_46;
    assign ex_run = signal_and_401;
    assign signal_and_402 = ex_run & signal_wire_13;
    assign signal_const_170 = 4'b0000;
    assign signal_select_487 = signal_wire_44[11:8];
    assign signal_eq_148 = signal_select_487 == signal_const_170;
    assign host_cfg = signal_wire_45 & signal_eq_148;
    assign cfg_write = host_cfg ? signal_wire_43 : signal_and_402;
    assign signal_and_403 = cfg_write & signal_lt;
    assign signal_and_404 = signal_and_403 & signal_eq_125;
    assign signal_select_488 = signal_wire_49[6:6];
    clock_unit
        clock_6
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_488),
          .write(signal_and_404),
          .write_reg(signal_select_389),
          .write_data(cfg_wdata),
          .tick(signal_inst_28[0:0]),
          .tick_from_edge(signal_inst_28[1:1]),
          .state$limit(signal_inst_28[17:2]),
          .state$ctrl(signal_inst_28[33:18]),
          .state$phase(signal_inst_28[49:34]),
          .state$count(signal_inst_28[65:50]),
          .state$capture(signal_inst_28[81:66]) );
    assign signal_select_489 = signal_inst_28[0:0];
    assign signal_cat_123 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    thread_unit
        thread_1
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_123),
          .ticks_from_edge(signal_cat_110),
          .pin_in(pin_in),
          .execute(signal_and_367),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_366),
          .host_run(signal_select_388),
          .host_pc(signal_select_387),
          .state$enabled(signal_inst_29[0:0]),
          .state$halted(signal_inst_29[1:1]),
          .state$fault(signal_inst_29[2:2]),
          .state$pc(signal_inst_29[12:3]),
          .state$regs_0(signal_inst_29[28:13]),
          .state$regs_1(signal_inst_29[44:29]),
          .state$regs_2(signal_inst_29[60:45]),
          .state$regs_3(signal_inst_29[76:61]),
          .state$clock(signal_inst_29[79:77]),
          .state$elapsed(signal_inst_29[95:80]),
          .state$target(signal_inst_29[111:96]),
          .state$armed(signal_inst_29[112:112]),
          .state$sealed(signal_inst_29[113:113]),
          .state$next_valid(signal_inst_29[114:114]),
          .state$next_dur(signal_inst_29[130:115]),
          .state$fresh(signal_inst_29[131:131]),
          .state$relaxed(signal_inst_29[132:132]),
          .state$overrun(signal_inst_29[133:133]),
          .state$ev(signal_inst_29[134:134]),
          .state$snapshot(signal_inst_29[150:135]),
          .state$staged$value(signal_inst_29[166:151]),
          .state$staged$mask(signal_inst_29[182:167]),
          .state$staged$oe(signal_inst_29[190:183]),
          .state$staged$oe_mask(signal_inst_29[198:191]),
          .state$staged$clock_valid(signal_inst_29[199:199]),
          .state$staged$clock(signal_inst_29[202:200]),
          .state$staged$restart(signal_inst_29[203:203]),
          .after_deadline$enabled(signal_inst_29[204:204]),
          .after_deadline$halted(signal_inst_29[205:205]),
          .after_deadline$fault(signal_inst_29[206:206]),
          .after_deadline$pc(signal_inst_29[216:207]),
          .after_deadline$regs_0(signal_inst_29[232:217]),
          .after_deadline$regs_1(signal_inst_29[248:233]),
          .after_deadline$regs_2(signal_inst_29[264:249]),
          .after_deadline$regs_3(signal_inst_29[280:265]),
          .after_deadline$clock(signal_inst_29[283:281]),
          .after_deadline$elapsed(signal_inst_29[299:284]),
          .after_deadline$target(signal_inst_29[315:300]),
          .after_deadline$armed(signal_inst_29[316:316]),
          .after_deadline$sealed(signal_inst_29[317:317]),
          .after_deadline$next_valid(signal_inst_29[318:318]),
          .after_deadline$next_dur(signal_inst_29[334:319]),
          .after_deadline$fresh(signal_inst_29[335:335]),
          .after_deadline$relaxed(signal_inst_29[336:336]),
          .after_deadline$overrun(signal_inst_29[337:337]),
          .after_deadline$ev(signal_inst_29[338:338]),
          .after_deadline$snapshot(signal_inst_29[354:339]),
          .after_deadline$staged$value(signal_inst_29[370:355]),
          .after_deadline$staged$mask(signal_inst_29[386:371]),
          .after_deadline$staged$oe(signal_inst_29[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_29[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_29[403:403]),
          .after_deadline$staged$clock(signal_inst_29[406:404]),
          .after_deadline$staged$restart(signal_inst_29[407:407]),
          .commit(signal_inst_29[408:408]),
          .deadline_now(signal_inst_29[409:409]) );
    assign signal_select_490 = signal_inst_29[0:0];
    assign signal_select_491 = signal_inst_32[0:0];
    assign signal_const_172 = 4'b1111;
    assign signal_select_492 = signal_wire_44[3:0];
    assign signal_eq_149 = signal_select_492 == signal_const_172;
    assign signal_and_405 = host_slot & signal_wire_43;
    assign signal_and_406 = signal_and_405 & signal_eq_149;
    assign signal_select_493 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_2 <= signal_const_13;
        else
            if (signal_and_406)
                signal_reg_2 <= signal_select_493;
    end
    assign signal_const_174 = 4'b1110;
    assign signal_select_494 = signal_wire_44[3:0];
    assign signal_eq_150 = signal_select_494 == signal_const_174;
    assign signal_and_407 = host_slot & signal_wire_43;
    assign signal_and_408 = signal_and_407 & signal_eq_150;
    assign signal_select_495 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_3 <= signal_const_12;
        else
            if (signal_and_408)
                signal_reg_3 <= signal_select_495;
    end
    assign signal_const_176 = 4'b1101;
    assign signal_select_496 = signal_wire_44[3:0];
    assign signal_eq_151 = signal_select_496 == signal_const_176;
    assign signal_and_409 = host_slot & signal_wire_43;
    assign signal_and_410 = signal_and_409 & signal_eq_151;
    assign signal_select_497 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_4 <= signal_const_11;
        else
            if (signal_and_410)
                signal_reg_4 <= signal_select_497;
    end
    assign signal_const_178 = 4'b1100;
    assign signal_select_498 = signal_wire_44[3:0];
    assign signal_eq_152 = signal_select_498 == signal_const_178;
    assign signal_and_411 = host_slot & signal_wire_43;
    assign signal_and_412 = signal_and_411 & signal_eq_152;
    assign signal_select_499 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_5 <= signal_const_10;
        else
            if (signal_and_412)
                signal_reg_5 <= signal_select_499;
    end
    assign signal_const_180 = 4'b1011;
    assign signal_select_500 = signal_wire_44[3:0];
    assign signal_eq_153 = signal_select_500 == signal_const_180;
    assign signal_and_413 = host_slot & signal_wire_43;
    assign signal_and_414 = signal_and_413 & signal_eq_153;
    assign signal_select_501 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_6 <= signal_const_9;
        else
            if (signal_and_414)
                signal_reg_6 <= signal_select_501;
    end
    assign signal_const_182 = 4'b1010;
    assign signal_select_502 = signal_wire_44[3:0];
    assign signal_eq_154 = signal_select_502 == signal_const_182;
    assign signal_and_415 = host_slot & signal_wire_43;
    assign signal_and_416 = signal_and_415 & signal_eq_154;
    assign signal_select_503 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_7 <= signal_const_8;
        else
            if (signal_and_416)
                signal_reg_7 <= signal_select_503;
    end
    assign signal_const_184 = 4'b1001;
    assign signal_select_504 = signal_wire_44[3:0];
    assign signal_eq_155 = signal_select_504 == signal_const_184;
    assign signal_and_417 = host_slot & signal_wire_43;
    assign signal_and_418 = signal_and_417 & signal_eq_155;
    assign signal_select_505 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_8 <= signal_const_7;
        else
            if (signal_and_418)
                signal_reg_8 <= signal_select_505;
    end
    assign signal_const_186 = 4'b1000;
    assign signal_select_506 = signal_wire_44[3:0];
    assign signal_eq_156 = signal_select_506 == signal_const_186;
    assign signal_and_419 = host_slot & signal_wire_43;
    assign signal_and_420 = signal_and_419 & signal_eq_156;
    assign signal_select_507 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_9 <= signal_const_6;
        else
            if (signal_and_420)
                signal_reg_9 <= signal_select_507;
    end
    assign signal_const_188 = 4'b0111;
    assign signal_select_508 = signal_wire_44[3:0];
    assign signal_eq_157 = signal_select_508 == signal_const_188;
    assign signal_and_421 = host_slot & signal_wire_43;
    assign signal_and_422 = signal_and_421 & signal_eq_157;
    assign signal_select_509 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_10 <= signal_const_13;
        else
            if (signal_and_422)
                signal_reg_10 <= signal_select_509;
    end
    assign signal_const_190 = 4'b0110;
    assign signal_select_510 = signal_wire_44[3:0];
    assign signal_eq_158 = signal_select_510 == signal_const_190;
    assign signal_and_423 = host_slot & signal_wire_43;
    assign signal_and_424 = signal_and_423 & signal_eq_158;
    assign signal_select_511 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_11 <= signal_const_12;
        else
            if (signal_and_424)
                signal_reg_11 <= signal_select_511;
    end
    assign signal_const_192 = 4'b0101;
    assign signal_select_512 = signal_wire_44[3:0];
    assign signal_eq_159 = signal_select_512 == signal_const_192;
    assign signal_and_425 = host_slot & signal_wire_43;
    assign signal_and_426 = signal_and_425 & signal_eq_159;
    assign signal_select_513 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_12 <= signal_const_11;
        else
            if (signal_and_426)
                signal_reg_12 <= signal_select_513;
    end
    assign signal_const_194 = 4'b0100;
    assign signal_select_514 = signal_wire_44[3:0];
    assign signal_eq_160 = signal_select_514 == signal_const_194;
    assign signal_and_427 = host_slot & signal_wire_43;
    assign signal_and_428 = signal_and_427 & signal_eq_160;
    assign signal_select_515 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_13 <= signal_const_10;
        else
            if (signal_and_428)
                signal_reg_13 <= signal_select_515;
    end
    assign signal_const_196 = 4'b0011;
    assign signal_select_516 = signal_wire_44[3:0];
    assign signal_eq_161 = signal_select_516 == signal_const_196;
    assign signal_and_429 = host_slot & signal_wire_43;
    assign signal_and_430 = signal_and_429 & signal_eq_161;
    assign signal_select_517 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_14 <= signal_const_9;
        else
            if (signal_and_430)
                signal_reg_14 <= signal_select_517;
    end
    assign signal_const_198 = 4'b0010;
    assign signal_select_518 = signal_wire_44[3:0];
    assign signal_eq_162 = signal_select_518 == signal_const_198;
    assign signal_and_431 = host_slot & signal_wire_43;
    assign signal_and_432 = signal_and_431 & signal_eq_162;
    assign signal_select_519 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_15 <= signal_const_8;
        else
            if (signal_and_432)
                signal_reg_15 <= signal_select_519;
    end
    assign signal_const_200 = 4'b0001;
    assign signal_select_520 = signal_wire_44[3:0];
    assign signal_eq_163 = signal_select_520 == signal_const_200;
    assign signal_and_433 = host_slot & signal_wire_43;
    assign signal_and_434 = signal_and_433 & signal_eq_163;
    assign signal_select_521 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_16 <= signal_const_7;
        else
            if (signal_and_434)
                signal_reg_16 <= signal_select_521;
    end
    assign signal_select_522 = signal_wire_44[3:0];
    assign signal_eq_164 = signal_select_522 == signal_const_170;
    assign signal_wire_43 = host$write;
    assign signal_const_203 = 8'b00010010;
    assign signal_wire_44 = host$addr;
    assign signal_select_523 = signal_wire_44[11:4];
    assign signal_eq_165 = signal_select_523 == signal_const_203;
    assign signal_wire_45 = host$valid;
    assign host_slot = signal_wire_45 & signal_eq_165;
    assign signal_and_435 = host_slot & signal_wire_43;
    assign signal_and_436 = signal_and_435 & signal_eq_164;
    assign signal_wire_46 = host$wdata;
    assign signal_select_524 = signal_wire_46[2:0];
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_17 <= signal_const_6;
        else
            if (signal_and_436)
                signal_reg_17 <= signal_select_524;
    end
    assign signal_add = slot + signal_const_200;
    assign signal_wire_47 = signal_add;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            slot <= signal_const_170;
        else
            slot <= signal_wire_47;
    end
    always @* begin
        case (slot)
        0:
            fetch_thread <= signal_reg_17;
        1:
            fetch_thread <= signal_reg_16;
        2:
            fetch_thread <= signal_reg_15;
        3:
            fetch_thread <= signal_reg_14;
        4:
            fetch_thread <= signal_reg_13;
        5:
            fetch_thread <= signal_reg_12;
        6:
            fetch_thread <= signal_reg_11;
        7:
            fetch_thread <= signal_reg_10;
        8:
            fetch_thread <= signal_reg_9;
        9:
            fetch_thread <= signal_reg_8;
        10:
            fetch_thread <= signal_reg_7;
        11:
            fetch_thread <= signal_reg_6;
        12:
            fetch_thread <= signal_reg_5;
        13:
            fetch_thread <= signal_reg_4;
        14:
            fetch_thread <= signal_reg_3;
        default:
            fetch_thread <= signal_reg_2;
        endcase
    end
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_18 <= signal_const_6;
        else
            signal_reg_18 <= fetch_thread;
    end
    assign ex_thread = signal_reg_18;
    always @* begin
        case (ex_thread)
        0:
            signal_mux_121 <= signal_select_491;
        1:
            signal_mux_121 <= signal_select_490;
        2:
            signal_mux_121 <= signal_select_486;
        3:
            signal_mux_121 <= signal_select_422;
        4:
            signal_mux_121 <= signal_select_419;
        5:
            signal_mux_121 <= signal_select_416;
        6:
            signal_mux_121 <= signal_select_413;
        default:
            signal_mux_121 <= signal_select_410;
        endcase
    end
    execute
        execute
        ( .th$enabled(signal_mux_121),
          .th$halted(signal_mux_118),
          .th$fault(signal_mux_116),
          .th$pc(signal_mux_115),
          .th$regs_0(signal_mux_114),
          .th$regs_1(signal_mux_113),
          .th$regs_2(signal_mux_112),
          .th$regs_3(signal_mux_111),
          .th$clock(signal_mux_110),
          .th$elapsed(signal_mux_109),
          .th$target(signal_mux_108),
          .th$armed(signal_mux_107),
          .th$sealed(signal_mux_117),
          .th$next_valid(signal_mux_106),
          .th$next_dur(signal_mux_105),
          .th$fresh(signal_mux_104),
          .th$relaxed(signal_mux_103),
          .th$overrun(signal_mux_102),
          .th$ev(signal_mux_101),
          .th$snapshot(signal_mux_100),
          .th$staged$value(signal_mux_99),
          .th$staged$mask(signal_mux_98),
          .th$staged$oe(signal_mux_97),
          .th$staged$oe_mask(signal_mux_96),
          .th$staged$clock_valid(signal_mux_95),
          .th$staged$clock(signal_mux_94),
          .th$staged$restart(signal_mux_93),
          .instr(signal_wire_12),
          .pin_in(pin_in),
          .pin_out(signal_wire_53),
          .pin_oe(signal_wire_11),
          .open_drain(open_drain),
          .cfg_rdata(cfg_rdata),
          .cfg_busy(host_cfg),
          .deadline_now(signal_mux_61),
          .pull_data(signal_mux_60),
          .pull_empty(signal_mux_59),
          .push_full(signal_mux_58),
          .next$enabled(signal_inst_30[0:0]),
          .next$halted(signal_inst_30[1:1]),
          .next$fault(signal_inst_30[2:2]),
          .next$pc(signal_inst_30[12:3]),
          .next$regs_0(signal_inst_30[28:13]),
          .next$regs_1(signal_inst_30[44:29]),
          .next$regs_2(signal_inst_30[60:45]),
          .next$regs_3(signal_inst_30[76:61]),
          .next$clock(signal_inst_30[79:77]),
          .next$elapsed(signal_inst_30[95:80]),
          .next$target(signal_inst_30[111:96]),
          .next$armed(signal_inst_30[112:112]),
          .next$sealed(signal_inst_30[113:113]),
          .next$next_valid(signal_inst_30[114:114]),
          .next$next_dur(signal_inst_30[130:115]),
          .next$fresh(signal_inst_30[131:131]),
          .next$relaxed(signal_inst_30[132:132]),
          .next$overrun(signal_inst_30[133:133]),
          .next$ev(signal_inst_30[134:134]),
          .next$snapshot(signal_inst_30[150:135]),
          .next$staged$value(signal_inst_30[166:151]),
          .next$staged$mask(signal_inst_30[182:167]),
          .next$staged$oe(signal_inst_30[190:183]),
          .next$staged$oe_mask(signal_inst_30[198:191]),
          .next$staged$clock_valid(signal_inst_30[199:199]),
          .next$staged$clock(signal_inst_30[202:200]),
          .next$staged$restart(signal_inst_30[203:203]),
          .commit(signal_inst_30[204:204]),
          .committed$value(signal_inst_30[220:205]),
          .committed$mask(signal_inst_30[236:221]),
          .committed$oe(signal_inst_30[244:237]),
          .committed$oe_mask(signal_inst_30[252:245]),
          .committed$clock_valid(signal_inst_30[253:253]),
          .committed$clock(signal_inst_30[256:254]),
          .committed$restart(signal_inst_30[257:257]),
          .cfg_addr(signal_inst_30[265:258]),
          .cfg_write(signal_inst_30[266:266]),
          .cfg_wdata(signal_inst_30[282:267]),
          .push(signal_inst_30[283:283]),
          .push_data(signal_inst_30[299:284]),
          .pull(signal_inst_30[300:300]) );
    assign signal_select_525 = signal_inst_30[253:253];
    assign signal_wire_48 = signal_select_525;
    assign signal_mux_122 = signal_select_528 ? signal_select_218 : signal_wire_48;
    assign signal_and_437 = signal_or_90 & signal_mux_122;
    assign signal_and_438 = signal_and_437 & signal_mux_57;
    assign signal_and_439 = signal_and_438 & signal_eq_81;
    assign signal_or_83 = signal_and_439 | signal_and_251;
    assign signal_or_84 = signal_or_83 | signal_and_248;
    assign signal_or_85 = signal_or_84 | signal_and_245;
    assign signal_or_86 = signal_or_85 | signal_and_242;
    assign signal_or_87 = signal_or_86 | signal_and_239;
    assign signal_or_88 = signal_or_87 | signal_and_236;
    assign signal_or_89 = signal_or_88 | signal_and_233;
    assign signal_cat_124 = { signal_or_89,
                              signal_or_64,
                              signal_or_57,
                              signal_or_50,
                              signal_or_43,
                              signal_or_36,
                              signal_or_29,
                              signal_or_22 };
    assign signal_wire_49 = signal_cat_124;
    assign signal_select_526 = signal_wire_49[7:7];
    assign signal_not_53 = ~ pin_in;
    assign signal_and_440 = signal_not_53 & prev_in;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            prev_in <= signal_const_17;
        else
            prev_in <= pin_in;
    end
    assign signal_not_54 = ~ prev_in;
    assign signal_and_441 = pin_in & signal_not_54;
    assign signal_wire_50 = pins;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            sync0 <= signal_const_17;
        else
            sync0 <= signal_wire_50;
    end
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            pin_in <= signal_const_17;
        else
            pin_in <= sync0;
    end
    clock_unit
        clock_7
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .pin_in(pin_in),
          .rise(signal_and_441),
          .fall(signal_and_440),
          .restart(signal_select_526),
          .write(signal_and_62),
          .write_reg(signal_select_102),
          .write_data(cfg_wdata),
          .tick(signal_inst_31[0:0]),
          .tick_from_edge(signal_inst_31[1:1]),
          .state$limit(signal_inst_31[17:2]),
          .state$ctrl(signal_inst_31[33:18]),
          .state$phase(signal_inst_31[49:34]),
          .state$count(signal_inst_31[65:50]),
          .state$capture(signal_inst_31[81:66]) );
    assign signal_select_527 = signal_inst_31[0:0];
    assign signal_cat_125 = { signal_select_527,
                              signal_select_489,
                              signal_select_485,
                              signal_select_477,
                              signal_select_474,
                              signal_select_471,
                              signal_select_468,
                              signal_select_465 };
    assign signal_wire_51 = reset;
    assign signal_wire_52 = clock;
    thread_unit
        thread_0
        ( .clock(signal_wire_52),
          .reset(signal_wire_51),
          .ticks(signal_cat_125),
          .ticks_from_edge(signal_cat_107),
          .pin_in(pin_in),
          .execute(signal_and_60),
          .executed$enabled(signal_wire_40),
          .executed$halted(signal_wire_39),
          .executed$fault(signal_wire_38),
          .executed$pc(signal_wire_37),
          .executed$regs_0(signal_wire_36),
          .executed$regs_1(signal_wire_35),
          .executed$regs_2(signal_wire_34),
          .executed$regs_3(signal_wire_33),
          .executed$clock(signal_wire_32),
          .executed$elapsed(signal_wire_31),
          .executed$target(signal_wire_30),
          .executed$armed(signal_wire_29),
          .executed$sealed(signal_wire_28),
          .executed$next_valid(signal_wire_27),
          .executed$next_dur(signal_wire_26),
          .executed$fresh(signal_wire_25),
          .executed$relaxed(signal_wire_24),
          .executed$overrun(signal_wire_23),
          .executed$ev(signal_wire_22),
          .executed$snapshot(signal_wire_21),
          .executed$staged$value(signal_wire_20),
          .executed$staged$mask(signal_wire_19),
          .executed$staged$oe(signal_wire_18),
          .executed$staged$oe_mask(signal_wire_17),
          .executed$staged$clock_valid(signal_wire_16),
          .executed$staged$clock(signal_wire_15),
          .executed$staged$restart(signal_wire_14),
          .host_write(signal_and_59),
          .host_run(signal_select_101),
          .host_pc(signal_select_100),
          .state$enabled(signal_inst_32[0:0]),
          .state$halted(signal_inst_32[1:1]),
          .state$fault(signal_inst_32[2:2]),
          .state$pc(signal_inst_32[12:3]),
          .state$regs_0(signal_inst_32[28:13]),
          .state$regs_1(signal_inst_32[44:29]),
          .state$regs_2(signal_inst_32[60:45]),
          .state$regs_3(signal_inst_32[76:61]),
          .state$clock(signal_inst_32[79:77]),
          .state$elapsed(signal_inst_32[95:80]),
          .state$target(signal_inst_32[111:96]),
          .state$armed(signal_inst_32[112:112]),
          .state$sealed(signal_inst_32[113:113]),
          .state$next_valid(signal_inst_32[114:114]),
          .state$next_dur(signal_inst_32[130:115]),
          .state$fresh(signal_inst_32[131:131]),
          .state$relaxed(signal_inst_32[132:132]),
          .state$overrun(signal_inst_32[133:133]),
          .state$ev(signal_inst_32[134:134]),
          .state$snapshot(signal_inst_32[150:135]),
          .state$staged$value(signal_inst_32[166:151]),
          .state$staged$mask(signal_inst_32[182:167]),
          .state$staged$oe(signal_inst_32[190:183]),
          .state$staged$oe_mask(signal_inst_32[198:191]),
          .state$staged$clock_valid(signal_inst_32[199:199]),
          .state$staged$clock(signal_inst_32[202:200]),
          .state$staged$restart(signal_inst_32[203:203]),
          .after_deadline$enabled(signal_inst_32[204:204]),
          .after_deadline$halted(signal_inst_32[205:205]),
          .after_deadline$fault(signal_inst_32[206:206]),
          .after_deadline$pc(signal_inst_32[216:207]),
          .after_deadline$regs_0(signal_inst_32[232:217]),
          .after_deadline$regs_1(signal_inst_32[248:233]),
          .after_deadline$regs_2(signal_inst_32[264:249]),
          .after_deadline$regs_3(signal_inst_32[280:265]),
          .after_deadline$clock(signal_inst_32[283:281]),
          .after_deadline$elapsed(signal_inst_32[299:284]),
          .after_deadline$target(signal_inst_32[315:300]),
          .after_deadline$armed(signal_inst_32[316:316]),
          .after_deadline$sealed(signal_inst_32[317:317]),
          .after_deadline$next_valid(signal_inst_32[318:318]),
          .after_deadline$next_dur(signal_inst_32[334:319]),
          .after_deadline$fresh(signal_inst_32[335:335]),
          .after_deadline$relaxed(signal_inst_32[336:336]),
          .after_deadline$overrun(signal_inst_32[337:337]),
          .after_deadline$ev(signal_inst_32[338:338]),
          .after_deadline$snapshot(signal_inst_32[354:339]),
          .after_deadline$staged$value(signal_inst_32[370:355]),
          .after_deadline$staged$mask(signal_inst_32[386:371]),
          .after_deadline$staged$oe(signal_inst_32[394:387]),
          .after_deadline$staged$oe_mask(signal_inst_32[402:395]),
          .after_deadline$staged$clock_valid(signal_inst_32[403:403]),
          .after_deadline$staged$clock(signal_inst_32[406:404]),
          .after_deadline$staged$restart(signal_inst_32[407:407]),
          .commit(signal_inst_32[408:408]),
          .deadline_now(signal_inst_32[409:409]) );
    assign signal_select_528 = signal_inst_32[408:408];
    assign signal_or_90 = signal_select_528 | signal_and_58;
    assign signal_mux_123 = signal_or_90 ? signal_or_8 : signal_mux_34;
    assign signal_or_91 = signal_mux_123 | signal_mux_11;
    assign signal_and_442 = signal_or_91 & signal_not_20;
    always @(posedge signal_wire_52 or posedge signal_wire_51) begin
        if (signal_wire_51)
            signal_reg_19 <= signal_const_17;
        else
            signal_reg_19 <= signal_and_442;
    end
    assign signal_wire_53 = signal_reg_19;
    assign pin_out = signal_wire_53;
    assign pin_oe = signal_wire_11;
    assign host_rdata = signal_mux_9;
    assign program$addr = signal_mux_2;
    assign program$write = signal_and;
    assign program$wdata = signal_wire_46;
    assign state$sync0 = sync0;
    assign state$pin_in = pin_in;
    assign state$prev_in = prev_in;
    assign state$pin_out = signal_wire_53;
    assign state$pin_oe = signal_wire_11;
    assign state$open_drain = open_drain;
    assign state$slot = slot;
    assign state$slot_table_0 = signal_reg_17;
    assign state$slot_table_1 = signal_reg_16;
    assign state$slot_table_2 = signal_reg_15;
    assign state$slot_table_3 = signal_reg_14;
    assign state$slot_table_4 = signal_reg_13;
    assign state$slot_table_5 = signal_reg_12;
    assign state$slot_table_6 = signal_reg_11;
    assign state$slot_table_7 = signal_reg_10;
    assign state$slot_table_8 = signal_reg_9;
    assign state$slot_table_9 = signal_reg_8;
    assign state$slot_table_10 = signal_reg_7;
    assign state$slot_table_11 = signal_reg_6;
    assign state$slot_table_12 = signal_reg_5;
    assign state$slot_table_13 = signal_reg_4;
    assign state$slot_table_14 = signal_reg_3;
    assign state$slot_table_15 = signal_reg_2;
    assign state$ex_valid = ex_valid;
    assign state$ex_thread = ex_thread;
    assign state$ex_instr = signal_mux;
    assign state$clocks$limit_0 = signal_select_180;
    assign state$clocks$ctrl_0 = signal_select_179;
    assign state$clocks$phase_0 = signal_select_178;
    assign state$clocks$count_0 = signal_select_47;
    assign state$clocks$capture_0 = signal_select_177;
    assign state$clocks$limit_1 = signal_select_176;
    assign state$clocks$ctrl_1 = signal_select_175;
    assign state$clocks$phase_1 = signal_select_174;
    assign state$clocks$count_1 = signal_select_46;
    assign state$clocks$capture_1 = signal_select_173;
    assign state$clocks$limit_2 = signal_select_172;
    assign state$clocks$ctrl_2 = signal_select_171;
    assign state$clocks$phase_2 = signal_select_170;
    assign state$clocks$count_2 = signal_select_45;
    assign state$clocks$capture_2 = signal_select_169;
    assign state$clocks$limit_3 = signal_select_168;
    assign state$clocks$ctrl_3 = signal_select_167;
    assign state$clocks$phase_3 = signal_select_166;
    assign state$clocks$count_3 = signal_select_44;
    assign state$clocks$capture_3 = signal_select_165;
    assign state$clocks$limit_4 = signal_select_164;
    assign state$clocks$ctrl_4 = signal_select_163;
    assign state$clocks$phase_4 = signal_select_162;
    assign state$clocks$count_4 = signal_select_43;
    assign state$clocks$capture_4 = signal_select_161;
    assign state$clocks$limit_5 = signal_select_160;
    assign state$clocks$ctrl_5 = signal_select_159;
    assign state$clocks$phase_5 = signal_select_158;
    assign state$clocks$count_5 = signal_select_42;
    assign state$clocks$capture_5 = signal_select_157;
    assign state$clocks$limit_6 = signal_select_156;
    assign state$clocks$ctrl_6 = signal_select_155;
    assign state$clocks$phase_6 = signal_select_154;
    assign state$clocks$count_6 = signal_select_41;
    assign state$clocks$capture_6 = signal_select_153;
    assign state$clocks$limit_7 = signal_select_152;
    assign state$clocks$ctrl_7 = signal_select_151;
    assign state$clocks$phase_7 = signal_select_150;
    assign state$clocks$count_7 = signal_select_40;
    assign state$clocks$capture_7 = signal_select_149;
    assign state$threads$enabled_0 = signal_select_491;
    assign state$threads$halted_0 = signal_select_407;
    assign state$threads$fault_0 = signal_select_386;
    assign state$threads$pc_0 = signal_select_378;
    assign state$threads$regs_0_0 = signal_select_370;
    assign state$threads$regs_1_0 = signal_select_362;
    assign state$threads$regs_2_0 = signal_select_354;
    assign state$threads$regs_3_0 = signal_select_346;
    assign state$threads$clock_0 = signal_select_338;
    assign state$threads$elapsed_0 = signal_select_39;
    assign state$threads$target_0 = signal_select_322;
    assign state$threads$armed_0 = signal_select_97;
    assign state$threads$sealed_0 = signal_select_398;
    assign state$threads$next_valid_0 = signal_select_306;
    assign state$threads$next_dur_0 = signal_select_298;
    assign state$threads$fresh_0 = signal_select_38;
    assign state$threads$relaxed_0 = signal_select_37;
    assign state$threads$overrun_0 = signal_select_274;
    assign state$threads$ev_0 = signal_select_36;
    assign state$threads$snapshot_0 = signal_select_35;
    assign state$threads$staged$value_0 = signal_select_250;
    assign state$threads$staged$mask_0 = signal_select_242;
    assign state$threads$staged$oe_0 = signal_select_234;
    assign state$threads$staged$oe_mask_0 = signal_select_226;
    assign state$threads$staged$clock_valid_0 = signal_select_218;
    assign state$threads$staged$clock_0 = signal_select_210;
    assign state$threads$staged$restart_0 = signal_select_202;
    assign state$threads$enabled_1 = signal_select_490;
    assign state$threads$halted_1 = signal_select_406;
    assign state$threads$fault_1 = signal_select_385;
    assign state$threads$pc_1 = signal_select_377;
    assign state$threads$regs_0_1 = signal_select_369;
    assign state$threads$regs_1_1 = signal_select_361;
    assign state$threads$regs_2_1 = signal_select_353;
    assign state$threads$regs_3_1 = signal_select_345;
    assign state$threads$clock_1 = signal_select_337;
    assign state$threads$elapsed_1 = signal_select_34;
    assign state$threads$target_1 = signal_select_321;
    assign state$threads$armed_1 = signal_select_96;
    assign state$threads$sealed_1 = signal_select_397;
    assign state$threads$next_valid_1 = signal_select_305;
    assign state$threads$next_dur_1 = signal_select_297;
    assign state$threads$fresh_1 = signal_select_33;
    assign state$threads$relaxed_1 = signal_select_32;
    assign state$threads$overrun_1 = signal_select_273;
    assign state$threads$ev_1 = signal_select_31;
    assign state$threads$snapshot_1 = signal_select_30;
    assign state$threads$staged$value_1 = signal_select_249;
    assign state$threads$staged$mask_1 = signal_select_241;
    assign state$threads$staged$oe_1 = signal_select_233;
    assign state$threads$staged$oe_mask_1 = signal_select_225;
    assign state$threads$staged$clock_valid_1 = signal_select_217;
    assign state$threads$staged$clock_1 = signal_select_209;
    assign state$threads$staged$restart_1 = signal_select_201;
    assign state$threads$enabled_2 = signal_select_486;
    assign state$threads$halted_2 = signal_select_405;
    assign state$threads$fault_2 = signal_select_384;
    assign state$threads$pc_2 = signal_select_376;
    assign state$threads$regs_0_2 = signal_select_368;
    assign state$threads$regs_1_2 = signal_select_360;
    assign state$threads$regs_2_2 = signal_select_352;
    assign state$threads$regs_3_2 = signal_select_344;
    assign state$threads$clock_2 = signal_select_336;
    assign state$threads$elapsed_2 = signal_select_29;
    assign state$threads$target_2 = signal_select_320;
    assign state$threads$armed_2 = signal_select_95;
    assign state$threads$sealed_2 = signal_select_396;
    assign state$threads$next_valid_2 = signal_select_304;
    assign state$threads$next_dur_2 = signal_select_296;
    assign state$threads$fresh_2 = signal_select_28;
    assign state$threads$relaxed_2 = signal_select_27;
    assign state$threads$overrun_2 = signal_select_272;
    assign state$threads$ev_2 = signal_select_26;
    assign state$threads$snapshot_2 = signal_select_25;
    assign state$threads$staged$value_2 = signal_select_248;
    assign state$threads$staged$mask_2 = signal_select_240;
    assign state$threads$staged$oe_2 = signal_select_232;
    assign state$threads$staged$oe_mask_2 = signal_select_224;
    assign state$threads$staged$clock_valid_2 = signal_select_216;
    assign state$threads$staged$clock_2 = signal_select_208;
    assign state$threads$staged$restart_2 = signal_select_200;
    assign state$threads$enabled_3 = signal_select_422;
    assign state$threads$halted_3 = signal_select_404;
    assign state$threads$fault_3 = signal_select_383;
    assign state$threads$pc_3 = signal_select_375;
    assign state$threads$regs_0_3 = signal_select_367;
    assign state$threads$regs_1_3 = signal_select_359;
    assign state$threads$regs_2_3 = signal_select_351;
    assign state$threads$regs_3_3 = signal_select_343;
    assign state$threads$clock_3 = signal_select_335;
    assign state$threads$elapsed_3 = signal_select_24;
    assign state$threads$target_3 = signal_select_319;
    assign state$threads$armed_3 = signal_select_94;
    assign state$threads$sealed_3 = signal_select_395;
    assign state$threads$next_valid_3 = signal_select_303;
    assign state$threads$next_dur_3 = signal_select_295;
    assign state$threads$fresh_3 = signal_select_23;
    assign state$threads$relaxed_3 = signal_select_22;
    assign state$threads$overrun_3 = signal_select_271;
    assign state$threads$ev_3 = signal_select_21;
    assign state$threads$snapshot_3 = signal_select_20;
    assign state$threads$staged$value_3 = signal_select_247;
    assign state$threads$staged$mask_3 = signal_select_239;
    assign state$threads$staged$oe_3 = signal_select_231;
    assign state$threads$staged$oe_mask_3 = signal_select_223;
    assign state$threads$staged$clock_valid_3 = signal_select_215;
    assign state$threads$staged$clock_3 = signal_select_207;
    assign state$threads$staged$restart_3 = signal_select_199;
    assign state$threads$enabled_4 = signal_select_419;
    assign state$threads$halted_4 = signal_select_403;
    assign state$threads$fault_4 = signal_select_382;
    assign state$threads$pc_4 = signal_select_374;
    assign state$threads$regs_0_4 = signal_select_366;
    assign state$threads$regs_1_4 = signal_select_358;
    assign state$threads$regs_2_4 = signal_select_350;
    assign state$threads$regs_3_4 = signal_select_342;
    assign state$threads$clock_4 = signal_select_334;
    assign state$threads$elapsed_4 = signal_select_19;
    assign state$threads$target_4 = signal_select_318;
    assign state$threads$armed_4 = signal_select_93;
    assign state$threads$sealed_4 = signal_select_394;
    assign state$threads$next_valid_4 = signal_select_302;
    assign state$threads$next_dur_4 = signal_select_294;
    assign state$threads$fresh_4 = signal_select_18;
    assign state$threads$relaxed_4 = signal_select_17;
    assign state$threads$overrun_4 = signal_select_270;
    assign state$threads$ev_4 = signal_select_16;
    assign state$threads$snapshot_4 = signal_select_15;
    assign state$threads$staged$value_4 = signal_select_246;
    assign state$threads$staged$mask_4 = signal_select_238;
    assign state$threads$staged$oe_4 = signal_select_230;
    assign state$threads$staged$oe_mask_4 = signal_select_222;
    assign state$threads$staged$clock_valid_4 = signal_select_214;
    assign state$threads$staged$clock_4 = signal_select_206;
    assign state$threads$staged$restart_4 = signal_select_198;
    assign state$threads$enabled_5 = signal_select_416;
    assign state$threads$halted_5 = signal_select_402;
    assign state$threads$fault_5 = signal_select_381;
    assign state$threads$pc_5 = signal_select_373;
    assign state$threads$regs_0_5 = signal_select_365;
    assign state$threads$regs_1_5 = signal_select_357;
    assign state$threads$regs_2_5 = signal_select_349;
    assign state$threads$regs_3_5 = signal_select_341;
    assign state$threads$clock_5 = signal_select_333;
    assign state$threads$elapsed_5 = signal_select_14;
    assign state$threads$target_5 = signal_select_317;
    assign state$threads$armed_5 = signal_select_92;
    assign state$threads$sealed_5 = signal_select_393;
    assign state$threads$next_valid_5 = signal_select_301;
    assign state$threads$next_dur_5 = signal_select_293;
    assign state$threads$fresh_5 = signal_select_13;
    assign state$threads$relaxed_5 = signal_select_12;
    assign state$threads$overrun_5 = signal_select_269;
    assign state$threads$ev_5 = signal_select_11;
    assign state$threads$snapshot_5 = signal_select_10;
    assign state$threads$staged$value_5 = signal_select_245;
    assign state$threads$staged$mask_5 = signal_select_237;
    assign state$threads$staged$oe_5 = signal_select_229;
    assign state$threads$staged$oe_mask_5 = signal_select_221;
    assign state$threads$staged$clock_valid_5 = signal_select_213;
    assign state$threads$staged$clock_5 = signal_select_205;
    assign state$threads$staged$restart_5 = signal_select_197;
    assign state$threads$enabled_6 = signal_select_413;
    assign state$threads$halted_6 = signal_select_401;
    assign state$threads$fault_6 = signal_select_380;
    assign state$threads$pc_6 = signal_select_372;
    assign state$threads$regs_0_6 = signal_select_364;
    assign state$threads$regs_1_6 = signal_select_356;
    assign state$threads$regs_2_6 = signal_select_348;
    assign state$threads$regs_3_6 = signal_select_340;
    assign state$threads$clock_6 = signal_select_332;
    assign state$threads$elapsed_6 = signal_select_9;
    assign state$threads$target_6 = signal_select_316;
    assign state$threads$armed_6 = signal_select_91;
    assign state$threads$sealed_6 = signal_select_392;
    assign state$threads$next_valid_6 = signal_select_300;
    assign state$threads$next_dur_6 = signal_select_292;
    assign state$threads$fresh_6 = signal_select_8;
    assign state$threads$relaxed_6 = signal_select_7;
    assign state$threads$overrun_6 = signal_select_268;
    assign state$threads$ev_6 = signal_select_6;
    assign state$threads$snapshot_6 = signal_select_5;
    assign state$threads$staged$value_6 = signal_select_244;
    assign state$threads$staged$mask_6 = signal_select_236;
    assign state$threads$staged$oe_6 = signal_select_228;
    assign state$threads$staged$oe_mask_6 = signal_select_220;
    assign state$threads$staged$clock_valid_6 = signal_select_212;
    assign state$threads$staged$clock_6 = signal_select_204;
    assign state$threads$staged$restart_6 = signal_select_196;
    assign state$threads$enabled_7 = signal_select_410;
    assign state$threads$halted_7 = signal_select_400;
    assign state$threads$fault_7 = signal_select_379;
    assign state$threads$pc_7 = signal_select_371;
    assign state$threads$regs_0_7 = signal_select_363;
    assign state$threads$regs_1_7 = signal_select_355;
    assign state$threads$regs_2_7 = signal_select_347;
    assign state$threads$regs_3_7 = signal_select_339;
    assign state$threads$clock_7 = signal_select_331;
    assign state$threads$elapsed_7 = signal_select_4;
    assign state$threads$target_7 = signal_select_315;
    assign state$threads$armed_7 = signal_select_90;
    assign state$threads$sealed_7 = signal_select_391;
    assign state$threads$next_valid_7 = signal_select_299;
    assign state$threads$next_dur_7 = signal_select_291;
    assign state$threads$fresh_7 = signal_select_3;
    assign state$threads$relaxed_7 = signal_select_2;
    assign state$threads$overrun_7 = signal_select_267;
    assign state$threads$ev_7 = signal_select_1;
    assign state$threads$snapshot_7 = signal_select;
    assign state$threads$staged$value_7 = signal_select_243;
    assign state$threads$staged$mask_7 = signal_select_235;
    assign state$threads$staged$oe_7 = signal_select_227;
    assign state$threads$staged$oe_mask_7 = signal_select_219;
    assign state$threads$staged$clock_valid_7 = signal_select_211;
    assign state$threads$staged$clock_7 = signal_select_203;
    assign state$threads$staged$restart_7 = signal_select_195;
    assign state$to_thread_count_0 = signal_select_50;
    assign state$to_thread_count_1 = signal_select_51;
    assign state$to_thread_count_2 = signal_select_52;
    assign state$to_thread_count_3 = signal_select_53;
    assign state$to_thread_count_4 = signal_select_54;
    assign state$to_thread_count_5 = signal_select_55;
    assign state$to_thread_count_6 = signal_select_56;
    assign state$to_thread_count_7 = signal_select_57;
    assign state$to_host_count_0 = signal_select_58;
    assign state$to_host_count_1 = signal_select_59;
    assign state$to_host_count_2 = signal_select_60;
    assign state$to_host_count_3 = signal_select_61;
    assign state$to_host_count_4 = signal_select_62;
    assign state$to_host_count_5 = signal_select_63;
    assign state$to_host_count_6 = signal_select_64;
    assign state$to_host_count_7 = signal_select_65;
    assign state$lost = lost;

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
    state$clocks$limit_1,
    state$clocks$ctrl_1,
    state$clocks$phase_1,
    state$clocks$count_1,
    state$clocks$capture_1,
    state$clocks$limit_2,
    state$clocks$ctrl_2,
    state$clocks$phase_2,
    state$clocks$count_2,
    state$clocks$capture_2,
    state$clocks$limit_3,
    state$clocks$ctrl_3,
    state$clocks$phase_3,
    state$clocks$count_3,
    state$clocks$capture_3,
    state$clocks$limit_4,
    state$clocks$ctrl_4,
    state$clocks$phase_4,
    state$clocks$count_4,
    state$clocks$capture_4,
    state$clocks$limit_5,
    state$clocks$ctrl_5,
    state$clocks$phase_5,
    state$clocks$count_5,
    state$clocks$capture_5,
    state$clocks$limit_6,
    state$clocks$ctrl_6,
    state$clocks$phase_6,
    state$clocks$count_6,
    state$clocks$capture_6,
    state$clocks$limit_7,
    state$clocks$ctrl_7,
    state$clocks$phase_7,
    state$clocks$count_7,
    state$clocks$capture_7,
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
    state$lost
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
    output [15:0] state$clocks$limit_1;
    output [15:0] state$clocks$ctrl_1;
    output [15:0] state$clocks$phase_1;
    output [15:0] state$clocks$count_1;
    output [15:0] state$clocks$capture_1;
    output [15:0] state$clocks$limit_2;
    output [15:0] state$clocks$ctrl_2;
    output [15:0] state$clocks$phase_2;
    output [15:0] state$clocks$count_2;
    output [15:0] state$clocks$capture_2;
    output [15:0] state$clocks$limit_3;
    output [15:0] state$clocks$ctrl_3;
    output [15:0] state$clocks$phase_3;
    output [15:0] state$clocks$count_3;
    output [15:0] state$clocks$capture_3;
    output [15:0] state$clocks$limit_4;
    output [15:0] state$clocks$ctrl_4;
    output [15:0] state$clocks$phase_4;
    output [15:0] state$clocks$count_4;
    output [15:0] state$clocks$capture_4;
    output [15:0] state$clocks$limit_5;
    output [15:0] state$clocks$ctrl_5;
    output [15:0] state$clocks$phase_5;
    output [15:0] state$clocks$count_5;
    output [15:0] state$clocks$capture_5;
    output [15:0] state$clocks$limit_6;
    output [15:0] state$clocks$ctrl_6;
    output [15:0] state$clocks$phase_6;
    output [15:0] state$clocks$count_6;
    output [15:0] state$clocks$capture_6;
    output [15:0] state$clocks$limit_7;
    output [15:0] state$clocks$ctrl_7;
    output [15:0] state$clocks$phase_7;
    output [15:0] state$clocks$count_7;
    output [15:0] state$clocks$capture_7;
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

    wire [7:0] signal_select;
    wire [2:0] signal_select_1;
    wire [2:0] signal_select_2;
    wire [2:0] signal_select_3;
    wire [2:0] signal_select_4;
    wire [2:0] signal_select_5;
    wire [2:0] signal_select_6;
    wire [2:0] signal_select_7;
    wire [2:0] signal_select_8;
    wire [2:0] signal_select_9;
    wire [2:0] signal_select_10;
    wire [2:0] signal_select_11;
    wire [2:0] signal_select_12;
    wire [2:0] signal_select_13;
    wire [2:0] signal_select_14;
    wire [2:0] signal_select_15;
    wire [2:0] signal_select_16;
    wire signal_select_17;
    wire [2:0] signal_select_18;
    wire signal_select_19;
    wire [7:0] signal_select_20;
    wire [7:0] signal_select_21;
    wire [15:0] signal_select_22;
    wire [15:0] signal_select_23;
    wire [15:0] signal_select_24;
    wire signal_select_25;
    wire signal_select_26;
    wire signal_select_27;
    wire signal_select_28;
    wire [15:0] signal_select_29;
    wire signal_select_30;
    wire signal_select_31;
    wire signal_select_32;
    wire [15:0] signal_select_33;
    wire [15:0] signal_select_34;
    wire [2:0] signal_select_35;
    wire [15:0] signal_select_36;
    wire [15:0] signal_select_37;
    wire [15:0] signal_select_38;
    wire [15:0] signal_select_39;
    wire [9:0] signal_select_40;
    wire signal_select_41;
    wire signal_select_42;
    wire signal_select_43;
    wire signal_select_44;
    wire [2:0] signal_select_45;
    wire signal_select_46;
    wire [7:0] signal_select_47;
    wire [7:0] signal_select_48;
    wire [15:0] signal_select_49;
    wire [15:0] signal_select_50;
    wire [15:0] signal_select_51;
    wire signal_select_52;
    wire signal_select_53;
    wire signal_select_54;
    wire signal_select_55;
    wire [15:0] signal_select_56;
    wire signal_select_57;
    wire signal_select_58;
    wire signal_select_59;
    wire [15:0] signal_select_60;
    wire [15:0] signal_select_61;
    wire [2:0] signal_select_62;
    wire [15:0] signal_select_63;
    wire [15:0] signal_select_64;
    wire [15:0] signal_select_65;
    wire [15:0] signal_select_66;
    wire [9:0] signal_select_67;
    wire signal_select_68;
    wire signal_select_69;
    wire signal_select_70;
    wire signal_select_71;
    wire [2:0] signal_select_72;
    wire signal_select_73;
    wire [7:0] signal_select_74;
    wire [7:0] signal_select_75;
    wire [15:0] signal_select_76;
    wire [15:0] signal_select_77;
    wire [15:0] signal_select_78;
    wire signal_select_79;
    wire signal_select_80;
    wire signal_select_81;
    wire signal_select_82;
    wire [15:0] signal_select_83;
    wire signal_select_84;
    wire signal_select_85;
    wire signal_select_86;
    wire [15:0] signal_select_87;
    wire [15:0] signal_select_88;
    wire [2:0] signal_select_89;
    wire [15:0] signal_select_90;
    wire [15:0] signal_select_91;
    wire [15:0] signal_select_92;
    wire [15:0] signal_select_93;
    wire [9:0] signal_select_94;
    wire signal_select_95;
    wire signal_select_96;
    wire signal_select_97;
    wire signal_select_98;
    wire [2:0] signal_select_99;
    wire signal_select_100;
    wire [7:0] signal_select_101;
    wire [7:0] signal_select_102;
    wire [15:0] signal_select_103;
    wire [15:0] signal_select_104;
    wire [15:0] signal_select_105;
    wire signal_select_106;
    wire signal_select_107;
    wire signal_select_108;
    wire signal_select_109;
    wire [15:0] signal_select_110;
    wire signal_select_111;
    wire signal_select_112;
    wire signal_select_113;
    wire [15:0] signal_select_114;
    wire [15:0] signal_select_115;
    wire [2:0] signal_select_116;
    wire [15:0] signal_select_117;
    wire [15:0] signal_select_118;
    wire [15:0] signal_select_119;
    wire [15:0] signal_select_120;
    wire [9:0] signal_select_121;
    wire signal_select_122;
    wire signal_select_123;
    wire signal_select_124;
    wire signal_select_125;
    wire [2:0] signal_select_126;
    wire signal_select_127;
    wire [7:0] signal_select_128;
    wire [7:0] signal_select_129;
    wire [15:0] signal_select_130;
    wire [15:0] signal_select_131;
    wire [15:0] signal_select_132;
    wire signal_select_133;
    wire signal_select_134;
    wire signal_select_135;
    wire signal_select_136;
    wire [15:0] signal_select_137;
    wire signal_select_138;
    wire signal_select_139;
    wire signal_select_140;
    wire [15:0] signal_select_141;
    wire [15:0] signal_select_142;
    wire [2:0] signal_select_143;
    wire [15:0] signal_select_144;
    wire [15:0] signal_select_145;
    wire [15:0] signal_select_146;
    wire [15:0] signal_select_147;
    wire [9:0] signal_select_148;
    wire signal_select_149;
    wire signal_select_150;
    wire signal_select_151;
    wire signal_select_152;
    wire [2:0] signal_select_153;
    wire signal_select_154;
    wire [7:0] signal_select_155;
    wire [7:0] signal_select_156;
    wire [15:0] signal_select_157;
    wire [15:0] signal_select_158;
    wire [15:0] signal_select_159;
    wire signal_select_160;
    wire signal_select_161;
    wire signal_select_162;
    wire signal_select_163;
    wire [15:0] signal_select_164;
    wire signal_select_165;
    wire signal_select_166;
    wire signal_select_167;
    wire [15:0] signal_select_168;
    wire [15:0] signal_select_169;
    wire [2:0] signal_select_170;
    wire [15:0] signal_select_171;
    wire [15:0] signal_select_172;
    wire [15:0] signal_select_173;
    wire [15:0] signal_select_174;
    wire [9:0] signal_select_175;
    wire signal_select_176;
    wire signal_select_177;
    wire signal_select_178;
    wire signal_select_179;
    wire [2:0] signal_select_180;
    wire signal_select_181;
    wire [7:0] signal_select_182;
    wire [7:0] signal_select_183;
    wire [15:0] signal_select_184;
    wire [15:0] signal_select_185;
    wire [15:0] signal_select_186;
    wire signal_select_187;
    wire signal_select_188;
    wire signal_select_189;
    wire signal_select_190;
    wire [15:0] signal_select_191;
    wire signal_select_192;
    wire signal_select_193;
    wire signal_select_194;
    wire [15:0] signal_select_195;
    wire [15:0] signal_select_196;
    wire [2:0] signal_select_197;
    wire [15:0] signal_select_198;
    wire [15:0] signal_select_199;
    wire [15:0] signal_select_200;
    wire [15:0] signal_select_201;
    wire [9:0] signal_select_202;
    wire signal_select_203;
    wire signal_select_204;
    wire signal_select_205;
    wire signal_select_206;
    wire [2:0] signal_select_207;
    wire signal_select_208;
    wire [7:0] signal_select_209;
    wire [7:0] signal_select_210;
    wire [15:0] signal_select_211;
    wire [15:0] signal_select_212;
    wire [15:0] signal_select_213;
    wire signal_select_214;
    wire signal_select_215;
    wire signal_select_216;
    wire signal_select_217;
    wire [15:0] signal_select_218;
    wire signal_select_219;
    wire signal_select_220;
    wire signal_select_221;
    wire [15:0] signal_select_222;
    wire [15:0] signal_select_223;
    wire [2:0] signal_select_224;
    wire [15:0] signal_select_225;
    wire [15:0] signal_select_226;
    wire [15:0] signal_select_227;
    wire [15:0] signal_select_228;
    wire [9:0] signal_select_229;
    wire signal_select_230;
    wire signal_select_231;
    wire signal_select_232;
    wire [15:0] signal_select_233;
    wire [15:0] signal_select_234;
    wire [15:0] signal_select_235;
    wire [15:0] signal_select_236;
    wire [15:0] signal_select_237;
    wire [15:0] signal_select_238;
    wire [15:0] signal_select_239;
    wire [15:0] signal_select_240;
    wire [15:0] signal_select_241;
    wire [15:0] signal_select_242;
    wire [15:0] signal_select_243;
    wire [15:0] signal_select_244;
    wire [15:0] signal_select_245;
    wire [15:0] signal_select_246;
    wire [15:0] signal_select_247;
    wire [15:0] signal_select_248;
    wire [15:0] signal_select_249;
    wire [15:0] signal_select_250;
    wire [15:0] signal_select_251;
    wire [15:0] signal_select_252;
    wire [15:0] signal_select_253;
    wire [15:0] signal_select_254;
    wire [15:0] signal_select_255;
    wire [15:0] signal_select_256;
    wire [15:0] signal_select_257;
    wire [15:0] signal_select_258;
    wire [15:0] signal_select_259;
    wire [15:0] signal_select_260;
    wire [15:0] signal_select_261;
    wire [15:0] signal_select_262;
    wire [15:0] signal_select_263;
    wire [15:0] signal_select_264;
    wire [15:0] signal_select_265;
    wire [15:0] signal_select_266;
    wire [15:0] signal_select_267;
    wire [15:0] signal_select_268;
    wire [15:0] signal_select_269;
    wire [15:0] signal_select_270;
    wire [15:0] signal_select_271;
    wire [15:0] signal_select_272;
    wire [31:0] signal_select_273;
    wire [2:0] signal_select_274;
    wire signal_select_275;
    wire [2:0] signal_select_276;
    wire [2:0] signal_select_277;
    wire [2:0] signal_select_278;
    wire [2:0] signal_select_279;
    wire [2:0] signal_select_280;
    wire [2:0] signal_select_281;
    wire [2:0] signal_select_282;
    wire [2:0] signal_select_283;
    wire [2:0] signal_select_284;
    wire [2:0] signal_select_285;
    wire [2:0] signal_select_286;
    wire [2:0] signal_select_287;
    wire [2:0] signal_select_288;
    wire [2:0] signal_select_289;
    wire [2:0] signal_select_290;
    wire [2:0] signal_select_291;
    wire [3:0] signal_select_292;
    wire [7:0] signal_select_293;
    wire [7:0] signal_select_294;
    wire [15:0] signal_select_295;
    wire [15:0] signal_select_296;
    wire [15:0] signal_select_297;
    wire [15:0] signal_select_298;
    wire [31:0] signal_select_299;
    wire [7:0] signal_select_300;
    wire signal_and;
    reg [31:0] program_flops[0:15];
    wire [3:0] signal_select_301;
    wire [31:0] signal_mem_read_port;
    wire [15:0] signal_const;
    wire [7:0] signal_const_2;
    wire signal_const_3;
    wire [15:0] signal_const_8;
    wire [15:0] signal_select_302;
    wire signal_not;
    wire [15:0] signal_inst;
    wire [15:0] signal_wire;
    wire [31:0] signal_select_303;
    wire [15:0] signal_select_304;
    wire signal_not_1;
    wire signal_select_305;
    wire vdd;
    wire block_clock;
    wire [15:0] signal_inst_1;
    wire [15:0] signal_wire_1;
    wire [31:0] block_word;
    wire [3:0] signal_const_18;
    wire [9:0] signal_select_306;
    wire [7:0] address;
    wire [3:0] signal_select_307;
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
    wire [2594:0] signal_inst_2;
    wire [15:0] signal_select_308;
    assign signal_select = signal_inst_2[2594:2587];
    assign signal_select_1 = signal_inst_2[2586:2584];
    assign signal_select_2 = signal_inst_2[2583:2581];
    assign signal_select_3 = signal_inst_2[2580:2578];
    assign signal_select_4 = signal_inst_2[2577:2575];
    assign signal_select_5 = signal_inst_2[2574:2572];
    assign signal_select_6 = signal_inst_2[2571:2569];
    assign signal_select_7 = signal_inst_2[2568:2566];
    assign signal_select_8 = signal_inst_2[2565:2563];
    assign signal_select_9 = signal_inst_2[2562:2560];
    assign signal_select_10 = signal_inst_2[2559:2557];
    assign signal_select_11 = signal_inst_2[2556:2554];
    assign signal_select_12 = signal_inst_2[2553:2551];
    assign signal_select_13 = signal_inst_2[2550:2548];
    assign signal_select_14 = signal_inst_2[2547:2545];
    assign signal_select_15 = signal_inst_2[2544:2542];
    assign signal_select_16 = signal_inst_2[2541:2539];
    assign signal_select_17 = signal_inst_2[2538:2538];
    assign signal_select_18 = signal_inst_2[2537:2535];
    assign signal_select_19 = signal_inst_2[2534:2534];
    assign signal_select_20 = signal_inst_2[2533:2526];
    assign signal_select_21 = signal_inst_2[2525:2518];
    assign signal_select_22 = signal_inst_2[2517:2502];
    assign signal_select_23 = signal_inst_2[2501:2486];
    assign signal_select_24 = signal_inst_2[2485:2470];
    assign signal_select_25 = signal_inst_2[2469:2469];
    assign signal_select_26 = signal_inst_2[2468:2468];
    assign signal_select_27 = signal_inst_2[2467:2467];
    assign signal_select_28 = signal_inst_2[2466:2466];
    assign signal_select_29 = signal_inst_2[2465:2450];
    assign signal_select_30 = signal_inst_2[2449:2449];
    assign signal_select_31 = signal_inst_2[2448:2448];
    assign signal_select_32 = signal_inst_2[2447:2447];
    assign signal_select_33 = signal_inst_2[2446:2431];
    assign signal_select_34 = signal_inst_2[2430:2415];
    assign signal_select_35 = signal_inst_2[2414:2412];
    assign signal_select_36 = signal_inst_2[2411:2396];
    assign signal_select_37 = signal_inst_2[2395:2380];
    assign signal_select_38 = signal_inst_2[2379:2364];
    assign signal_select_39 = signal_inst_2[2363:2348];
    assign signal_select_40 = signal_inst_2[2347:2338];
    assign signal_select_41 = signal_inst_2[2337:2337];
    assign signal_select_42 = signal_inst_2[2336:2336];
    assign signal_select_43 = signal_inst_2[2335:2335];
    assign signal_select_44 = signal_inst_2[2334:2334];
    assign signal_select_45 = signal_inst_2[2333:2331];
    assign signal_select_46 = signal_inst_2[2330:2330];
    assign signal_select_47 = signal_inst_2[2329:2322];
    assign signal_select_48 = signal_inst_2[2321:2314];
    assign signal_select_49 = signal_inst_2[2313:2298];
    assign signal_select_50 = signal_inst_2[2297:2282];
    assign signal_select_51 = signal_inst_2[2281:2266];
    assign signal_select_52 = signal_inst_2[2265:2265];
    assign signal_select_53 = signal_inst_2[2264:2264];
    assign signal_select_54 = signal_inst_2[2263:2263];
    assign signal_select_55 = signal_inst_2[2262:2262];
    assign signal_select_56 = signal_inst_2[2261:2246];
    assign signal_select_57 = signal_inst_2[2245:2245];
    assign signal_select_58 = signal_inst_2[2244:2244];
    assign signal_select_59 = signal_inst_2[2243:2243];
    assign signal_select_60 = signal_inst_2[2242:2227];
    assign signal_select_61 = signal_inst_2[2226:2211];
    assign signal_select_62 = signal_inst_2[2210:2208];
    assign signal_select_63 = signal_inst_2[2207:2192];
    assign signal_select_64 = signal_inst_2[2191:2176];
    assign signal_select_65 = signal_inst_2[2175:2160];
    assign signal_select_66 = signal_inst_2[2159:2144];
    assign signal_select_67 = signal_inst_2[2143:2134];
    assign signal_select_68 = signal_inst_2[2133:2133];
    assign signal_select_69 = signal_inst_2[2132:2132];
    assign signal_select_70 = signal_inst_2[2131:2131];
    assign signal_select_71 = signal_inst_2[2130:2130];
    assign signal_select_72 = signal_inst_2[2129:2127];
    assign signal_select_73 = signal_inst_2[2126:2126];
    assign signal_select_74 = signal_inst_2[2125:2118];
    assign signal_select_75 = signal_inst_2[2117:2110];
    assign signal_select_76 = signal_inst_2[2109:2094];
    assign signal_select_77 = signal_inst_2[2093:2078];
    assign signal_select_78 = signal_inst_2[2077:2062];
    assign signal_select_79 = signal_inst_2[2061:2061];
    assign signal_select_80 = signal_inst_2[2060:2060];
    assign signal_select_81 = signal_inst_2[2059:2059];
    assign signal_select_82 = signal_inst_2[2058:2058];
    assign signal_select_83 = signal_inst_2[2057:2042];
    assign signal_select_84 = signal_inst_2[2041:2041];
    assign signal_select_85 = signal_inst_2[2040:2040];
    assign signal_select_86 = signal_inst_2[2039:2039];
    assign signal_select_87 = signal_inst_2[2038:2023];
    assign signal_select_88 = signal_inst_2[2022:2007];
    assign signal_select_89 = signal_inst_2[2006:2004];
    assign signal_select_90 = signal_inst_2[2003:1988];
    assign signal_select_91 = signal_inst_2[1987:1972];
    assign signal_select_92 = signal_inst_2[1971:1956];
    assign signal_select_93 = signal_inst_2[1955:1940];
    assign signal_select_94 = signal_inst_2[1939:1930];
    assign signal_select_95 = signal_inst_2[1929:1929];
    assign signal_select_96 = signal_inst_2[1928:1928];
    assign signal_select_97 = signal_inst_2[1927:1927];
    assign signal_select_98 = signal_inst_2[1926:1926];
    assign signal_select_99 = signal_inst_2[1925:1923];
    assign signal_select_100 = signal_inst_2[1922:1922];
    assign signal_select_101 = signal_inst_2[1921:1914];
    assign signal_select_102 = signal_inst_2[1913:1906];
    assign signal_select_103 = signal_inst_2[1905:1890];
    assign signal_select_104 = signal_inst_2[1889:1874];
    assign signal_select_105 = signal_inst_2[1873:1858];
    assign signal_select_106 = signal_inst_2[1857:1857];
    assign signal_select_107 = signal_inst_2[1856:1856];
    assign signal_select_108 = signal_inst_2[1855:1855];
    assign signal_select_109 = signal_inst_2[1854:1854];
    assign signal_select_110 = signal_inst_2[1853:1838];
    assign signal_select_111 = signal_inst_2[1837:1837];
    assign signal_select_112 = signal_inst_2[1836:1836];
    assign signal_select_113 = signal_inst_2[1835:1835];
    assign signal_select_114 = signal_inst_2[1834:1819];
    assign signal_select_115 = signal_inst_2[1818:1803];
    assign signal_select_116 = signal_inst_2[1802:1800];
    assign signal_select_117 = signal_inst_2[1799:1784];
    assign signal_select_118 = signal_inst_2[1783:1768];
    assign signal_select_119 = signal_inst_2[1767:1752];
    assign signal_select_120 = signal_inst_2[1751:1736];
    assign signal_select_121 = signal_inst_2[1735:1726];
    assign signal_select_122 = signal_inst_2[1725:1725];
    assign signal_select_123 = signal_inst_2[1724:1724];
    assign signal_select_124 = signal_inst_2[1723:1723];
    assign signal_select_125 = signal_inst_2[1722:1722];
    assign signal_select_126 = signal_inst_2[1721:1719];
    assign signal_select_127 = signal_inst_2[1718:1718];
    assign signal_select_128 = signal_inst_2[1717:1710];
    assign signal_select_129 = signal_inst_2[1709:1702];
    assign signal_select_130 = signal_inst_2[1701:1686];
    assign signal_select_131 = signal_inst_2[1685:1670];
    assign signal_select_132 = signal_inst_2[1669:1654];
    assign signal_select_133 = signal_inst_2[1653:1653];
    assign signal_select_134 = signal_inst_2[1652:1652];
    assign signal_select_135 = signal_inst_2[1651:1651];
    assign signal_select_136 = signal_inst_2[1650:1650];
    assign signal_select_137 = signal_inst_2[1649:1634];
    assign signal_select_138 = signal_inst_2[1633:1633];
    assign signal_select_139 = signal_inst_2[1632:1632];
    assign signal_select_140 = signal_inst_2[1631:1631];
    assign signal_select_141 = signal_inst_2[1630:1615];
    assign signal_select_142 = signal_inst_2[1614:1599];
    assign signal_select_143 = signal_inst_2[1598:1596];
    assign signal_select_144 = signal_inst_2[1595:1580];
    assign signal_select_145 = signal_inst_2[1579:1564];
    assign signal_select_146 = signal_inst_2[1563:1548];
    assign signal_select_147 = signal_inst_2[1547:1532];
    assign signal_select_148 = signal_inst_2[1531:1522];
    assign signal_select_149 = signal_inst_2[1521:1521];
    assign signal_select_150 = signal_inst_2[1520:1520];
    assign signal_select_151 = signal_inst_2[1519:1519];
    assign signal_select_152 = signal_inst_2[1518:1518];
    assign signal_select_153 = signal_inst_2[1517:1515];
    assign signal_select_154 = signal_inst_2[1514:1514];
    assign signal_select_155 = signal_inst_2[1513:1506];
    assign signal_select_156 = signal_inst_2[1505:1498];
    assign signal_select_157 = signal_inst_2[1497:1482];
    assign signal_select_158 = signal_inst_2[1481:1466];
    assign signal_select_159 = signal_inst_2[1465:1450];
    assign signal_select_160 = signal_inst_2[1449:1449];
    assign signal_select_161 = signal_inst_2[1448:1448];
    assign signal_select_162 = signal_inst_2[1447:1447];
    assign signal_select_163 = signal_inst_2[1446:1446];
    assign signal_select_164 = signal_inst_2[1445:1430];
    assign signal_select_165 = signal_inst_2[1429:1429];
    assign signal_select_166 = signal_inst_2[1428:1428];
    assign signal_select_167 = signal_inst_2[1427:1427];
    assign signal_select_168 = signal_inst_2[1426:1411];
    assign signal_select_169 = signal_inst_2[1410:1395];
    assign signal_select_170 = signal_inst_2[1394:1392];
    assign signal_select_171 = signal_inst_2[1391:1376];
    assign signal_select_172 = signal_inst_2[1375:1360];
    assign signal_select_173 = signal_inst_2[1359:1344];
    assign signal_select_174 = signal_inst_2[1343:1328];
    assign signal_select_175 = signal_inst_2[1327:1318];
    assign signal_select_176 = signal_inst_2[1317:1317];
    assign signal_select_177 = signal_inst_2[1316:1316];
    assign signal_select_178 = signal_inst_2[1315:1315];
    assign signal_select_179 = signal_inst_2[1314:1314];
    assign signal_select_180 = signal_inst_2[1313:1311];
    assign signal_select_181 = signal_inst_2[1310:1310];
    assign signal_select_182 = signal_inst_2[1309:1302];
    assign signal_select_183 = signal_inst_2[1301:1294];
    assign signal_select_184 = signal_inst_2[1293:1278];
    assign signal_select_185 = signal_inst_2[1277:1262];
    assign signal_select_186 = signal_inst_2[1261:1246];
    assign signal_select_187 = signal_inst_2[1245:1245];
    assign signal_select_188 = signal_inst_2[1244:1244];
    assign signal_select_189 = signal_inst_2[1243:1243];
    assign signal_select_190 = signal_inst_2[1242:1242];
    assign signal_select_191 = signal_inst_2[1241:1226];
    assign signal_select_192 = signal_inst_2[1225:1225];
    assign signal_select_193 = signal_inst_2[1224:1224];
    assign signal_select_194 = signal_inst_2[1223:1223];
    assign signal_select_195 = signal_inst_2[1222:1207];
    assign signal_select_196 = signal_inst_2[1206:1191];
    assign signal_select_197 = signal_inst_2[1190:1188];
    assign signal_select_198 = signal_inst_2[1187:1172];
    assign signal_select_199 = signal_inst_2[1171:1156];
    assign signal_select_200 = signal_inst_2[1155:1140];
    assign signal_select_201 = signal_inst_2[1139:1124];
    assign signal_select_202 = signal_inst_2[1123:1114];
    assign signal_select_203 = signal_inst_2[1113:1113];
    assign signal_select_204 = signal_inst_2[1112:1112];
    assign signal_select_205 = signal_inst_2[1111:1111];
    assign signal_select_206 = signal_inst_2[1110:1110];
    assign signal_select_207 = signal_inst_2[1109:1107];
    assign signal_select_208 = signal_inst_2[1106:1106];
    assign signal_select_209 = signal_inst_2[1105:1098];
    assign signal_select_210 = signal_inst_2[1097:1090];
    assign signal_select_211 = signal_inst_2[1089:1074];
    assign signal_select_212 = signal_inst_2[1073:1058];
    assign signal_select_213 = signal_inst_2[1057:1042];
    assign signal_select_214 = signal_inst_2[1041:1041];
    assign signal_select_215 = signal_inst_2[1040:1040];
    assign signal_select_216 = signal_inst_2[1039:1039];
    assign signal_select_217 = signal_inst_2[1038:1038];
    assign signal_select_218 = signal_inst_2[1037:1022];
    assign signal_select_219 = signal_inst_2[1021:1021];
    assign signal_select_220 = signal_inst_2[1020:1020];
    assign signal_select_221 = signal_inst_2[1019:1019];
    assign signal_select_222 = signal_inst_2[1018:1003];
    assign signal_select_223 = signal_inst_2[1002:987];
    assign signal_select_224 = signal_inst_2[986:984];
    assign signal_select_225 = signal_inst_2[983:968];
    assign signal_select_226 = signal_inst_2[967:952];
    assign signal_select_227 = signal_inst_2[951:936];
    assign signal_select_228 = signal_inst_2[935:920];
    assign signal_select_229 = signal_inst_2[919:910];
    assign signal_select_230 = signal_inst_2[909:909];
    assign signal_select_231 = signal_inst_2[908:908];
    assign signal_select_232 = signal_inst_2[907:907];
    assign signal_select_233 = signal_inst_2[906:891];
    assign signal_select_234 = signal_inst_2[890:875];
    assign signal_select_235 = signal_inst_2[874:859];
    assign signal_select_236 = signal_inst_2[858:843];
    assign signal_select_237 = signal_inst_2[842:827];
    assign signal_select_238 = signal_inst_2[826:811];
    assign signal_select_239 = signal_inst_2[810:795];
    assign signal_select_240 = signal_inst_2[794:779];
    assign signal_select_241 = signal_inst_2[778:763];
    assign signal_select_242 = signal_inst_2[762:747];
    assign signal_select_243 = signal_inst_2[746:731];
    assign signal_select_244 = signal_inst_2[730:715];
    assign signal_select_245 = signal_inst_2[714:699];
    assign signal_select_246 = signal_inst_2[698:683];
    assign signal_select_247 = signal_inst_2[682:667];
    assign signal_select_248 = signal_inst_2[666:651];
    assign signal_select_249 = signal_inst_2[650:635];
    assign signal_select_250 = signal_inst_2[634:619];
    assign signal_select_251 = signal_inst_2[618:603];
    assign signal_select_252 = signal_inst_2[602:587];
    assign signal_select_253 = signal_inst_2[586:571];
    assign signal_select_254 = signal_inst_2[570:555];
    assign signal_select_255 = signal_inst_2[554:539];
    assign signal_select_256 = signal_inst_2[538:523];
    assign signal_select_257 = signal_inst_2[522:507];
    assign signal_select_258 = signal_inst_2[506:491];
    assign signal_select_259 = signal_inst_2[490:475];
    assign signal_select_260 = signal_inst_2[474:459];
    assign signal_select_261 = signal_inst_2[458:443];
    assign signal_select_262 = signal_inst_2[442:427];
    assign signal_select_263 = signal_inst_2[426:411];
    assign signal_select_264 = signal_inst_2[410:395];
    assign signal_select_265 = signal_inst_2[394:379];
    assign signal_select_266 = signal_inst_2[378:363];
    assign signal_select_267 = signal_inst_2[362:347];
    assign signal_select_268 = signal_inst_2[346:331];
    assign signal_select_269 = signal_inst_2[330:315];
    assign signal_select_270 = signal_inst_2[314:299];
    assign signal_select_271 = signal_inst_2[298:283];
    assign signal_select_272 = signal_inst_2[282:267];
    assign signal_select_273 = signal_inst_2[266:235];
    assign signal_select_274 = signal_inst_2[234:232];
    assign signal_select_275 = signal_inst_2[231:231];
    assign signal_select_276 = signal_inst_2[230:228];
    assign signal_select_277 = signal_inst_2[227:225];
    assign signal_select_278 = signal_inst_2[224:222];
    assign signal_select_279 = signal_inst_2[221:219];
    assign signal_select_280 = signal_inst_2[218:216];
    assign signal_select_281 = signal_inst_2[215:213];
    assign signal_select_282 = signal_inst_2[212:210];
    assign signal_select_283 = signal_inst_2[209:207];
    assign signal_select_284 = signal_inst_2[206:204];
    assign signal_select_285 = signal_inst_2[203:201];
    assign signal_select_286 = signal_inst_2[200:198];
    assign signal_select_287 = signal_inst_2[197:195];
    assign signal_select_288 = signal_inst_2[194:192];
    assign signal_select_289 = signal_inst_2[191:189];
    assign signal_select_290 = signal_inst_2[188:186];
    assign signal_select_291 = signal_inst_2[185:183];
    assign signal_select_292 = signal_inst_2[182:179];
    assign signal_select_293 = signal_inst_2[178:171];
    assign signal_select_294 = signal_inst_2[170:163];
    assign signal_select_295 = signal_inst_2[162:147];
    assign signal_select_296 = signal_inst_2[146:131];
    assign signal_select_297 = signal_inst_2[130:115];
    assign signal_select_298 = signal_inst_2[114:99];
    assign signal_select_299 = signal_inst_2[55:24];
    assign signal_select_300 = signal_inst_2[23:16];
    assign signal_and = signal_select_305 & in_flops;
    always @(posedge signal_wire_9) begin
        if (signal_and)
            program_flops[signal_select_301] <= signal_select_303;
    end
    assign signal_select_301 = address[3:0];
    assign signal_mem_read_port = program_flops[signal_select_301];
    assign signal_const = 16'b0000000000000000;
    assign signal_const_2 = 8'b00000000;
    assign signal_const_3 = 1'b0;
    assign signal_const_8 = 16'b1111111111111111;
    assign signal_select_302 = signal_select_303[15:0];
    assign signal_not = ~ signal_select_305;
    RM_IHPSG13_1P_256x16_c2_bm_bist
        program_block_0
        ( .A_CLK(block_clock),
          .A_MEN(vdd),
          .A_WEN(signal_select_305),
          .A_REN(signal_not),
          .A_ADDR(address),
          .A_DIN(signal_select_302),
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
    assign signal_select_303 = signal_inst_2[98:67];
    assign signal_select_304 = signal_select_303[31:16];
    assign signal_not_1 = ~ signal_select_305;
    assign signal_select_305 = signal_inst_2[66:66];
    assign vdd = 1'b1;
    assign block_clock = ~ signal_wire_9;
    RM_IHPSG13_1P_256x16_c2_bm_bist
        program_block_1
        ( .A_CLK(block_clock),
          .A_MEN(vdd),
          .A_WEN(signal_select_305),
          .A_REN(signal_not_1),
          .A_ADDR(address),
          .A_DIN(signal_select_304),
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
    assign signal_select_306 = signal_inst_2[65:56];
    assign address = signal_select_306[7:0];
    assign signal_select_307 = address[7:4];
    assign in_flops = signal_select_307 == signal_const_18;
    assign signal_mux = in_flops ? signal_mem_read_port : block_word;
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
          .program$write(signal_inst_2[66:66]),
          .program$wdata(signal_inst_2[98:67]),
          .state$sync0(signal_inst_2[114:99]),
          .state$pin_in(signal_inst_2[130:115]),
          .state$prev_in(signal_inst_2[146:131]),
          .state$pin_out(signal_inst_2[162:147]),
          .state$pin_oe(signal_inst_2[170:163]),
          .state$open_drain(signal_inst_2[178:171]),
          .state$slot(signal_inst_2[182:179]),
          .state$slot_table_0(signal_inst_2[185:183]),
          .state$slot_table_1(signal_inst_2[188:186]),
          .state$slot_table_2(signal_inst_2[191:189]),
          .state$slot_table_3(signal_inst_2[194:192]),
          .state$slot_table_4(signal_inst_2[197:195]),
          .state$slot_table_5(signal_inst_2[200:198]),
          .state$slot_table_6(signal_inst_2[203:201]),
          .state$slot_table_7(signal_inst_2[206:204]),
          .state$slot_table_8(signal_inst_2[209:207]),
          .state$slot_table_9(signal_inst_2[212:210]),
          .state$slot_table_10(signal_inst_2[215:213]),
          .state$slot_table_11(signal_inst_2[218:216]),
          .state$slot_table_12(signal_inst_2[221:219]),
          .state$slot_table_13(signal_inst_2[224:222]),
          .state$slot_table_14(signal_inst_2[227:225]),
          .state$slot_table_15(signal_inst_2[230:228]),
          .state$ex_valid(signal_inst_2[231:231]),
          .state$ex_thread(signal_inst_2[234:232]),
          .state$ex_instr(signal_inst_2[266:235]),
          .state$clocks$limit_0(signal_inst_2[282:267]),
          .state$clocks$ctrl_0(signal_inst_2[298:283]),
          .state$clocks$phase_0(signal_inst_2[314:299]),
          .state$clocks$count_0(signal_inst_2[330:315]),
          .state$clocks$capture_0(signal_inst_2[346:331]),
          .state$clocks$limit_1(signal_inst_2[362:347]),
          .state$clocks$ctrl_1(signal_inst_2[378:363]),
          .state$clocks$phase_1(signal_inst_2[394:379]),
          .state$clocks$count_1(signal_inst_2[410:395]),
          .state$clocks$capture_1(signal_inst_2[426:411]),
          .state$clocks$limit_2(signal_inst_2[442:427]),
          .state$clocks$ctrl_2(signal_inst_2[458:443]),
          .state$clocks$phase_2(signal_inst_2[474:459]),
          .state$clocks$count_2(signal_inst_2[490:475]),
          .state$clocks$capture_2(signal_inst_2[506:491]),
          .state$clocks$limit_3(signal_inst_2[522:507]),
          .state$clocks$ctrl_3(signal_inst_2[538:523]),
          .state$clocks$phase_3(signal_inst_2[554:539]),
          .state$clocks$count_3(signal_inst_2[570:555]),
          .state$clocks$capture_3(signal_inst_2[586:571]),
          .state$clocks$limit_4(signal_inst_2[602:587]),
          .state$clocks$ctrl_4(signal_inst_2[618:603]),
          .state$clocks$phase_4(signal_inst_2[634:619]),
          .state$clocks$count_4(signal_inst_2[650:635]),
          .state$clocks$capture_4(signal_inst_2[666:651]),
          .state$clocks$limit_5(signal_inst_2[682:667]),
          .state$clocks$ctrl_5(signal_inst_2[698:683]),
          .state$clocks$phase_5(signal_inst_2[714:699]),
          .state$clocks$count_5(signal_inst_2[730:715]),
          .state$clocks$capture_5(signal_inst_2[746:731]),
          .state$clocks$limit_6(signal_inst_2[762:747]),
          .state$clocks$ctrl_6(signal_inst_2[778:763]),
          .state$clocks$phase_6(signal_inst_2[794:779]),
          .state$clocks$count_6(signal_inst_2[810:795]),
          .state$clocks$capture_6(signal_inst_2[826:811]),
          .state$clocks$limit_7(signal_inst_2[842:827]),
          .state$clocks$ctrl_7(signal_inst_2[858:843]),
          .state$clocks$phase_7(signal_inst_2[874:859]),
          .state$clocks$count_7(signal_inst_2[890:875]),
          .state$clocks$capture_7(signal_inst_2[906:891]),
          .state$threads$enabled_0(signal_inst_2[907:907]),
          .state$threads$halted_0(signal_inst_2[908:908]),
          .state$threads$fault_0(signal_inst_2[909:909]),
          .state$threads$pc_0(signal_inst_2[919:910]),
          .state$threads$regs_0_0(signal_inst_2[935:920]),
          .state$threads$regs_1_0(signal_inst_2[951:936]),
          .state$threads$regs_2_0(signal_inst_2[967:952]),
          .state$threads$regs_3_0(signal_inst_2[983:968]),
          .state$threads$clock_0(signal_inst_2[986:984]),
          .state$threads$elapsed_0(signal_inst_2[1002:987]),
          .state$threads$target_0(signal_inst_2[1018:1003]),
          .state$threads$armed_0(signal_inst_2[1019:1019]),
          .state$threads$sealed_0(signal_inst_2[1020:1020]),
          .state$threads$next_valid_0(signal_inst_2[1021:1021]),
          .state$threads$next_dur_0(signal_inst_2[1037:1022]),
          .state$threads$fresh_0(signal_inst_2[1038:1038]),
          .state$threads$relaxed_0(signal_inst_2[1039:1039]),
          .state$threads$overrun_0(signal_inst_2[1040:1040]),
          .state$threads$ev_0(signal_inst_2[1041:1041]),
          .state$threads$snapshot_0(signal_inst_2[1057:1042]),
          .state$threads$staged$value_0(signal_inst_2[1073:1058]),
          .state$threads$staged$mask_0(signal_inst_2[1089:1074]),
          .state$threads$staged$oe_0(signal_inst_2[1097:1090]),
          .state$threads$staged$oe_mask_0(signal_inst_2[1105:1098]),
          .state$threads$staged$clock_valid_0(signal_inst_2[1106:1106]),
          .state$threads$staged$clock_0(signal_inst_2[1109:1107]),
          .state$threads$staged$restart_0(signal_inst_2[1110:1110]),
          .state$threads$enabled_1(signal_inst_2[1111:1111]),
          .state$threads$halted_1(signal_inst_2[1112:1112]),
          .state$threads$fault_1(signal_inst_2[1113:1113]),
          .state$threads$pc_1(signal_inst_2[1123:1114]),
          .state$threads$regs_0_1(signal_inst_2[1139:1124]),
          .state$threads$regs_1_1(signal_inst_2[1155:1140]),
          .state$threads$regs_2_1(signal_inst_2[1171:1156]),
          .state$threads$regs_3_1(signal_inst_2[1187:1172]),
          .state$threads$clock_1(signal_inst_2[1190:1188]),
          .state$threads$elapsed_1(signal_inst_2[1206:1191]),
          .state$threads$target_1(signal_inst_2[1222:1207]),
          .state$threads$armed_1(signal_inst_2[1223:1223]),
          .state$threads$sealed_1(signal_inst_2[1224:1224]),
          .state$threads$next_valid_1(signal_inst_2[1225:1225]),
          .state$threads$next_dur_1(signal_inst_2[1241:1226]),
          .state$threads$fresh_1(signal_inst_2[1242:1242]),
          .state$threads$relaxed_1(signal_inst_2[1243:1243]),
          .state$threads$overrun_1(signal_inst_2[1244:1244]),
          .state$threads$ev_1(signal_inst_2[1245:1245]),
          .state$threads$snapshot_1(signal_inst_2[1261:1246]),
          .state$threads$staged$value_1(signal_inst_2[1277:1262]),
          .state$threads$staged$mask_1(signal_inst_2[1293:1278]),
          .state$threads$staged$oe_1(signal_inst_2[1301:1294]),
          .state$threads$staged$oe_mask_1(signal_inst_2[1309:1302]),
          .state$threads$staged$clock_valid_1(signal_inst_2[1310:1310]),
          .state$threads$staged$clock_1(signal_inst_2[1313:1311]),
          .state$threads$staged$restart_1(signal_inst_2[1314:1314]),
          .state$threads$enabled_2(signal_inst_2[1315:1315]),
          .state$threads$halted_2(signal_inst_2[1316:1316]),
          .state$threads$fault_2(signal_inst_2[1317:1317]),
          .state$threads$pc_2(signal_inst_2[1327:1318]),
          .state$threads$regs_0_2(signal_inst_2[1343:1328]),
          .state$threads$regs_1_2(signal_inst_2[1359:1344]),
          .state$threads$regs_2_2(signal_inst_2[1375:1360]),
          .state$threads$regs_3_2(signal_inst_2[1391:1376]),
          .state$threads$clock_2(signal_inst_2[1394:1392]),
          .state$threads$elapsed_2(signal_inst_2[1410:1395]),
          .state$threads$target_2(signal_inst_2[1426:1411]),
          .state$threads$armed_2(signal_inst_2[1427:1427]),
          .state$threads$sealed_2(signal_inst_2[1428:1428]),
          .state$threads$next_valid_2(signal_inst_2[1429:1429]),
          .state$threads$next_dur_2(signal_inst_2[1445:1430]),
          .state$threads$fresh_2(signal_inst_2[1446:1446]),
          .state$threads$relaxed_2(signal_inst_2[1447:1447]),
          .state$threads$overrun_2(signal_inst_2[1448:1448]),
          .state$threads$ev_2(signal_inst_2[1449:1449]),
          .state$threads$snapshot_2(signal_inst_2[1465:1450]),
          .state$threads$staged$value_2(signal_inst_2[1481:1466]),
          .state$threads$staged$mask_2(signal_inst_2[1497:1482]),
          .state$threads$staged$oe_2(signal_inst_2[1505:1498]),
          .state$threads$staged$oe_mask_2(signal_inst_2[1513:1506]),
          .state$threads$staged$clock_valid_2(signal_inst_2[1514:1514]),
          .state$threads$staged$clock_2(signal_inst_2[1517:1515]),
          .state$threads$staged$restart_2(signal_inst_2[1518:1518]),
          .state$threads$enabled_3(signal_inst_2[1519:1519]),
          .state$threads$halted_3(signal_inst_2[1520:1520]),
          .state$threads$fault_3(signal_inst_2[1521:1521]),
          .state$threads$pc_3(signal_inst_2[1531:1522]),
          .state$threads$regs_0_3(signal_inst_2[1547:1532]),
          .state$threads$regs_1_3(signal_inst_2[1563:1548]),
          .state$threads$regs_2_3(signal_inst_2[1579:1564]),
          .state$threads$regs_3_3(signal_inst_2[1595:1580]),
          .state$threads$clock_3(signal_inst_2[1598:1596]),
          .state$threads$elapsed_3(signal_inst_2[1614:1599]),
          .state$threads$target_3(signal_inst_2[1630:1615]),
          .state$threads$armed_3(signal_inst_2[1631:1631]),
          .state$threads$sealed_3(signal_inst_2[1632:1632]),
          .state$threads$next_valid_3(signal_inst_2[1633:1633]),
          .state$threads$next_dur_3(signal_inst_2[1649:1634]),
          .state$threads$fresh_3(signal_inst_2[1650:1650]),
          .state$threads$relaxed_3(signal_inst_2[1651:1651]),
          .state$threads$overrun_3(signal_inst_2[1652:1652]),
          .state$threads$ev_3(signal_inst_2[1653:1653]),
          .state$threads$snapshot_3(signal_inst_2[1669:1654]),
          .state$threads$staged$value_3(signal_inst_2[1685:1670]),
          .state$threads$staged$mask_3(signal_inst_2[1701:1686]),
          .state$threads$staged$oe_3(signal_inst_2[1709:1702]),
          .state$threads$staged$oe_mask_3(signal_inst_2[1717:1710]),
          .state$threads$staged$clock_valid_3(signal_inst_2[1718:1718]),
          .state$threads$staged$clock_3(signal_inst_2[1721:1719]),
          .state$threads$staged$restart_3(signal_inst_2[1722:1722]),
          .state$threads$enabled_4(signal_inst_2[1723:1723]),
          .state$threads$halted_4(signal_inst_2[1724:1724]),
          .state$threads$fault_4(signal_inst_2[1725:1725]),
          .state$threads$pc_4(signal_inst_2[1735:1726]),
          .state$threads$regs_0_4(signal_inst_2[1751:1736]),
          .state$threads$regs_1_4(signal_inst_2[1767:1752]),
          .state$threads$regs_2_4(signal_inst_2[1783:1768]),
          .state$threads$regs_3_4(signal_inst_2[1799:1784]),
          .state$threads$clock_4(signal_inst_2[1802:1800]),
          .state$threads$elapsed_4(signal_inst_2[1818:1803]),
          .state$threads$target_4(signal_inst_2[1834:1819]),
          .state$threads$armed_4(signal_inst_2[1835:1835]),
          .state$threads$sealed_4(signal_inst_2[1836:1836]),
          .state$threads$next_valid_4(signal_inst_2[1837:1837]),
          .state$threads$next_dur_4(signal_inst_2[1853:1838]),
          .state$threads$fresh_4(signal_inst_2[1854:1854]),
          .state$threads$relaxed_4(signal_inst_2[1855:1855]),
          .state$threads$overrun_4(signal_inst_2[1856:1856]),
          .state$threads$ev_4(signal_inst_2[1857:1857]),
          .state$threads$snapshot_4(signal_inst_2[1873:1858]),
          .state$threads$staged$value_4(signal_inst_2[1889:1874]),
          .state$threads$staged$mask_4(signal_inst_2[1905:1890]),
          .state$threads$staged$oe_4(signal_inst_2[1913:1906]),
          .state$threads$staged$oe_mask_4(signal_inst_2[1921:1914]),
          .state$threads$staged$clock_valid_4(signal_inst_2[1922:1922]),
          .state$threads$staged$clock_4(signal_inst_2[1925:1923]),
          .state$threads$staged$restart_4(signal_inst_2[1926:1926]),
          .state$threads$enabled_5(signal_inst_2[1927:1927]),
          .state$threads$halted_5(signal_inst_2[1928:1928]),
          .state$threads$fault_5(signal_inst_2[1929:1929]),
          .state$threads$pc_5(signal_inst_2[1939:1930]),
          .state$threads$regs_0_5(signal_inst_2[1955:1940]),
          .state$threads$regs_1_5(signal_inst_2[1971:1956]),
          .state$threads$regs_2_5(signal_inst_2[1987:1972]),
          .state$threads$regs_3_5(signal_inst_2[2003:1988]),
          .state$threads$clock_5(signal_inst_2[2006:2004]),
          .state$threads$elapsed_5(signal_inst_2[2022:2007]),
          .state$threads$target_5(signal_inst_2[2038:2023]),
          .state$threads$armed_5(signal_inst_2[2039:2039]),
          .state$threads$sealed_5(signal_inst_2[2040:2040]),
          .state$threads$next_valid_5(signal_inst_2[2041:2041]),
          .state$threads$next_dur_5(signal_inst_2[2057:2042]),
          .state$threads$fresh_5(signal_inst_2[2058:2058]),
          .state$threads$relaxed_5(signal_inst_2[2059:2059]),
          .state$threads$overrun_5(signal_inst_2[2060:2060]),
          .state$threads$ev_5(signal_inst_2[2061:2061]),
          .state$threads$snapshot_5(signal_inst_2[2077:2062]),
          .state$threads$staged$value_5(signal_inst_2[2093:2078]),
          .state$threads$staged$mask_5(signal_inst_2[2109:2094]),
          .state$threads$staged$oe_5(signal_inst_2[2117:2110]),
          .state$threads$staged$oe_mask_5(signal_inst_2[2125:2118]),
          .state$threads$staged$clock_valid_5(signal_inst_2[2126:2126]),
          .state$threads$staged$clock_5(signal_inst_2[2129:2127]),
          .state$threads$staged$restart_5(signal_inst_2[2130:2130]),
          .state$threads$enabled_6(signal_inst_2[2131:2131]),
          .state$threads$halted_6(signal_inst_2[2132:2132]),
          .state$threads$fault_6(signal_inst_2[2133:2133]),
          .state$threads$pc_6(signal_inst_2[2143:2134]),
          .state$threads$regs_0_6(signal_inst_2[2159:2144]),
          .state$threads$regs_1_6(signal_inst_2[2175:2160]),
          .state$threads$regs_2_6(signal_inst_2[2191:2176]),
          .state$threads$regs_3_6(signal_inst_2[2207:2192]),
          .state$threads$clock_6(signal_inst_2[2210:2208]),
          .state$threads$elapsed_6(signal_inst_2[2226:2211]),
          .state$threads$target_6(signal_inst_2[2242:2227]),
          .state$threads$armed_6(signal_inst_2[2243:2243]),
          .state$threads$sealed_6(signal_inst_2[2244:2244]),
          .state$threads$next_valid_6(signal_inst_2[2245:2245]),
          .state$threads$next_dur_6(signal_inst_2[2261:2246]),
          .state$threads$fresh_6(signal_inst_2[2262:2262]),
          .state$threads$relaxed_6(signal_inst_2[2263:2263]),
          .state$threads$overrun_6(signal_inst_2[2264:2264]),
          .state$threads$ev_6(signal_inst_2[2265:2265]),
          .state$threads$snapshot_6(signal_inst_2[2281:2266]),
          .state$threads$staged$value_6(signal_inst_2[2297:2282]),
          .state$threads$staged$mask_6(signal_inst_2[2313:2298]),
          .state$threads$staged$oe_6(signal_inst_2[2321:2314]),
          .state$threads$staged$oe_mask_6(signal_inst_2[2329:2322]),
          .state$threads$staged$clock_valid_6(signal_inst_2[2330:2330]),
          .state$threads$staged$clock_6(signal_inst_2[2333:2331]),
          .state$threads$staged$restart_6(signal_inst_2[2334:2334]),
          .state$threads$enabled_7(signal_inst_2[2335:2335]),
          .state$threads$halted_7(signal_inst_2[2336:2336]),
          .state$threads$fault_7(signal_inst_2[2337:2337]),
          .state$threads$pc_7(signal_inst_2[2347:2338]),
          .state$threads$regs_0_7(signal_inst_2[2363:2348]),
          .state$threads$regs_1_7(signal_inst_2[2379:2364]),
          .state$threads$regs_2_7(signal_inst_2[2395:2380]),
          .state$threads$regs_3_7(signal_inst_2[2411:2396]),
          .state$threads$clock_7(signal_inst_2[2414:2412]),
          .state$threads$elapsed_7(signal_inst_2[2430:2415]),
          .state$threads$target_7(signal_inst_2[2446:2431]),
          .state$threads$armed_7(signal_inst_2[2447:2447]),
          .state$threads$sealed_7(signal_inst_2[2448:2448]),
          .state$threads$next_valid_7(signal_inst_2[2449:2449]),
          .state$threads$next_dur_7(signal_inst_2[2465:2450]),
          .state$threads$fresh_7(signal_inst_2[2466:2466]),
          .state$threads$relaxed_7(signal_inst_2[2467:2467]),
          .state$threads$overrun_7(signal_inst_2[2468:2468]),
          .state$threads$ev_7(signal_inst_2[2469:2469]),
          .state$threads$snapshot_7(signal_inst_2[2485:2470]),
          .state$threads$staged$value_7(signal_inst_2[2501:2486]),
          .state$threads$staged$mask_7(signal_inst_2[2517:2502]),
          .state$threads$staged$oe_7(signal_inst_2[2525:2518]),
          .state$threads$staged$oe_mask_7(signal_inst_2[2533:2526]),
          .state$threads$staged$clock_valid_7(signal_inst_2[2534:2534]),
          .state$threads$staged$clock_7(signal_inst_2[2537:2535]),
          .state$threads$staged$restart_7(signal_inst_2[2538:2538]),
          .state$to_thread_count_0(signal_inst_2[2541:2539]),
          .state$to_thread_count_1(signal_inst_2[2544:2542]),
          .state$to_thread_count_2(signal_inst_2[2547:2545]),
          .state$to_thread_count_3(signal_inst_2[2550:2548]),
          .state$to_thread_count_4(signal_inst_2[2553:2551]),
          .state$to_thread_count_5(signal_inst_2[2556:2554]),
          .state$to_thread_count_6(signal_inst_2[2559:2557]),
          .state$to_thread_count_7(signal_inst_2[2562:2560]),
          .state$to_host_count_0(signal_inst_2[2565:2563]),
          .state$to_host_count_1(signal_inst_2[2568:2566]),
          .state$to_host_count_2(signal_inst_2[2571:2569]),
          .state$to_host_count_3(signal_inst_2[2574:2572]),
          .state$to_host_count_4(signal_inst_2[2577:2575]),
          .state$to_host_count_5(signal_inst_2[2580:2578]),
          .state$to_host_count_6(signal_inst_2[2583:2581]),
          .state$to_host_count_7(signal_inst_2[2586:2584]),
          .state$lost(signal_inst_2[2594:2587]) );
    assign signal_select_308 = signal_inst_2[15:0];
    assign pin_out = signal_select_308;
    assign pin_oe = signal_select_300;
    assign host_rdata = signal_select_299;
    assign state$sync0 = signal_select_298;
    assign state$pin_in = signal_select_297;
    assign state$prev_in = signal_select_296;
    assign state$pin_out = signal_select_295;
    assign state$pin_oe = signal_select_294;
    assign state$open_drain = signal_select_293;
    assign state$slot = signal_select_292;
    assign state$slot_table_0 = signal_select_291;
    assign state$slot_table_1 = signal_select_290;
    assign state$slot_table_2 = signal_select_289;
    assign state$slot_table_3 = signal_select_288;
    assign state$slot_table_4 = signal_select_287;
    assign state$slot_table_5 = signal_select_286;
    assign state$slot_table_6 = signal_select_285;
    assign state$slot_table_7 = signal_select_284;
    assign state$slot_table_8 = signal_select_283;
    assign state$slot_table_9 = signal_select_282;
    assign state$slot_table_10 = signal_select_281;
    assign state$slot_table_11 = signal_select_280;
    assign state$slot_table_12 = signal_select_279;
    assign state$slot_table_13 = signal_select_278;
    assign state$slot_table_14 = signal_select_277;
    assign state$slot_table_15 = signal_select_276;
    assign state$ex_valid = signal_select_275;
    assign state$ex_thread = signal_select_274;
    assign state$ex_instr = signal_select_273;
    assign state$clocks$limit_0 = signal_select_272;
    assign state$clocks$ctrl_0 = signal_select_271;
    assign state$clocks$phase_0 = signal_select_270;
    assign state$clocks$count_0 = signal_select_269;
    assign state$clocks$capture_0 = signal_select_268;
    assign state$clocks$limit_1 = signal_select_267;
    assign state$clocks$ctrl_1 = signal_select_266;
    assign state$clocks$phase_1 = signal_select_265;
    assign state$clocks$count_1 = signal_select_264;
    assign state$clocks$capture_1 = signal_select_263;
    assign state$clocks$limit_2 = signal_select_262;
    assign state$clocks$ctrl_2 = signal_select_261;
    assign state$clocks$phase_2 = signal_select_260;
    assign state$clocks$count_2 = signal_select_259;
    assign state$clocks$capture_2 = signal_select_258;
    assign state$clocks$limit_3 = signal_select_257;
    assign state$clocks$ctrl_3 = signal_select_256;
    assign state$clocks$phase_3 = signal_select_255;
    assign state$clocks$count_3 = signal_select_254;
    assign state$clocks$capture_3 = signal_select_253;
    assign state$clocks$limit_4 = signal_select_252;
    assign state$clocks$ctrl_4 = signal_select_251;
    assign state$clocks$phase_4 = signal_select_250;
    assign state$clocks$count_4 = signal_select_249;
    assign state$clocks$capture_4 = signal_select_248;
    assign state$clocks$limit_5 = signal_select_247;
    assign state$clocks$ctrl_5 = signal_select_246;
    assign state$clocks$phase_5 = signal_select_245;
    assign state$clocks$count_5 = signal_select_244;
    assign state$clocks$capture_5 = signal_select_243;
    assign state$clocks$limit_6 = signal_select_242;
    assign state$clocks$ctrl_6 = signal_select_241;
    assign state$clocks$phase_6 = signal_select_240;
    assign state$clocks$count_6 = signal_select_239;
    assign state$clocks$capture_6 = signal_select_238;
    assign state$clocks$limit_7 = signal_select_237;
    assign state$clocks$ctrl_7 = signal_select_236;
    assign state$clocks$phase_7 = signal_select_235;
    assign state$clocks$count_7 = signal_select_234;
    assign state$clocks$capture_7 = signal_select_233;
    assign state$threads$enabled_0 = signal_select_232;
    assign state$threads$halted_0 = signal_select_231;
    assign state$threads$fault_0 = signal_select_230;
    assign state$threads$pc_0 = signal_select_229;
    assign state$threads$regs_0_0 = signal_select_228;
    assign state$threads$regs_1_0 = signal_select_227;
    assign state$threads$regs_2_0 = signal_select_226;
    assign state$threads$regs_3_0 = signal_select_225;
    assign state$threads$clock_0 = signal_select_224;
    assign state$threads$elapsed_0 = signal_select_223;
    assign state$threads$target_0 = signal_select_222;
    assign state$threads$armed_0 = signal_select_221;
    assign state$threads$sealed_0 = signal_select_220;
    assign state$threads$next_valid_0 = signal_select_219;
    assign state$threads$next_dur_0 = signal_select_218;
    assign state$threads$fresh_0 = signal_select_217;
    assign state$threads$relaxed_0 = signal_select_216;
    assign state$threads$overrun_0 = signal_select_215;
    assign state$threads$ev_0 = signal_select_214;
    assign state$threads$snapshot_0 = signal_select_213;
    assign state$threads$staged$value_0 = signal_select_212;
    assign state$threads$staged$mask_0 = signal_select_211;
    assign state$threads$staged$oe_0 = signal_select_210;
    assign state$threads$staged$oe_mask_0 = signal_select_209;
    assign state$threads$staged$clock_valid_0 = signal_select_208;
    assign state$threads$staged$clock_0 = signal_select_207;
    assign state$threads$staged$restart_0 = signal_select_206;
    assign state$threads$enabled_1 = signal_select_205;
    assign state$threads$halted_1 = signal_select_204;
    assign state$threads$fault_1 = signal_select_203;
    assign state$threads$pc_1 = signal_select_202;
    assign state$threads$regs_0_1 = signal_select_201;
    assign state$threads$regs_1_1 = signal_select_200;
    assign state$threads$regs_2_1 = signal_select_199;
    assign state$threads$regs_3_1 = signal_select_198;
    assign state$threads$clock_1 = signal_select_197;
    assign state$threads$elapsed_1 = signal_select_196;
    assign state$threads$target_1 = signal_select_195;
    assign state$threads$armed_1 = signal_select_194;
    assign state$threads$sealed_1 = signal_select_193;
    assign state$threads$next_valid_1 = signal_select_192;
    assign state$threads$next_dur_1 = signal_select_191;
    assign state$threads$fresh_1 = signal_select_190;
    assign state$threads$relaxed_1 = signal_select_189;
    assign state$threads$overrun_1 = signal_select_188;
    assign state$threads$ev_1 = signal_select_187;
    assign state$threads$snapshot_1 = signal_select_186;
    assign state$threads$staged$value_1 = signal_select_185;
    assign state$threads$staged$mask_1 = signal_select_184;
    assign state$threads$staged$oe_1 = signal_select_183;
    assign state$threads$staged$oe_mask_1 = signal_select_182;
    assign state$threads$staged$clock_valid_1 = signal_select_181;
    assign state$threads$staged$clock_1 = signal_select_180;
    assign state$threads$staged$restart_1 = signal_select_179;
    assign state$threads$enabled_2 = signal_select_178;
    assign state$threads$halted_2 = signal_select_177;
    assign state$threads$fault_2 = signal_select_176;
    assign state$threads$pc_2 = signal_select_175;
    assign state$threads$regs_0_2 = signal_select_174;
    assign state$threads$regs_1_2 = signal_select_173;
    assign state$threads$regs_2_2 = signal_select_172;
    assign state$threads$regs_3_2 = signal_select_171;
    assign state$threads$clock_2 = signal_select_170;
    assign state$threads$elapsed_2 = signal_select_169;
    assign state$threads$target_2 = signal_select_168;
    assign state$threads$armed_2 = signal_select_167;
    assign state$threads$sealed_2 = signal_select_166;
    assign state$threads$next_valid_2 = signal_select_165;
    assign state$threads$next_dur_2 = signal_select_164;
    assign state$threads$fresh_2 = signal_select_163;
    assign state$threads$relaxed_2 = signal_select_162;
    assign state$threads$overrun_2 = signal_select_161;
    assign state$threads$ev_2 = signal_select_160;
    assign state$threads$snapshot_2 = signal_select_159;
    assign state$threads$staged$value_2 = signal_select_158;
    assign state$threads$staged$mask_2 = signal_select_157;
    assign state$threads$staged$oe_2 = signal_select_156;
    assign state$threads$staged$oe_mask_2 = signal_select_155;
    assign state$threads$staged$clock_valid_2 = signal_select_154;
    assign state$threads$staged$clock_2 = signal_select_153;
    assign state$threads$staged$restart_2 = signal_select_152;
    assign state$threads$enabled_3 = signal_select_151;
    assign state$threads$halted_3 = signal_select_150;
    assign state$threads$fault_3 = signal_select_149;
    assign state$threads$pc_3 = signal_select_148;
    assign state$threads$regs_0_3 = signal_select_147;
    assign state$threads$regs_1_3 = signal_select_146;
    assign state$threads$regs_2_3 = signal_select_145;
    assign state$threads$regs_3_3 = signal_select_144;
    assign state$threads$clock_3 = signal_select_143;
    assign state$threads$elapsed_3 = signal_select_142;
    assign state$threads$target_3 = signal_select_141;
    assign state$threads$armed_3 = signal_select_140;
    assign state$threads$sealed_3 = signal_select_139;
    assign state$threads$next_valid_3 = signal_select_138;
    assign state$threads$next_dur_3 = signal_select_137;
    assign state$threads$fresh_3 = signal_select_136;
    assign state$threads$relaxed_3 = signal_select_135;
    assign state$threads$overrun_3 = signal_select_134;
    assign state$threads$ev_3 = signal_select_133;
    assign state$threads$snapshot_3 = signal_select_132;
    assign state$threads$staged$value_3 = signal_select_131;
    assign state$threads$staged$mask_3 = signal_select_130;
    assign state$threads$staged$oe_3 = signal_select_129;
    assign state$threads$staged$oe_mask_3 = signal_select_128;
    assign state$threads$staged$clock_valid_3 = signal_select_127;
    assign state$threads$staged$clock_3 = signal_select_126;
    assign state$threads$staged$restart_3 = signal_select_125;
    assign state$threads$enabled_4 = signal_select_124;
    assign state$threads$halted_4 = signal_select_123;
    assign state$threads$fault_4 = signal_select_122;
    assign state$threads$pc_4 = signal_select_121;
    assign state$threads$regs_0_4 = signal_select_120;
    assign state$threads$regs_1_4 = signal_select_119;
    assign state$threads$regs_2_4 = signal_select_118;
    assign state$threads$regs_3_4 = signal_select_117;
    assign state$threads$clock_4 = signal_select_116;
    assign state$threads$elapsed_4 = signal_select_115;
    assign state$threads$target_4 = signal_select_114;
    assign state$threads$armed_4 = signal_select_113;
    assign state$threads$sealed_4 = signal_select_112;
    assign state$threads$next_valid_4 = signal_select_111;
    assign state$threads$next_dur_4 = signal_select_110;
    assign state$threads$fresh_4 = signal_select_109;
    assign state$threads$relaxed_4 = signal_select_108;
    assign state$threads$overrun_4 = signal_select_107;
    assign state$threads$ev_4 = signal_select_106;
    assign state$threads$snapshot_4 = signal_select_105;
    assign state$threads$staged$value_4 = signal_select_104;
    assign state$threads$staged$mask_4 = signal_select_103;
    assign state$threads$staged$oe_4 = signal_select_102;
    assign state$threads$staged$oe_mask_4 = signal_select_101;
    assign state$threads$staged$clock_valid_4 = signal_select_100;
    assign state$threads$staged$clock_4 = signal_select_99;
    assign state$threads$staged$restart_4 = signal_select_98;
    assign state$threads$enabled_5 = signal_select_97;
    assign state$threads$halted_5 = signal_select_96;
    assign state$threads$fault_5 = signal_select_95;
    assign state$threads$pc_5 = signal_select_94;
    assign state$threads$regs_0_5 = signal_select_93;
    assign state$threads$regs_1_5 = signal_select_92;
    assign state$threads$regs_2_5 = signal_select_91;
    assign state$threads$regs_3_5 = signal_select_90;
    assign state$threads$clock_5 = signal_select_89;
    assign state$threads$elapsed_5 = signal_select_88;
    assign state$threads$target_5 = signal_select_87;
    assign state$threads$armed_5 = signal_select_86;
    assign state$threads$sealed_5 = signal_select_85;
    assign state$threads$next_valid_5 = signal_select_84;
    assign state$threads$next_dur_5 = signal_select_83;
    assign state$threads$fresh_5 = signal_select_82;
    assign state$threads$relaxed_5 = signal_select_81;
    assign state$threads$overrun_5 = signal_select_80;
    assign state$threads$ev_5 = signal_select_79;
    assign state$threads$snapshot_5 = signal_select_78;
    assign state$threads$staged$value_5 = signal_select_77;
    assign state$threads$staged$mask_5 = signal_select_76;
    assign state$threads$staged$oe_5 = signal_select_75;
    assign state$threads$staged$oe_mask_5 = signal_select_74;
    assign state$threads$staged$clock_valid_5 = signal_select_73;
    assign state$threads$staged$clock_5 = signal_select_72;
    assign state$threads$staged$restart_5 = signal_select_71;
    assign state$threads$enabled_6 = signal_select_70;
    assign state$threads$halted_6 = signal_select_69;
    assign state$threads$fault_6 = signal_select_68;
    assign state$threads$pc_6 = signal_select_67;
    assign state$threads$regs_0_6 = signal_select_66;
    assign state$threads$regs_1_6 = signal_select_65;
    assign state$threads$regs_2_6 = signal_select_64;
    assign state$threads$regs_3_6 = signal_select_63;
    assign state$threads$clock_6 = signal_select_62;
    assign state$threads$elapsed_6 = signal_select_61;
    assign state$threads$target_6 = signal_select_60;
    assign state$threads$armed_6 = signal_select_59;
    assign state$threads$sealed_6 = signal_select_58;
    assign state$threads$next_valid_6 = signal_select_57;
    assign state$threads$next_dur_6 = signal_select_56;
    assign state$threads$fresh_6 = signal_select_55;
    assign state$threads$relaxed_6 = signal_select_54;
    assign state$threads$overrun_6 = signal_select_53;
    assign state$threads$ev_6 = signal_select_52;
    assign state$threads$snapshot_6 = signal_select_51;
    assign state$threads$staged$value_6 = signal_select_50;
    assign state$threads$staged$mask_6 = signal_select_49;
    assign state$threads$staged$oe_6 = signal_select_48;
    assign state$threads$staged$oe_mask_6 = signal_select_47;
    assign state$threads$staged$clock_valid_6 = signal_select_46;
    assign state$threads$staged$clock_6 = signal_select_45;
    assign state$threads$staged$restart_6 = signal_select_44;
    assign state$threads$enabled_7 = signal_select_43;
    assign state$threads$halted_7 = signal_select_42;
    assign state$threads$fault_7 = signal_select_41;
    assign state$threads$pc_7 = signal_select_40;
    assign state$threads$regs_0_7 = signal_select_39;
    assign state$threads$regs_1_7 = signal_select_38;
    assign state$threads$regs_2_7 = signal_select_37;
    assign state$threads$regs_3_7 = signal_select_36;
    assign state$threads$clock_7 = signal_select_35;
    assign state$threads$elapsed_7 = signal_select_34;
    assign state$threads$target_7 = signal_select_33;
    assign state$threads$armed_7 = signal_select_32;
    assign state$threads$sealed_7 = signal_select_31;
    assign state$threads$next_valid_7 = signal_select_30;
    assign state$threads$next_dur_7 = signal_select_29;
    assign state$threads$fresh_7 = signal_select_28;
    assign state$threads$relaxed_7 = signal_select_27;
    assign state$threads$overrun_7 = signal_select_26;
    assign state$threads$ev_7 = signal_select_25;
    assign state$threads$snapshot_7 = signal_select_24;
    assign state$threads$staged$value_7 = signal_select_23;
    assign state$threads$staged$mask_7 = signal_select_22;
    assign state$threads$staged$oe_7 = signal_select_21;
    assign state$threads$staged$oe_mask_7 = signal_select_20;
    assign state$threads$staged$clock_valid_7 = signal_select_19;
    assign state$threads$staged$clock_7 = signal_select_18;
    assign state$threads$staged$restart_7 = signal_select_17;
    assign state$to_thread_count_0 = signal_select_16;
    assign state$to_thread_count_1 = signal_select_15;
    assign state$to_thread_count_2 = signal_select_14;
    assign state$to_thread_count_3 = signal_select_13;
    assign state$to_thread_count_4 = signal_select_12;
    assign state$to_thread_count_5 = signal_select_11;
    assign state$to_thread_count_6 = signal_select_10;
    assign state$to_thread_count_7 = signal_select_9;
    assign state$to_host_count_0 = signal_select_8;
    assign state$to_host_count_1 = signal_select_7;
    assign state$to_host_count_2 = signal_select_6;
    assign state$to_host_count_3 = signal_select_5;
    assign state$to_host_count_4 = signal_select_4;
    assign state$to_host_count_5 = signal_select_3;
    assign state$to_host_count_6 = signal_select_2;
    assign state$to_host_count_7 = signal_select_1;
    assign state$lost = signal_select;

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
    wire [2551:0] signal_inst_1;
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
          .state$clocks$limit_1(signal_inst_1[319:304]),
          .state$clocks$ctrl_1(signal_inst_1[335:320]),
          .state$clocks$phase_1(signal_inst_1[351:336]),
          .state$clocks$count_1(signal_inst_1[367:352]),
          .state$clocks$capture_1(signal_inst_1[383:368]),
          .state$clocks$limit_2(signal_inst_1[399:384]),
          .state$clocks$ctrl_2(signal_inst_1[415:400]),
          .state$clocks$phase_2(signal_inst_1[431:416]),
          .state$clocks$count_2(signal_inst_1[447:432]),
          .state$clocks$capture_2(signal_inst_1[463:448]),
          .state$clocks$limit_3(signal_inst_1[479:464]),
          .state$clocks$ctrl_3(signal_inst_1[495:480]),
          .state$clocks$phase_3(signal_inst_1[511:496]),
          .state$clocks$count_3(signal_inst_1[527:512]),
          .state$clocks$capture_3(signal_inst_1[543:528]),
          .state$clocks$limit_4(signal_inst_1[559:544]),
          .state$clocks$ctrl_4(signal_inst_1[575:560]),
          .state$clocks$phase_4(signal_inst_1[591:576]),
          .state$clocks$count_4(signal_inst_1[607:592]),
          .state$clocks$capture_4(signal_inst_1[623:608]),
          .state$clocks$limit_5(signal_inst_1[639:624]),
          .state$clocks$ctrl_5(signal_inst_1[655:640]),
          .state$clocks$phase_5(signal_inst_1[671:656]),
          .state$clocks$count_5(signal_inst_1[687:672]),
          .state$clocks$capture_5(signal_inst_1[703:688]),
          .state$clocks$limit_6(signal_inst_1[719:704]),
          .state$clocks$ctrl_6(signal_inst_1[735:720]),
          .state$clocks$phase_6(signal_inst_1[751:736]),
          .state$clocks$count_6(signal_inst_1[767:752]),
          .state$clocks$capture_6(signal_inst_1[783:768]),
          .state$clocks$limit_7(signal_inst_1[799:784]),
          .state$clocks$ctrl_7(signal_inst_1[815:800]),
          .state$clocks$phase_7(signal_inst_1[831:816]),
          .state$clocks$count_7(signal_inst_1[847:832]),
          .state$clocks$capture_7(signal_inst_1[863:848]),
          .state$threads$enabled_0(signal_inst_1[864:864]),
          .state$threads$halted_0(signal_inst_1[865:865]),
          .state$threads$fault_0(signal_inst_1[866:866]),
          .state$threads$pc_0(signal_inst_1[876:867]),
          .state$threads$regs_0_0(signal_inst_1[892:877]),
          .state$threads$regs_1_0(signal_inst_1[908:893]),
          .state$threads$regs_2_0(signal_inst_1[924:909]),
          .state$threads$regs_3_0(signal_inst_1[940:925]),
          .state$threads$clock_0(signal_inst_1[943:941]),
          .state$threads$elapsed_0(signal_inst_1[959:944]),
          .state$threads$target_0(signal_inst_1[975:960]),
          .state$threads$armed_0(signal_inst_1[976:976]),
          .state$threads$sealed_0(signal_inst_1[977:977]),
          .state$threads$next_valid_0(signal_inst_1[978:978]),
          .state$threads$next_dur_0(signal_inst_1[994:979]),
          .state$threads$fresh_0(signal_inst_1[995:995]),
          .state$threads$relaxed_0(signal_inst_1[996:996]),
          .state$threads$overrun_0(signal_inst_1[997:997]),
          .state$threads$ev_0(signal_inst_1[998:998]),
          .state$threads$snapshot_0(signal_inst_1[1014:999]),
          .state$threads$staged$value_0(signal_inst_1[1030:1015]),
          .state$threads$staged$mask_0(signal_inst_1[1046:1031]),
          .state$threads$staged$oe_0(signal_inst_1[1054:1047]),
          .state$threads$staged$oe_mask_0(signal_inst_1[1062:1055]),
          .state$threads$staged$clock_valid_0(signal_inst_1[1063:1063]),
          .state$threads$staged$clock_0(signal_inst_1[1066:1064]),
          .state$threads$staged$restart_0(signal_inst_1[1067:1067]),
          .state$threads$enabled_1(signal_inst_1[1068:1068]),
          .state$threads$halted_1(signal_inst_1[1069:1069]),
          .state$threads$fault_1(signal_inst_1[1070:1070]),
          .state$threads$pc_1(signal_inst_1[1080:1071]),
          .state$threads$regs_0_1(signal_inst_1[1096:1081]),
          .state$threads$regs_1_1(signal_inst_1[1112:1097]),
          .state$threads$regs_2_1(signal_inst_1[1128:1113]),
          .state$threads$regs_3_1(signal_inst_1[1144:1129]),
          .state$threads$clock_1(signal_inst_1[1147:1145]),
          .state$threads$elapsed_1(signal_inst_1[1163:1148]),
          .state$threads$target_1(signal_inst_1[1179:1164]),
          .state$threads$armed_1(signal_inst_1[1180:1180]),
          .state$threads$sealed_1(signal_inst_1[1181:1181]),
          .state$threads$next_valid_1(signal_inst_1[1182:1182]),
          .state$threads$next_dur_1(signal_inst_1[1198:1183]),
          .state$threads$fresh_1(signal_inst_1[1199:1199]),
          .state$threads$relaxed_1(signal_inst_1[1200:1200]),
          .state$threads$overrun_1(signal_inst_1[1201:1201]),
          .state$threads$ev_1(signal_inst_1[1202:1202]),
          .state$threads$snapshot_1(signal_inst_1[1218:1203]),
          .state$threads$staged$value_1(signal_inst_1[1234:1219]),
          .state$threads$staged$mask_1(signal_inst_1[1250:1235]),
          .state$threads$staged$oe_1(signal_inst_1[1258:1251]),
          .state$threads$staged$oe_mask_1(signal_inst_1[1266:1259]),
          .state$threads$staged$clock_valid_1(signal_inst_1[1267:1267]),
          .state$threads$staged$clock_1(signal_inst_1[1270:1268]),
          .state$threads$staged$restart_1(signal_inst_1[1271:1271]),
          .state$threads$enabled_2(signal_inst_1[1272:1272]),
          .state$threads$halted_2(signal_inst_1[1273:1273]),
          .state$threads$fault_2(signal_inst_1[1274:1274]),
          .state$threads$pc_2(signal_inst_1[1284:1275]),
          .state$threads$regs_0_2(signal_inst_1[1300:1285]),
          .state$threads$regs_1_2(signal_inst_1[1316:1301]),
          .state$threads$regs_2_2(signal_inst_1[1332:1317]),
          .state$threads$regs_3_2(signal_inst_1[1348:1333]),
          .state$threads$clock_2(signal_inst_1[1351:1349]),
          .state$threads$elapsed_2(signal_inst_1[1367:1352]),
          .state$threads$target_2(signal_inst_1[1383:1368]),
          .state$threads$armed_2(signal_inst_1[1384:1384]),
          .state$threads$sealed_2(signal_inst_1[1385:1385]),
          .state$threads$next_valid_2(signal_inst_1[1386:1386]),
          .state$threads$next_dur_2(signal_inst_1[1402:1387]),
          .state$threads$fresh_2(signal_inst_1[1403:1403]),
          .state$threads$relaxed_2(signal_inst_1[1404:1404]),
          .state$threads$overrun_2(signal_inst_1[1405:1405]),
          .state$threads$ev_2(signal_inst_1[1406:1406]),
          .state$threads$snapshot_2(signal_inst_1[1422:1407]),
          .state$threads$staged$value_2(signal_inst_1[1438:1423]),
          .state$threads$staged$mask_2(signal_inst_1[1454:1439]),
          .state$threads$staged$oe_2(signal_inst_1[1462:1455]),
          .state$threads$staged$oe_mask_2(signal_inst_1[1470:1463]),
          .state$threads$staged$clock_valid_2(signal_inst_1[1471:1471]),
          .state$threads$staged$clock_2(signal_inst_1[1474:1472]),
          .state$threads$staged$restart_2(signal_inst_1[1475:1475]),
          .state$threads$enabled_3(signal_inst_1[1476:1476]),
          .state$threads$halted_3(signal_inst_1[1477:1477]),
          .state$threads$fault_3(signal_inst_1[1478:1478]),
          .state$threads$pc_3(signal_inst_1[1488:1479]),
          .state$threads$regs_0_3(signal_inst_1[1504:1489]),
          .state$threads$regs_1_3(signal_inst_1[1520:1505]),
          .state$threads$regs_2_3(signal_inst_1[1536:1521]),
          .state$threads$regs_3_3(signal_inst_1[1552:1537]),
          .state$threads$clock_3(signal_inst_1[1555:1553]),
          .state$threads$elapsed_3(signal_inst_1[1571:1556]),
          .state$threads$target_3(signal_inst_1[1587:1572]),
          .state$threads$armed_3(signal_inst_1[1588:1588]),
          .state$threads$sealed_3(signal_inst_1[1589:1589]),
          .state$threads$next_valid_3(signal_inst_1[1590:1590]),
          .state$threads$next_dur_3(signal_inst_1[1606:1591]),
          .state$threads$fresh_3(signal_inst_1[1607:1607]),
          .state$threads$relaxed_3(signal_inst_1[1608:1608]),
          .state$threads$overrun_3(signal_inst_1[1609:1609]),
          .state$threads$ev_3(signal_inst_1[1610:1610]),
          .state$threads$snapshot_3(signal_inst_1[1626:1611]),
          .state$threads$staged$value_3(signal_inst_1[1642:1627]),
          .state$threads$staged$mask_3(signal_inst_1[1658:1643]),
          .state$threads$staged$oe_3(signal_inst_1[1666:1659]),
          .state$threads$staged$oe_mask_3(signal_inst_1[1674:1667]),
          .state$threads$staged$clock_valid_3(signal_inst_1[1675:1675]),
          .state$threads$staged$clock_3(signal_inst_1[1678:1676]),
          .state$threads$staged$restart_3(signal_inst_1[1679:1679]),
          .state$threads$enabled_4(signal_inst_1[1680:1680]),
          .state$threads$halted_4(signal_inst_1[1681:1681]),
          .state$threads$fault_4(signal_inst_1[1682:1682]),
          .state$threads$pc_4(signal_inst_1[1692:1683]),
          .state$threads$regs_0_4(signal_inst_1[1708:1693]),
          .state$threads$regs_1_4(signal_inst_1[1724:1709]),
          .state$threads$regs_2_4(signal_inst_1[1740:1725]),
          .state$threads$regs_3_4(signal_inst_1[1756:1741]),
          .state$threads$clock_4(signal_inst_1[1759:1757]),
          .state$threads$elapsed_4(signal_inst_1[1775:1760]),
          .state$threads$target_4(signal_inst_1[1791:1776]),
          .state$threads$armed_4(signal_inst_1[1792:1792]),
          .state$threads$sealed_4(signal_inst_1[1793:1793]),
          .state$threads$next_valid_4(signal_inst_1[1794:1794]),
          .state$threads$next_dur_4(signal_inst_1[1810:1795]),
          .state$threads$fresh_4(signal_inst_1[1811:1811]),
          .state$threads$relaxed_4(signal_inst_1[1812:1812]),
          .state$threads$overrun_4(signal_inst_1[1813:1813]),
          .state$threads$ev_4(signal_inst_1[1814:1814]),
          .state$threads$snapshot_4(signal_inst_1[1830:1815]),
          .state$threads$staged$value_4(signal_inst_1[1846:1831]),
          .state$threads$staged$mask_4(signal_inst_1[1862:1847]),
          .state$threads$staged$oe_4(signal_inst_1[1870:1863]),
          .state$threads$staged$oe_mask_4(signal_inst_1[1878:1871]),
          .state$threads$staged$clock_valid_4(signal_inst_1[1879:1879]),
          .state$threads$staged$clock_4(signal_inst_1[1882:1880]),
          .state$threads$staged$restart_4(signal_inst_1[1883:1883]),
          .state$threads$enabled_5(signal_inst_1[1884:1884]),
          .state$threads$halted_5(signal_inst_1[1885:1885]),
          .state$threads$fault_5(signal_inst_1[1886:1886]),
          .state$threads$pc_5(signal_inst_1[1896:1887]),
          .state$threads$regs_0_5(signal_inst_1[1912:1897]),
          .state$threads$regs_1_5(signal_inst_1[1928:1913]),
          .state$threads$regs_2_5(signal_inst_1[1944:1929]),
          .state$threads$regs_3_5(signal_inst_1[1960:1945]),
          .state$threads$clock_5(signal_inst_1[1963:1961]),
          .state$threads$elapsed_5(signal_inst_1[1979:1964]),
          .state$threads$target_5(signal_inst_1[1995:1980]),
          .state$threads$armed_5(signal_inst_1[1996:1996]),
          .state$threads$sealed_5(signal_inst_1[1997:1997]),
          .state$threads$next_valid_5(signal_inst_1[1998:1998]),
          .state$threads$next_dur_5(signal_inst_1[2014:1999]),
          .state$threads$fresh_5(signal_inst_1[2015:2015]),
          .state$threads$relaxed_5(signal_inst_1[2016:2016]),
          .state$threads$overrun_5(signal_inst_1[2017:2017]),
          .state$threads$ev_5(signal_inst_1[2018:2018]),
          .state$threads$snapshot_5(signal_inst_1[2034:2019]),
          .state$threads$staged$value_5(signal_inst_1[2050:2035]),
          .state$threads$staged$mask_5(signal_inst_1[2066:2051]),
          .state$threads$staged$oe_5(signal_inst_1[2074:2067]),
          .state$threads$staged$oe_mask_5(signal_inst_1[2082:2075]),
          .state$threads$staged$clock_valid_5(signal_inst_1[2083:2083]),
          .state$threads$staged$clock_5(signal_inst_1[2086:2084]),
          .state$threads$staged$restart_5(signal_inst_1[2087:2087]),
          .state$threads$enabled_6(signal_inst_1[2088:2088]),
          .state$threads$halted_6(signal_inst_1[2089:2089]),
          .state$threads$fault_6(signal_inst_1[2090:2090]),
          .state$threads$pc_6(signal_inst_1[2100:2091]),
          .state$threads$regs_0_6(signal_inst_1[2116:2101]),
          .state$threads$regs_1_6(signal_inst_1[2132:2117]),
          .state$threads$regs_2_6(signal_inst_1[2148:2133]),
          .state$threads$regs_3_6(signal_inst_1[2164:2149]),
          .state$threads$clock_6(signal_inst_1[2167:2165]),
          .state$threads$elapsed_6(signal_inst_1[2183:2168]),
          .state$threads$target_6(signal_inst_1[2199:2184]),
          .state$threads$armed_6(signal_inst_1[2200:2200]),
          .state$threads$sealed_6(signal_inst_1[2201:2201]),
          .state$threads$next_valid_6(signal_inst_1[2202:2202]),
          .state$threads$next_dur_6(signal_inst_1[2218:2203]),
          .state$threads$fresh_6(signal_inst_1[2219:2219]),
          .state$threads$relaxed_6(signal_inst_1[2220:2220]),
          .state$threads$overrun_6(signal_inst_1[2221:2221]),
          .state$threads$ev_6(signal_inst_1[2222:2222]),
          .state$threads$snapshot_6(signal_inst_1[2238:2223]),
          .state$threads$staged$value_6(signal_inst_1[2254:2239]),
          .state$threads$staged$mask_6(signal_inst_1[2270:2255]),
          .state$threads$staged$oe_6(signal_inst_1[2278:2271]),
          .state$threads$staged$oe_mask_6(signal_inst_1[2286:2279]),
          .state$threads$staged$clock_valid_6(signal_inst_1[2287:2287]),
          .state$threads$staged$clock_6(signal_inst_1[2290:2288]),
          .state$threads$staged$restart_6(signal_inst_1[2291:2291]),
          .state$threads$enabled_7(signal_inst_1[2292:2292]),
          .state$threads$halted_7(signal_inst_1[2293:2293]),
          .state$threads$fault_7(signal_inst_1[2294:2294]),
          .state$threads$pc_7(signal_inst_1[2304:2295]),
          .state$threads$regs_0_7(signal_inst_1[2320:2305]),
          .state$threads$regs_1_7(signal_inst_1[2336:2321]),
          .state$threads$regs_2_7(signal_inst_1[2352:2337]),
          .state$threads$regs_3_7(signal_inst_1[2368:2353]),
          .state$threads$clock_7(signal_inst_1[2371:2369]),
          .state$threads$elapsed_7(signal_inst_1[2387:2372]),
          .state$threads$target_7(signal_inst_1[2403:2388]),
          .state$threads$armed_7(signal_inst_1[2404:2404]),
          .state$threads$sealed_7(signal_inst_1[2405:2405]),
          .state$threads$next_valid_7(signal_inst_1[2406:2406]),
          .state$threads$next_dur_7(signal_inst_1[2422:2407]),
          .state$threads$fresh_7(signal_inst_1[2423:2423]),
          .state$threads$relaxed_7(signal_inst_1[2424:2424]),
          .state$threads$overrun_7(signal_inst_1[2425:2425]),
          .state$threads$ev_7(signal_inst_1[2426:2426]),
          .state$threads$snapshot_7(signal_inst_1[2442:2427]),
          .state$threads$staged$value_7(signal_inst_1[2458:2443]),
          .state$threads$staged$mask_7(signal_inst_1[2474:2459]),
          .state$threads$staged$oe_7(signal_inst_1[2482:2475]),
          .state$threads$staged$oe_mask_7(signal_inst_1[2490:2483]),
          .state$threads$staged$clock_valid_7(signal_inst_1[2491:2491]),
          .state$threads$staged$clock_7(signal_inst_1[2494:2492]),
          .state$threads$staged$restart_7(signal_inst_1[2495:2495]),
          .state$to_thread_count_0(signal_inst_1[2498:2496]),
          .state$to_thread_count_1(signal_inst_1[2501:2499]),
          .state$to_thread_count_2(signal_inst_1[2504:2502]),
          .state$to_thread_count_3(signal_inst_1[2507:2505]),
          .state$to_thread_count_4(signal_inst_1[2510:2508]),
          .state$to_thread_count_5(signal_inst_1[2513:2511]),
          .state$to_thread_count_6(signal_inst_1[2516:2514]),
          .state$to_thread_count_7(signal_inst_1[2519:2517]),
          .state$to_host_count_0(signal_inst_1[2522:2520]),
          .state$to_host_count_1(signal_inst_1[2525:2523]),
          .state$to_host_count_2(signal_inst_1[2528:2526]),
          .state$to_host_count_3(signal_inst_1[2531:2529]),
          .state$to_host_count_4(signal_inst_1[2534:2532]),
          .state$to_host_count_5(signal_inst_1[2537:2535]),
          .state$to_host_count_6(signal_inst_1[2540:2538]),
          .state$to_host_count_7(signal_inst_1[2543:2541]),
          .state$lost(signal_inst_1[2551:2544]) );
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
