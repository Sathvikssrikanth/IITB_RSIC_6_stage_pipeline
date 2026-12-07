module pipeline_reg5 (

    input  clk,
    input  reset,
    input  clr_m,
    input  en_m,
    input wire [15:0] dmem_out_m,
    input wire [15:0] alu_out_m,
    input wire [2:0]  a3_m,
    input wire [15:0] incr_pc_m,
    input wire        reg_write_m,
    input wire [1:0]  result_src_m,

    output reg [15:0] dmem_out_w,
    output reg [15:0] alu_out_w,
    output reg [2:0]  a3_w,
    output reg [15:0] incr_pc_w,
    output reg        reg_write_w,
    output reg [1:0]  result_src_w
);

always @(posedge clk) begin

    // RESET
    if (reset) begin
        dmem_out_w   <= 16'b0;
        alu_out_w    <= 16'b0;
        a3_w         <= 3'b0;
        incr_pc_w    <= 16'b0;

        reg_write_w  <= 1'b0;
        result_src_w <= 2'b0;
    end

    // FLUSH (NOP)
    else if (clr_m) begin
        dmem_out_w   <= 16'b0;
        alu_out_w    <= 16'b0;
        a3_w         <= 3'b0;
        incr_pc_w    <= 16'b0;

        reg_write_w  <= 1'b0;
        result_src_w <= 2'b0;
    end

    // NORMAL PIPELINE UPDATE
    else if (en_m) begin
        dmem_out_w   <= dmem_out_m;
        alu_out_w    <= alu_out_m;
        a3_w         <= a3_m;
        incr_pc_w    <= incr_pc_m;

        reg_write_w  <= reg_write_m;
        result_src_w <= result_src_m;
    end

end

endmodule