`timescale 1ns / 1ps

module hazard_unit (

    input  wire [2:0]  a1_rd,       // RS1 in RD stage
    input  wire [2:0]  a2_rd,       // RS2 in RD stage
    input  wire [2:0]  a1_e,        // RS1 in EX stage
    input  wire [2:0]  a2_e,        // RS2 in EX stage
    input  wire [2:0]  a3_e,        // RD  in EX stage
    input  wire [1:0]  result_src_e,// 2'b01 (load instruction)
    input  wire        branch,      // 1 = taken branch/jump resolved in EX
    input  wire [2:0]  a3_m,        // Destination register in MEM
    input  wire        reg_write_m, // MEM stage writes to register file
    input  wire [2:0]  a3_w,        // Destination register in WB
    input  wire        reg_write_w, // WB  stage writes to register file

    output reg [1:0]   ForwardAE,   // mux select for ALU operand A
    output reg [1:0]   ForwardBE,   // mux select for ALU operand B
    output reg stallF,              // stall IF  stage
    output reg stallD,              // stall ID  stage
    output reg stallRD,             // stall RD  stage
    output reg flushF,              // flush IF  stage
    output reg flushD,              // flush ID  stage
    output reg flushRD,             // flush RD  stage
    output reg flushE               // flush EX  stage (load stall)
);

always @(*) begin

    // DEFAULTS: no hazard
    ForwardAE = 2'b00;
    ForwardBE = 2'b00;

    stallF    = 1'b0;
    stallD    = 1'b0;
    stallRD   = 1'b0;

    flushF    = 1'b0;
    flushD    = 1'b0;
    flushRD   = 1'b0;
    flushE    = 1'b0;


    // Forward to ALU input A
    if      (reg_write_m && (a3_m != 3'b000) && (a3_m == a1_e))
        ForwardAE = 2'b01;   // MEM stage forward 
    else if (reg_write_w && (a3_w != 3'b000) && (a3_w == a1_e))
        ForwardAE = 2'b10;   // WB  stage forward  

    // Forward to ALU input B
    if      (reg_write_m && (a3_m != 3'b000) && (a3_m == a2_e))
        ForwardBE = 2'b01;   
    else if (reg_write_w && (a3_w != 3'b000) && (a3_w == a2_e))
        ForwardBE = 2'b10;   

    // CONTROL HAZARD - Branch / Jump 
    if (branch) begin

        flushF  = 1'b1;   
        flushD  = 1'b1;   
        flushRD = 1'b1;   
       
    end

   
    //  3. LOAD-USE HAZARD 
    if ((result_src_e == 2'b01)  &&
        (a3_e != 3'b000)         &&
        ((a3_e == a1_rd) || (a3_e == a2_rd))) begin

        stallF  = 1'b1;   
        stallD  = 1'b1;  
        stallRD = 1'b1;   
        flushE  = 1'b1;   
    end

end

endmodule
