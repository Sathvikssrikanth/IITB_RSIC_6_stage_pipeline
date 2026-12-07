
module tb_riscv_top;

    reg         clk;
    reg         rst;

    riscv_top dut (
        .clk(clk), 
        .rst(rst)
    );

    // -------------------------------------------------------
    // Clock — 10 ns period
    // -------------------------------------------------------
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst <= 1'b1; #40;
        rst <= 1'b0; #1000;


        $finish();

    end

    initial begin
        $dumpfile("riscv.vcd");
        $dumpvars(0,dut);
    end



endmodule