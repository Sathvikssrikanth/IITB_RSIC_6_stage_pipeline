module mem_inst(
    input wire [15:0] a,
    output wire [15:0] rd
);

reg [15:0] imem [0:31];

initial begin
    // --- Initialization ---
   //imem[0]  = 16'h30A;  //LLI
   imem[1]  = 16'h7366;   //SMF
   //imem[2]  = 16'h7366;   //SMF
   imem[2]  = 16'h320A;  //LLI
   imem[4]  = 16'h320A;

   //imem[4]  = 16'h3402; // LLI  R1, #10        → R1 = 10
   //imem[2]  = 16'h320C; // LLI  R1, #10        → R1 = 10
   /*imem[1]  = 16'h3414; // LLI  R2, #20        → R2 = 20
   imem[2]  = 16'h3605; // LLI  R3, #5         → R3 = 5

    // --- Arithmetic ---
   imem[3]  = 16'h12A0; // ADA  R4, R1, R2     → R4 = R1+R2 = 30
   imem[4]  = 16'h18E8; // ADA  R5, R4, R3     → R5 = R4+R3 = 35
   imem[5]  = 16'h038F; // ADI  R6, R1, #15    → R6 = R1+15 = 25
   imem[6]  = 16'h12BB; // AWC  R7, R1, R2     → R7 = R1+R2+Carry

    // --- Logic ---
   imem[7]  = 16'h2298; // NDU  R3, R1, R2     → R3 = NAND(R1, R2)
   imem[8]  = 16'h22A4; // NCU  R4, R1, R2     → R4 = NAND(R1, ~R2)

    // --- Store to Memory (base R1=50) ---
   imem[9]  = 16'h3232; // LLI  R1, #50        → R1 = 50 (new base)
   imem[10] = 16'h5A40; // SW   R5, R1, #0     →imem[50] = R5 (35)
   imem[11] = 16'h5C42; // SW   R6, R1, #2     →imem[52] = R6 (25)
   imem[12] = 16'h5E44; // SW   R7, R1, #4     →imem[54] = R7

    // --- Load from Memory ---
   imem[13] = 16'h4440; // LW   R2, R1, #0     → R2 =imem[50] = 35
   imem[14] = 16'h4642; // LW   R3, R1, #2     → R3 =imem[52] = 25

    // --- Branch Test ---
   imem[15] = 16'h8542; // BEQ  R2, R5, #2     → if R2==R5, skipimem[16]
   imem[16] = 16'h3C00; // LLI  R6, #0         → R6 = 0 (skipped if equal)

    // --- More Arithmetic ---
   imem[17] = 16'h0536; // ADI  R4, R2, #-10   → R4 = R2-10 = 25
   imem[18] = 16'h18E8; // ADA  R5, R4, R3     → R5 = R4+R3 = 50
   imem[19] = 16'h28F0; // NDU  R6, R4, R3     → R6 = NAND(R4, R3)
   imem[20] = 16'h0BC1; // ADI  R7, R5, #1     → R7 = R5+1 = 51

    // --- Branch on Less Than ---
   imem[21] = 16'h9682; // BLT  R3, R2, #2     → if R3<R2, skipimem[22]
   imem[22] = 16'h3200; // LLI  R1, #0         → R1 = 0 (skipped if branch)

    // --- Jump Instructions ---
   imem[23] = 16'hC201; // JAL  R1, #1         → R1=PC+2, jump to PC+2
   imem[24] = 16'hF200; // JRI  R1, #0         → jump to R1+0 (halt loop)
   */
end

assign rd = imem[a>>1]; //Since pc is +2, we right shift to make addr = 0,1,2,3... 

endmodule



/*
//For LLI, Load and store
// --- Initialization ---
   imem[0]  = 16'h320A; // LLI  R1, #10        → R1 = 10
   imem[1]  = 16'h3402; // LLI  R2, #2         → R2 = 2
   imem[2]  = 16'h1298; // ADA  R3 = R1 + R2     
   //imem[3]  = 16'h229D; // NCC  R3 = R1 & ~R2 (if carry)
   imem[3]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[4]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[5]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[6]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[7]  = 16'h5442; // SW
   imem[8]  = 16'h4842; // LW


//Branch and JUMP
      imem[0]  = 16'h3202; // LLI  R1, #2         → R1 = 2
   imem[1]  = 16'h3402; // LLI  R2, #2         → R2 = 2
   imem[2]  = 16'h1298; // ADA  R3 = R1 + R2     
   //imem[3]  = 16'h229D; // NCC  R3 = R1 & ~R2 (if carry)
   imem[3]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[4]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[5]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[6]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[7]  = 16'h8281; // BEQ
   imem[8]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[9]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[10]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[11]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[12]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[13]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[14]  = 16'hD280; //JLR



   LM
   imem[0]  = 16'h320A;
   imem[1]  = 16'h6266;
   imem[2]  = 16'h6266;

   Hazard Forwarding 
   imem[0]  = 16'h320A; // LLI  R1, #10        → R1 = 10
   imem[1]  = 16'h3402; // LLI  R2, #2         → R2 = 2
   imem[2]  = 16'h1298; // ADA  R3 = R1 + R2 
   imem[3]  = 16'h12E0; // ADA  R4 = R1 + R3
   imem[4]  = 16'h320A; // LLI  R1, #10        → R1 = 10
   imem[5]  = 16'h320A; // LLI  R1, #10        → R1 = 10


   Forwarding 2 stages
   imem[0]  = 16'h320A; // LLI  R1, #10        → R1 = 10
   imem[1]  = 16'h3402; // LLI  R2, #2         → R2 = 2
   imem[2]  = 16'h1298; // ADA  R3 = R1 + R2 
   imem[3]  = 16'h3402; // LLI  R2, #2         → R2 = 2
   imem[4]  = 16'h12E0; // ADA  R4 = R1 + R3
   imem[5]  = 16'h320A; // LLI  R1, #10        → R1 = 10
   imem[6]  = 16'h320A; // LLI  R1, #10        → R1 = 10


   Branch Forwarding 
      imem[0]  = 16'h3202; // LLI  R1, #2         → R1 = 2
   imem[1]  = 16'h3402; // LLI  R2, #2         → R2 = 2
   imem[2]  = 16'h1298; // ADA  R3 = R1 + R2     
   //imem[3]  = 16'h229D; // NCC  R3 = R1 & ~R2 (if carry)
   imem[3]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[4]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[5]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[6]  = 16'h3602; // LLI  R3, #2         → R3 = 2
   imem[7]  = 16'h8281; // BEQ
   imem[8]  = 16'h320A;
   imem[9]  = 16'h320A;


   //LMF
   imem[0]  = 16'h320A;  //LLI
   imem[1]  = 16'h6366;   //LMF
   imem[2]  = 16'h6366;   //LMF
   imem[3]  = 16'h320A;  //LLI
   imem[4]  = 16'h320A;

   
   */