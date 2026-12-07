module register_file (

    input wire clk,
    input wire rst,

    // write port
    input wire we,
    input wire [2:0] a3,     //Write Address
    input wire [15:0] wd,    //Write Data

    input wire pc_we,
    input wire [15:0] pc,    //Write Data for R0 register (PC)


    // read ports
    input wire [2:0] a1,
    input wire [2:0] a2,

    output wire [15:0] rd1,
    output wire [15:0] rd2

);

reg [15:0] regfile [0:7];

integer i;


always @(posedge clk) begin
    if (rst) begin
        for (i = 1; i < 8; i = i + 1)
            regfile[i] <= 16'b0;
    end
    else if (we) begin     
        regfile[a3] <= wd;
                    //Write is clocked
    end
end

always @(posedge clk) begin
    if (rst) begin
            regfile[0] <= 16'b0;
    end
    else if (pc_we && a3 != 0) begin    
        if (!we) 
            regfile[0] <= pc;            //Assigning R0
    end
end


assign rd1 = regfile[a1];    //Read keeps happening always
assign rd2 = regfile[a2];    


endmodule




