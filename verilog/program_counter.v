module program_counter (
    input wire clk,
    input wire rst,
    input wire [15:0] next_pc,
    input wire pc_en,            //for LM, SM
    output reg [15:0] pc,
    output wire [15:0] incr_pc
);

always @(posedge clk) begin
    if(rst)
        pc <= 16'd0;
    else if (!pc_en)
        pc <= pc;
    else
        pc <= next_pc;
end

assign incr_pc = pc + 2;

endmodule