module pipeline_reg1(     

    input wire clk,
    input wire reset,
    input wire clr_f,
    input wire en_f,

    // DATA
    input wire [15:0] instr_f, 
    input wire [15:0] pc_f,
    input wire [15:0] incr_pc_f,    
    input wire        stall,

    // OUTPUTS
    output reg [15:0] instr_d,
    output reg [15:0] pc_d,
    output reg [15:0] incr_pc_d
);

always @(posedge clk) begin

    // RESET
    if (reset) begin
        instr_d    <= 16'b0;
        pc_d       <= 16'b0;
        incr_pc_d  <= 16'b0;

    end

    // FLUSH (insert NOP)
    else if (clr_f) begin
        instr_d    <= 16'b0;
        pc_d       <= 16'b0;
        incr_pc_d  <= 16'b0;

    end

    else if (!en_f || stall) begin
        instr_d    <= instr_d;
        pc_d       <= pc_d;
        incr_pc_d  <= incr_pc_d;

     end 

    // NORMAL UPDATE
    else if (en_f) begin
        instr_d    <= instr_f;
        pc_d       <= pc_f;
        incr_pc_d  <= incr_pc_f;

    end


end

endmodule