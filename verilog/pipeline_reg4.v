module pipeline_reg4 (

    input clk,
    input reset,
    input clr_e,
    input en_e,
    input wire [15:0] incr_pc_e,
    input wire [15:0] alu_out_e,
    input wire [15:0] rd2_e,
    input wire [2:0]  a3_e,
    input wire [15:0] flag_store_e,
    input wire        reg_write_e,
    input wire        mem_write_e,
    input wire [1:0]  result_src_e,
    input wire       flag_lw_e,
    input wire       flag_sw_e,

    output reg [15:0] incr_pc_m,
    output reg [15:0] alu_out_m,
    output reg [15:0] rd2_m,
    output reg [2:0]  a3_m,
    output reg [15:0] flag_store_m,
    output reg        reg_write_m,
    output reg        mem_write_m,
    output reg [1:0]  result_src_m,
    output reg       flag_lw_m,
    output reg       flag_sw_m
);

always @(posedge clk) begin

    // RESET
    if (reset) begin
        incr_pc_m   <= 16'b0;
        alu_out_m   <= 16'b0;
        rd2_m       <= 16'b0;
        a3_m        <=  3'b0;
        flag_store_m <= 16'b0;

        reg_write_m  <= 1'b0;
        mem_write_m  <= 1'b0;
        result_src_m <= 2'b0;
        flag_lw_m      <= 1'b0;
        flag_sw_m      <= 1'b0;
    end

    // FLUSH (NOP)
    else if (clr_e) begin
        incr_pc_m   <= 16'b0;
        alu_out_m   <= 16'b0;
        rd2_m       <= 16'b0;
        a3_m        <=  3'b0;
        flag_store_m <= 16'b0;

        reg_write_m  <= 1'b0;
        mem_write_m  <= 1'b0;
        result_src_m <= 2'b0;
        flag_lw_m      <= 1'b0;
        flag_sw_m      <= 1'b0;
    end

    // NORMAL PIPELINE UPDATE
    else if (en_e) begin
        incr_pc_m    <= incr_pc_e;
        alu_out_m    <= alu_out_e;
        rd2_m        <= rd2_e;
        a3_m         <= a3_e;
        flag_store_m <= flag_store_e;

        reg_write_m  <= reg_write_e;
        mem_write_m  <= mem_write_e;
        result_src_m <= result_src_e;
        flag_lw_m      <= flag_lw_e;
        flag_sw_m      <= flag_sw_e;
    end

end

endmodule