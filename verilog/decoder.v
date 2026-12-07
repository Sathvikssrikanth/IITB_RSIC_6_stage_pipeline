module decoder (
    input wire [15:0] instr,
    output reg [2:0]  A1,
    output reg [2:0]  A2,
    output reg [2:0]  A3,
    output reg [15:0] imm,

    output reg [1:0] pc_src,
    output reg pc_en,
    output reg stall,
    output reg [1:0] alu_srcA,
    output reg alu_srcB,
    output reg [4:0] alu_control,
    output reg mem_write,
    output reg [1:0] result_src
);

always@ (instr) 
begin

    A1 = 3'b000;  //Defaults
    A2 = 3'b000;
    A3 = 3'b000;
    imm = 16'd0;
    pc_src = 2'b00;
    pc_en = 1'b0;
    stall = 1'b0;
    alu_srcA = 2'b00;
    alu_srcB = 1'b0;
    mem_write = 1'b0;
    result_src = 2'b00;
    alu_control = 5'd31;

    case (instr[15:12])
    4'b0001 : begin 
        A1 = instr[11:9];
        A2 = instr[8:6];
        A3 = instr[5:3];
        //imm
        pc_src = 2'b00;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        result_src = 2'b00;
        
        case ({instr[2:0]})
        3'b000 : alu_control = 5'd0;       //ADA 
        3'b010 : alu_control = 5'd1;       //ADC
        3'b001 : alu_control = 5'd2;       //ADZ
        3'b011 : alu_control = 5'd3;       //AWC
        3'b100 : alu_control = 5'd4;       //ACA
        3'b110 : alu_control = 5'd5;       //ACC
        3'b101 : alu_control = 5'd6;       //ACZ
        3'b111 : alu_control = 5'd7;       //ACW
        endcase
    end

    4'b0000 : begin                        
        A1 = instr[11:9];
        //A2 = instr[];
        A3 = instr[8:6];
        imm = instr[5]? {10'd1, instr[5:0]} : {10'd0, instr[5:0]};
        pc_src = 2'b00;
        stall = 1'b0;
        pc_en = 1'b1;
        alu_srcA = 2'b00;
        alu_srcB = 1'b1;
        mem_write = 1'b0;
        result_src = 2'b00;
        alu_control = 5'd8;
    end

    4'b0010 : begin
        A1 = instr[11:9];           
        A2 = instr[8:6];              //ADI
        A3 = instr[5:3];
        //imm
        pc_src = 2'b00;
        stall = 1'b0;
        pc_en = 1'b1;
        alu_srcA = 2'b00;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        result_src = 2'b00;
        
        case ({instr[2:0]})
        3'b000 : alu_control = 5'd9;       //NDU 
        3'b010 : alu_control = 5'd10;       //NDC
        3'b001 : alu_control = 5'd11;       //NDZ
        3'b100 : alu_control = 5'd12;       //NCU
        3'b110 : alu_control = 5'd13;       //NCC
        3'b101 : alu_control = 5'd14;       //NCZ
        endcase
        
    end

    4'b0011 : begin                    //LLI
        //A1 = instr[11:9];
        //A2 = instr[];
        A3 = instr[11:9];
        imm = {7'd0, instr[8:0]};
        pc_src = 2'b00;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b10;
        alu_srcB = 1'b1;
        mem_write = 1'b0;
        result_src = 2'b00;
        alu_control = 5'd15;
    end

    4'b0100 : begin                    //LW
        A1 = instr[8:6];
        //A2 = instr[];
        A3 = instr[11:9];
        imm = instr[5]? {10'd1, instr[5:0]} : {10'd0, instr[5:0]};
        pc_src = 2'b00;
        stall = 1'b0;
        pc_en = 1'b1;
        alu_srcA = 2'b00;
        alu_srcB = 1'b1;
        mem_write = 1'b0;
        result_src = 2'b01;
        alu_control = 5'd16;
    end

    4'b0101 : begin                    //SW
        A1 = instr[8:6];
        A2 = instr[11:9];
        //A3 = instr[11:9];
        imm = instr[5]? {10'd1, instr[5:0]} :{10'd0, instr[5:0]};
        pc_src = 2'b00;
        stall = 1'b0;
        pc_en = 1'b1;
        alu_srcA = 2'b00;
        alu_srcB = 1'b1;
        mem_write = 1'b1;
        result_src = 2'b01;
        alu_control = 5'd17;
    end

    4'b0110 : begin                    //LM
        A1 = instr[8:6];
        A2 = instr[11:9];
        //A3 = instr[11:9];
        imm = {10'd0, instr[5:0]};
        pc_src = 2'b00;
        stall = 1'b1;
        pc_en = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b1;
        mem_write = 1'b0;
        result_src = 2'b01;
        case ({instr[8]})
            1'b0 : alu_control = 5'd18;       //LM
            1'b1 : alu_control = 5'd19;       //LMF
        endcase

    end

    4'b0111 : begin                    //SM
        A1 = instr[8:6];
        A2 = instr[11:9];
        //A3 = instr[11:9];
        imm = {10'd0, instr[5:0]};
        pc_src = 2'b00;
        stall = 1'b1;
        pc_en = 1'b1;
        alu_srcA = 2'b00;
        alu_srcB = 1'b1;
        mem_write = 1'b1;
        result_src = 2'b01;
        case ({instr[8]})
            1'b0 : alu_control = 5'd20;       //SM
            1'b1 : alu_control = 5'd21;       //SMF
        endcase
    end

    4'b1000 : begin                    //BEQ
        A1 = instr[11:9];
        A2 = instr[8:6];
        //A3 = instr[11:9];
        imm = {9'd0, instr[5:0], 1'b0};
        pc_src = 2'b01;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        //result_src = 2'b00; 
        alu_control = 5'd22;
    end

    4'b1001 : begin                    //BLT
        A1 = instr[11:9];
        A2 = instr[8:6];
        //A3 = instr[11:9];
        imm = {9'd0, instr[5:0], 1'b0};
        pc_src = 2'b01;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        //result_src = 2'b00;  
        alu_control = 5'd23;
    end

    4'b1010 : begin                    //BLE
        A1 = instr[11:9];
        A2 = instr[8:6];
        //A3 = instr[11:9];
        imm = {9'd0, instr[5:0], 1'b0};
        pc_src = 2'b01;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        //result_src = 2'b00;  
        alu_control = 5'd24;
    end

    4'b1100 : begin                    //JAL
        //A1 = instr[11:9];
        //A2 = instr[8:6];
        A3 = instr[11:9];
        imm = {6'd0, instr[8:0], 1'b0};
        pc_src = 2'b01;
        pc_en = 1'b1;
        stall = 1'b0;
        //alu_srcA = 2'b00;
        //alu_srcB = 1'b0;
        mem_write = 1'b0;
        result_src = 2'b10;
        alu_control = 5'd25;
    end

    4'b1101 : begin                    //JLR
        //A1 = instr[8:6];
        A2 = instr[8:6];
        A3 = instr[11:9];
        //imm = {7'd0, instr[8:0]};
        pc_src = 2'b11;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b10;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        result_src = 2'b10;
        alu_control = 5'd26;
    end

    4'b1111 : begin                    //JRI
        A1 = instr[11:9];
        //A2 = instr[8:6];
        //A3 = instr[11:9];
        imm = {6'd0, instr[8:0], 1'b0};
        pc_src = 2'b10;
        pc_en = 1'b1;
        stall = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b1;
        mem_write = 1'b0;
        result_src = 2'b00;
        alu_control = 5'd27;
    end

    default : begin
        A1 = 3'b000;
        A2 = 3'b000;
        A3 = 3'b000;
        imm = 16'd0;
        pc_src = 2'b00;
        pc_en = 1'b0;
        stall = 1'b0;
        alu_srcA = 2'b00;
        alu_srcB = 1'b0;
        mem_write = 1'b0;
        result_src = 2'b00;
        alu_control = 5'd31;
    end






endcase




end


endmodule
