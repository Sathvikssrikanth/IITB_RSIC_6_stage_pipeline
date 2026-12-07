
module tb_controller;

    // -------------------------------------------------------
    // DUT Inputs
    // -------------------------------------------------------
    reg         clk;
    reg         rst;
    reg  [15:0] instr;

    // -------------------------------------------------------
    // DUT Outputs
    // -------------------------------------------------------
    wire [2:0]  A1, A2, A3;
    wire [15:0] imm;
    wire [1:0]  pc_src;
    wire        pc_en;
    wire        stall;
    wire [1:0]  alu_srcA;
    wire        alu_srcB;
    wire [4:0]  alu_control;
    wire        mem_write;
    wire [1:0]  result_src;

    // -------------------------------------------------------
    // Instantiate DUT
    // -------------------------------------------------------
    controller dut (
        .clk(clk), .rst(rst), .instr(instr),
        .A1(A1), .A2(A2), .A3(A3), .imm(imm),
        .pc_src(pc_src), .pc_en(pc_en), .stall(stall),
        .alu_srcA(alu_srcA), .alu_srcB(alu_srcB),
        .alu_control(alu_control),
        .mem_write(mem_write), .result_src(result_src)
    );

    // -------------------------------------------------------
    // Clock — 10 ns period
    // -------------------------------------------------------
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst <= 1'b1; #30;
        rst <= 1'b0; #10;

        //instr <= 16'h320A; #40; //LLI
       // instr <= 16'h3414; #40; //LLI
       // instr <= 16'h3605; #40; //LLI
       /* instr <= 16'h12A0; #40; //ADA
        instr <= 16'h038F; #40; //ADI
        instr  = 16'h3232; #40; // LLI  R1, #50        → R1 = 50 (new base)
        instr = 16'h5A40; #40;  // SW   R5, R1, #0     →instr50] = R5 (35)
        instr = 16'h5C42; #40;  // SW   R6, R1, #2     →instr52] = R6 (25)
        instr = 16'h5E44; #40;  // SW   R7, R1, #4     →instr54] = R7
        instr = 16'h4440; #40;  // LW   R2, R1, #0     → R2 =instr50] = 35
        instr = 16'h4642; #40;  // LW   R3, R1, #2     → R3 =instr52] = 25
        instr = 16'h8542; #40;  // BEQ  R2, R5, #2     → if R2==R5, skipinstr16]
        //instr = 16'h3C00; #40;  // LLI  R6, #0         → R6 = 0 (skipped if equal) */
        //instr = 16'h6255; #240;  //LM, Mem addr in R1, 01100110 = imm
        //instr = 16'h7266; #240;  //SM, Mem addr in R1, 01100110 = imm

        instr = 16'h63C5; #110;  //LM, Mem addr in R1, 01100110 = imm
        instr = 16'h73E6; #240;  //SM, Mem addr in R1, 01100110 = imm

        $finish();

    end

    initial begin
        $dumpfile("controller.vcd");
        $dumpvars(0,dut);
    end



endmodule
