module controller (
    input wire clk,
    input wire rst,

    input wire [15:0] instr,
    output wire [2:0]  A1,
    output wire [2:0]  A2,
    output wire [2:0]  A3,
    output wire [15:0] imm,

    output wire [1:0] pc_src,
    output wire pc_en,
    output wire stall,
    output wire [1:0] alu_srcA,
    output wire alu_srcB,
    output wire [4:0] alu_control,
    output wire mem_write,
    output wire [1:0] result_src,
    output wire flag_lw,
    output wire flag_sw
);

wire [2:0]  A1_1;
wire [2:0]  A2_1;
wire [2:0]  A3_1;
wire [15:0] imm_1;

wire [1:0] pc_src_1;
wire pc_en_1;
wire stall_1;
wire [1:0] alu_srcA_1;
wire alu_srcB_1;
wire [4:0] alu_control_1;
wire mem_write_1;
wire [1:0] result_src_1;

decoder d1 (
    .instr(instr),
    .A1(A1_1),
    .A2(A2_1),
    .A3(A3_1),
    .imm(imm_1),
    .pc_src(pc_src_1),
    .pc_en(pc_en_1),
    .stall(stall_1),
    .alu_srcA(alu_srcA_1),
    .alu_srcB(alu_srcB_1),
    .alu_control(alu_control_1),
    .mem_write(mem_write_1),
    .result_src(result_src_1)
);

decoder_extend d2 (
    .clk(clk),
    .rst(rst),
    .instr(instr),
    .A1_1(A1_1),
    .A2_1(A2_1),
    .A3_1(A3_1),
    .imm_1(imm_1),
    .pc_src_1(pc_src_1),
    .pc_en_1(pc_en_1),
    .stall_1(stall_1),
    .alu_srcA_1(alu_srcA_1),
    .alu_srcB_1(alu_srcB_1),
    .alu_control_1(alu_control_1),
    .mem_write_1(mem_write_1),
    .result_src_1(result_src_1),

    .A1(A1),
    .A2(A2),
    .A3(A3),
    .imm(imm),
    .pc_src(pc_src),
    .pc_en(pc_en),
    .stall(stall),
    .alu_srcA(alu_srcA),
    .alu_srcB(alu_srcB),
    .alu_control(alu_control),
    .mem_write(mem_write),
    .result_src(result_src),
    .flag_lw(flag_lw),
    .flag_sw(flag_sw)
);

endmodule
