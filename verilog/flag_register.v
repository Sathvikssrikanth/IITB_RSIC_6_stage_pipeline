module flag_register (
    input wire clk,
    input wire rst,
    input wire carry_in,
    input wire zero_in,
    output wire carry_out,
    output wire zero_out,
    output wire [15:0] flag_load,
    input wire [15:0] flag_store,
    input wire flag_lw
);

reg [15:0] flag;

always@ (posedge clk) begin
    if(rst) begin
        flag <= 16'd0;
    end
    else if(flag_lw) begin
        flag <= flag_load;
    end
    else begin
        flag[0] <= zero_in;
        flag[1] <= carry_in;
        flag[15:2] <= 14'd0;
    end
end


assign carry_out = flag[1];
assign zero_out = flag[0];
assign flag_store = flag;

endmodule