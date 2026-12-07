module pipeline_reg2 (   
    input wire clk,
    input wire reset,
    input wire en_d,
    input wire clr_d,

    // DATA
    input wire [2:0]  a1_d,
    input wire [2:0]  a2_d,
    input wire [2:0]  a3_d,
    input wire [15:0] incr_pc_d,
    input wire [15:0] pc_d,
    input wire [15:0] imm_d,
    
    // CONTROL
    input wire [1:0] alu_srcA_d,
    input wire       alu_srcB_d,
    input wire [4:0] alu_control_d,
    input wire       mem_write_d,
    input wire [1:0] result_src_d,
    input wire [1:0] pc_src_d,
    input wire       flag_lw_d,
    input wire       flag_sw_d,

    // OUTPUTS
    output reg [2:0]  a1_rd,
    output reg [2:0]  a2_rd,
    output reg [2:0]  a3_rd,
    output reg [15:0] incr_pc_rd,
    output reg [15:0] pc_rd,
    output reg [15:0] imm_rd,

    output reg [1:0] alu_srcA_rd,
    output reg       alu_srcB_rd,
    output reg [4:0] alu_control_rd,
    output reg       mem_write_rd,
    output reg [1:0] result_src_rd,
    output reg [1:0] pc_src_rd,
    output reg       flag_lw_rd,
    output reg       flag_sw_rd
);

always @(posedge clk) begin

    // RESET
    if (reset) begin
        a1_rd       <= 3'b0;
        a2_rd       <= 3'b0;
        a3_rd       <= 3'b0;
        incr_pc_rd  <= 16'b0;
        pc_rd       <= 16'b0;
        imm_rd      <= 16'b0;

        alu_srcA_rd    <= 2'b0;
        alu_srcB_rd    <= 1'b0;
        alu_control_rd <= 5'd31;
        mem_write_rd   <= 1'b0;
        result_src_rd  <= 2'b0;
        pc_src_rd      <= 2'b0;
        flag_lw_rd     <= 1'b0;
        flag_sw_rd     <= 1'b0;

    end

    // FLUSH (bubble / NOP)
    else if (clr_d) begin
        a1_rd       <= 3'b0;
        a2_rd       <= 3'b0;
        a3_rd       <= 3'b0;
        incr_pc_rd  <= 16'b0;
        pc_rd       <= 16'b0;
        imm_rd      <= 16'b0;

        alu_srcA_rd    <= 2'b0;
        alu_srcB_rd    <= 1'b0;
        alu_control_rd <= 5'd31;
        mem_write_rd   <= 1'b0;
        result_src_rd  <= 2'b0;
        pc_src_rd      <= 2'b0;
        flag_lw_rd     <= 1'b0;
        flag_sw_rd     <= 1'b0;
    end

    // NORMAL UPDATE
    else if (en_d) begin
        a1_rd       <= a1_d;
        a2_rd       <= a2_d;
        a3_rd       <= a3_d;
        incr_pc_rd  <= incr_pc_d;
        pc_rd       <= pc_d;
        imm_rd      <= imm_d;

        alu_srcA_rd    <= alu_srcA_d;
        alu_srcB_rd    <= alu_srcB_d;
        alu_control_rd <= alu_control_d;
        mem_write_rd   <= mem_write_d;
        result_src_rd  <= result_src_d;
        pc_src_rd      <= pc_src_d;
        flag_lw_rd     <= flag_lw_d;
        flag_sw_rd     <= flag_sw_d;

    end

    // else → HOLD

end

endmodule