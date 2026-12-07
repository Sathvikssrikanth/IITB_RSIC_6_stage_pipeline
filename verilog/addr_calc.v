module addr_calc(
    input wire [15:0] pc,
    input wire [15:0] imm,
    output wire [15:0] new_pc
);

assign new_pc = pc + imm;

endmodule