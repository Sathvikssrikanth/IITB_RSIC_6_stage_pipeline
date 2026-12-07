module pipeline_reg3 (    

    input wire clk,
    input wire reset,
    input wire clr_rd,
    input wire en_rd,

    // DATA
    input wire [15:0] incr_pc_rd,
    input wire [15:0] pc_rd,
    input wire [15:0] rd1_rd,
    input wire [15:0] rd2_rd,
    input wire [2:0]  a1_rd,
    input wire [2:0]  a2_rd,
    input wire [2:0]  a3_rd,
    input wire [15:0] imm_rd,

    // CONTROL (from RD stage)
    input wire [1:0] pc_src_rd,
    input wire [1:0] alu_srcA_rd,
    input wire       alu_srcB_rd,
    input wire [4:0] alu_control_rd,
    input wire       mem_write_rd,
    input wire [1:0] result_src_rd,
    input wire       flag_lw_rd,
    input wire       flag_sw_rd,

    // OUTPUTS to EX stage
    output reg [15:0] incr_pc_e,
    output reg [15:0] pc_e,
    output reg [15:0] rd1_e,
    output reg [15:0] rd2_e,
    output reg [2:0]  a1_e,
    output reg [2:0]  a2_e,
    output reg [2:0]  a3_e,
    output reg [15:0] imm_e,

    output reg [1:0] pc_src_e,
    output reg [1:0] alu_srcA_e,
    output reg       alu_srcB_e,
    output reg [4:0] alu_control_e,
    output reg       mem_write_e,
    output reg [1:0] result_src_e,
    output reg       flag_lw_e,
    output reg       flag_sw_e
    
);

always @(posedge clk) begin

    // RESET
    if (reset) begin
        incr_pc_e      <= 16'b0;
        pc_e           <= 16'b0;
        rd1_e          <= 16'b0;
        rd2_e          <= 16'b0;
        a1_e           <= 3'b0;
        a2_e           <= 3'b0;
        a3_e           <= 3'b0;
        imm_e          <= 16'b0;
        pc_src_e       <= 2'b0;
        alu_srcA_e     <= 2'b0;
        alu_srcB_e     <= 1'b0;
        alu_control_e  <= 5'd31;
        mem_write_e    <= 1'b0;
        result_src_e   <= 2'b0;
        flag_lw_e      <= 1'b0;
        flag_sw_e      <= 1'b0;
        
    end

    // FLUSH (insert NOP)
    else if (clr_rd) begin
        incr_pc_e      <= 16'b0;
        pc_e           <= 16'b0;
        rd1_e          <= 16'b0;
        rd2_e          <= 16'b0;
        a1_e           <= 3'b0;
        a2_e           <= 3'b0;
        a3_e           <= 3'b0;
        imm_e          <= 16'b0;
	    pc_src_e       <= 2'b0;
        alu_srcA_e     <= 2'b0;
        alu_srcB_e     <= 1'b0;
        alu_control_e  <= 5'd31;
        mem_write_e    <= 1'b0;
        result_src_e   <= 2'b0;
        flag_lw_e      <= 1'b0;
        flag_sw_e      <= 1'b0;
      
    end

    // NORMAL PIPELINE UPDATE
    else if (en_rd) begin
        incr_pc_e      <= incr_pc_rd;
        pc_e           <= pc_rd;
        rd1_e          <= rd1_rd;
        rd2_e          <= rd2_rd;
        a1_e           <= a1_rd;
        a2_e           <= a2_rd;
        a3_e           <= a3_rd;
        imm_e          <= imm_rd;
	    pc_src_e       <= pc_src_rd;
        alu_srcA_e     <= alu_srcA_rd;
        alu_srcB_e     <= alu_srcB_rd;
        alu_control_e  <= alu_control_rd;
        mem_write_e    <= mem_write_rd;
        result_src_e   <= result_src_rd;
        flag_lw_e      <= flag_lw_rd;
        flag_sw_e      <= flag_sw_rd;
        
    end

    // else → HOLD (stall)

end

endmodule