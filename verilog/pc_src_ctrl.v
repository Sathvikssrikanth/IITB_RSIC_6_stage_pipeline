module pc_src_ctrl(
    input wire branch,
    input wire [1:0] pc_src_in,
    output reg [1:0] pc_src_out
);

always@(branch, pc_src_in) begin
    if(branch) begin
        pc_src_out = pc_src_in;
    end
    else begin
        pc_src_out = 2'b00;
    end

end

endmodule