module riscv_top (
    input wire clk,
    input wire rst
);

//PC MUX
wire [15:0] incr_pc_f;
wire [15:0] new_pc;
wire [15:0] result_out;
wire [15:0] alu_out_w;
wire [1:0] pc_src;

//PC
wire [15:0] pc;
wire [15:0] next_pc_f;
wire pc_en;
wire stall;

//Fetch Stage Pipeline
wire [15:0] instr_f;
wire clr_f;
wire en_f;

wire [15:0] instr_d;
wire [15:0] next_pc_d;
wire [15:0] incr_pc_d;

//Controller
wire [2:0]  a1_d;
wire [2:0]  a2_d;
wire [2:0]  a3_d;
wire [15:0] imm_d;

wire [1:0] pc_src_d;
wire pc_en_d;
wire stall_d;
wire [1:0] alu_srcA_d;
wire alu_srcB_d;
wire [4:0] alu_control_d;
wire mem_write_d;
wire [1:0] result_src_d;

//Decode pipeline
wire en_d;
wire clr_d;
wire [2:0] a1_rd;
wire [2:0] a2_rd;
wire [2:0] a3_rd;
wire [15:0] incr_pc_rd;
wire [15:0] next_pc_rd;
wire [15:0] imm_rd;

wire [1:0] alu_srcA_rd;
wire  alu_srcB_rd;
wire [4:0] alu_control_rd;
wire mem_write_rd;
wire [1:0] result_src_rd;
wire [1:0] pc_src_rd;

//Register file
wire        we;
wire [2:0]  a3_w;
wire  reg_write_w;
wire [15:0] rd1_rd, rd2_rd;

//RD stage Pipeline

wire clr_rd;
wire en_rd;
wire [15:0] incr_pc_e, pc_e, next_pc_e;
wire [15:0] rd1_e, rd2_e;
wire [2:0] a1_e, a2_e, a3_e;
wire [15:0] imm_e;

wire [1:0]  alu_srcA_e; 
wire alu_srcB_e;
wire [4:0]  alu_control_e;
wire        mem_write_e;
wire [1:0]  result_src_e;
wire [1:0]  pc_src_e;

//ALU
wire [1:0] forwardAE, forwardBE;
wire [15:0] alu_a1, alu_b1;
wire [15:0] alu_out_m;

wire [15:0] alu_a;
wire [15:0] alu_b;

wire carry_in, zero_in;
wire carry_out, zero_out;
wire branch;
wire reg_write_e;
wire [15:0] alu_out_e;

//Execute Pipeline
wire clr_e;
wire en_e;
wire [15:0] incr_pc_m, rd2_m, rd2_m1;
wire [2:0]  a3_m;
wire        reg_write_m, mem_write_m;
wire [1:0]  result_src_m;

//Memory
wire [15:0] dmem_out_m;

//Mem Stage Pipeline
wire clr_m;
wire en_m;
wire [15:0] dmem_out_w;
wire [15:0] incr_pc_w;
wire [1:0]  result_src_w;

//Extra
wire flag_sw_d, flag_sw_rd, flag_sw_e, flag_sw_m;
wire flag_lw_d, flag_lw_rd, flag_lw_e, flag_lw_m;
wire [15:0] flag_store_e, flag_store_m;


mux41 pc_mux(
    .a (incr_pc_f),
    .b (new_pc),
    .c (result_out),
    .d (rd2_e),
    .sel (pc_src),
    .y (pc)
);

program_counter pc_main (
    .clk     (clk),
    .rst     (rst),
    .next_pc (pc),
    .pc_en   (pc_en),
    .pc      (next_pc_f),
    .incr_pc (incr_pc_f)
);

mem_inst imem (
    .a (next_pc_f),
    .rd (instr_f)
);

pipeline_reg1 pr1 (
    .clk        (clk),
    .reset      (rst),
    .clr_f      (clr_f),
    .en_f       (en_f),
    .stall      (stall),

    .instr_f    (instr_f),
    .pc_f       (next_pc_f),
    .incr_pc_f  (incr_pc_f),

    //.pc_src_f   (pc_src_f),

    .instr_d    (instr_d),
    .pc_d       (next_pc_d),
    .incr_pc_d  (incr_pc_d)
    //.pc_src_d   (pc_src_d)
);

controller decoder (                       //Controller
    .clk         (clk),
    .rst         (rst),

    .instr       (instr_d),
    .A1          (a1_d),
    .A2          (a2_d),
    .A3          (a3_d),
    .imm         (imm_d),

    .pc_src      (pc_src_d),
    .pc_en       (pc_en),
    .stall       (stall),
    .alu_srcA    (alu_srcA_d),
    .alu_srcB    (alu_srcB_d),
    .alu_control (alu_control_d),
    .mem_write   (mem_write_d),
    .result_src  (result_src_d),
    .flag_lw     (flag_lw_d),
    .flag_sw     (flag_sw_d)
);


pipeline_reg2 pr2 (                     //PR2
    .clk            (clk),
    .reset          (rst),
    .en_d           (en_d),
    .clr_d          (clr_d),

    .a1_d           (a1_d),
    .a2_d           (a2_d),
    .a3_d           (a3_d),
    .incr_pc_d      (incr_pc_d),
    .pc_d           (next_pc_d),
    .imm_d          (imm_d),

    .alu_srcA_d     (alu_srcA_d),
    .alu_srcB_d     (alu_srcB_d),
    .alu_control_d  (alu_control_d),
    .mem_write_d    (mem_write_d),
    .result_src_d   (result_src_d),
    .pc_src_d       (pc_src_d),
    .flag_lw_d      (flag_lw_d),
    .flag_sw_d       (flag_sw_d),

    .a1_rd          (a1_rd),
    .a2_rd          (a2_rd),
    .a3_rd          (a3_rd),
    .incr_pc_rd     (incr_pc_rd),
    .pc_rd          (next_pc_rd),
    .imm_rd         (imm_rd),

    .alu_srcA_rd    (alu_srcA_rd),
    .alu_srcB_rd    (alu_srcB_rd),
    .alu_control_rd (alu_control_rd),
    .mem_write_rd   (mem_write_rd),
    .result_src_rd  (result_src_rd),
    .pc_src_rd      (pc_src_rd),
    .flag_lw_rd      (flag_lw_rd),
    .flag_sw_rd       (flag_sw_rd)

);


register_file rf (
    .clk    (clk),
    .rst    (rst),
    .we     (reg_write_w),
    .a3     (a3_w),
    .wd     (result_out),
    .pc_we  (1'b1),
    .pc     (next_pc_f),
    .a1     (a1_rd),
    .a2     (a2_rd),
    .rd1    (rd1_rd),
    .rd2    (rd2_rd)
);

pipeline_reg3 pr3 (
    .clk            (clk),
    .reset          (rst),
    .clr_rd         (clr_rd),
    .en_rd          (en_rd),

    .incr_pc_rd     (incr_pc_rd),
    .pc_rd          (next_pc_rd),
    .rd1_rd         (rd1_rd),
    .rd2_rd         (rd2_rd),
    .a3_rd          (a3_rd),
    .imm_rd         (imm_rd),
    .a1_rd          (a1_rd),
    .a2_rd          (a2_rd),

    .alu_srcA_rd    (alu_srcA_rd),
    .alu_srcB_rd    (alu_srcB_rd),
    .alu_control_rd (alu_control_rd),
    .mem_write_rd   (mem_write_rd),
    .result_src_rd  (result_src_rd),
    .pc_src_rd      (pc_src_rd),
    .flag_lw_rd      (flag_lw_rd),
    .flag_sw_rd       (flag_sw_rd),

    .incr_pc_e      (incr_pc_e),
    .pc_e           (next_pc_e),
    .rd1_e          (rd1_e),
    .rd2_e          (rd2_e),
    .a3_e           (a3_e),
    .imm_e          (imm_e),
    .a1_e           (a1_e),
    .a2_e           (a2_e),

    .alu_srcA_e     (alu_srcA_e),
    .alu_srcB_e     (alu_srcB_e),
    .alu_control_e  (alu_control_e),
    .mem_write_e    (mem_write_e),
    .result_src_e   (result_src_e),
    .pc_src_e       (pc_src_e),
    .flag_lw_e      (flag_lw_e),
    .flag_sw_e      (flag_sw_e)
);






mux41 forward1(
    .a (rd1_e),
    .b (alu_out_m),
    .c (result_out),
    .d (16'd0),
    .sel (forwardAE),
    .y (alu_a1)
);

mux41 forward2(
    .a (rd2_e),
    .b (alu_out_m),
    .c (result_out),
    .d (16'd0),
    .sel (forwardBE),
    .y (alu_b1)
);

mux41 alu1(
    .a (alu_a1),
    .b (next_pc_e),
    .c (16'd0),
    .d (16'd0),
    .sel (alu_srcA_e),
    .y (alu_a)
);

mux21 alu2(
    .a (alu_b1),
    .b (imm_e),
    .sel (alu_srcB_e),
    .y (alu_b)
);

alu alu_main (
    .a           (alu_a),
    .b           (alu_b),
    .alu_control (alu_control_e),
    .carry_in    (carry_in),
    .zero_in     (zero_in),

    .alu_out     (alu_out_e),
    .carry_out   (carry_out),
    .zero_out    (zero_out),
    .jump        (branch),
    .reg_write   (reg_write_e)
);



flag_register ccr (
    .clk       (clk),
    .rst       (rst),
    .carry_in  (carry_out),
    .zero_in   (zero_out),
    .carry_out (carry_in),
    .zero_out  (zero_in),
    .flag_load  (dmem_out_m),
    .flag_store (flag_store_e),
    .flag_lw    (flag_lw_m)
);

addr_calc pc_imm_2 (
    .pc     (next_pc_e),
    .imm    (imm_e),
    .new_pc (new_pc)
);

pc_src_ctrl combo (
    .branch      (branch),
    .pc_src_in   (pc_src_e),
    .pc_src_out  (pc_src)
);



pipeline_reg4 pr4 (
    .clk          (clk),
    .reset        (rst),
    .clr_e        (clr_e),
    .en_e         (1'b1),

    .incr_pc_e    (incr_pc_e),
    .alu_out_e    (alu_out_e),
    .rd2_e        (rd2_e),
    .a3_e         (a3_e),
    .flag_store_e (flag_store_e),
    .reg_write_e  (reg_write_e),
    .mem_write_e  (mem_write_e),
    .result_src_e (result_src_e),
    .flag_lw_e      (flag_lw_e),
    .flag_sw_e      (flag_sw_e),

    .incr_pc_m    (incr_pc_m),
    .alu_out_m    (alu_out_m),
    .rd2_m        (rd2_m),
    .a3_m         (a3_m),
    .flag_store_m (flag_store_m),
    .reg_write_m  (reg_write_m),
    .mem_write_m  (mem_write_m),
    .result_src_m (result_src_m),
    .flag_lw_m      (flag_lw_m),
    .flag_sw_m      (flag_sw_m)
);

mux21 mem_wd_mux(
    .a (rd2_m),
    .b (flag_store_m),
    .sel (flag_sw_m),
    .y (rd2_m1)
);

mem_data dmem (                
    .clk (clk),
    .a  (alu_out_m),
    .we (mem_write_m),
    .wd (rd2_m1),
    .rd (dmem_out_m)
);


pipeline_reg5 pr5 (
    .clk           (clk),
    .reset         (rst),
    .clr_m         (1'b0),
    .en_m          (1'b1),

    .dmem_out_m    (dmem_out_m),
    .alu_out_m     (alu_out_m),
    .a3_m          (a3_m),
    .incr_pc_m     (incr_pc_m),
    .reg_write_m   (reg_write_m),
    .result_src_m  (result_src_m),

    .dmem_out_w    (dmem_out_w),
    .alu_out_w     (alu_out_w),
    .a3_w          (a3_w),
    .incr_pc_w     (incr_pc_w),
    .reg_write_w   (reg_write_w),
    .result_src_w  (result_src_w)
);

mux41 result_mux(
    .a (alu_out_w),
    .b (dmem_out_w),
    .c (incr_pc_w),
    .d (16'd0),
    .sel (result_src_w),
    .y (result_out)
);

wire stallF, stallD, stallRD;

assign en_f  = ~stallF;
assign en_d  = ~stallD;
assign en_rd = ~stallRD;

hazard_unit hu (
    .a1_rd        (a1_rd),
    .a2_rd        (a2_rd),

    .a1_e         (a1_e),
    .a2_e         (a2_e),

    .a3_e         (a3_e),
    .result_src_e (result_src_e),
    .branch       (branch),

    .a3_m         (a3_m),
    .reg_write_m  (reg_write_m),

    .a3_w         (a3_w),
    .reg_write_w  (reg_write_w),

    .ForwardAE    (forwardAE),
    .ForwardBE    (forwardBE),

    .stallF       (stallF),
    .stallD       (stallD),
    .stallRD      (stallRD),

    .flushF       (clr_f),
    .flushD       (clr_d),
    .flushRD      (clr_rd),
    .flushE       (clr_e)
);


endmodule









// 2x1 Multiplexer
module mux21 (
    input  wire [15:0] a,
    input  wire [15:0] b,
    input  wire        sel,
    output wire [15:0] y
);
    assign y = sel ? b : a;

endmodule


// 4x1 Multiplexer
module mux41 (
    input  wire [15:0] a,
    input  wire [15:0] b,
    input  wire [15:0] c,
    input  wire [15:0] d,
    input  wire [1:0]  sel,
    output reg  [15:0] y
);
    always @(*) begin
        case (sel)
            2'b00 : y = a;
            2'b01 : y = b;
            2'b10 : y = c;
            2'b11 : y = d;
            default: y = 16'd0;
        endcase
    end

endmodule





//memory address