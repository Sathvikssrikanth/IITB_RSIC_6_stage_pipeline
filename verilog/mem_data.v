module mem_data(
    input  wire clk,
    input  wire [15:0]  a,
    input  wire        we,
    input  wire [15:0] wd,
    output wire [15:0] rd
);

reg [15:0] dmem [0:31];

initial begin
    dmem[0] = 16'h000A;  // data value 10
    dmem[1] = 16'h0014;  // data value 20
    dmem[2] = 16'h0004;  // data value 5
    dmem[3] = 16'h0003;  // data value 20
    dmem[4] = 16'h0002;  // data value 5
    dmem[5] = 16'h0001;  // data value 20
    dmem[6] = 16'h0006;  // data value 5
    dmem[7] = 16'h0007;  // data value 20
    dmem[8] = 16'h0008;  // data value 5
    dmem[9] = 16'h000A;  // data value 10
    dmem[10] = 16'h0005;  // data value 20
    dmem[11] = 16'h0004;  // data value 5
    dmem[12] = 16'h0003;  // data value 20
    dmem[13] = 16'h0002;  // data value 5
    dmem[14] = 16'h0001;  // data value 20
    dmem[15] = 16'h0006;  // data value 5
    dmem[16] = 16'h0007;  // data value 20
    dmem[17] = 16'h0008;  // data value 5
end

always @(posedge clk) begin
    if (we)
        dmem[a[4:0]>>1] <= wd;
end

assign rd = dmem[a[4:0]>>1];

endmodule