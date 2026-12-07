module decoder_extend(
    input wire clk,
    input wire rst,

    input wire [15:0] instr,

    input wire [2:0]  A1_1,
    input wire [2:0]  A2_1,
    input wire [2:0]  A3_1,
    input wire [15:0] imm_1,
    output reg [2:0]  A1,
    output reg [2:0]  A2,
    output reg [2:0]  A3,
    output reg [ 15:0] imm,

    input wire [1:0] pc_src_1,
    input wire pc_en_1,
    input wire stall_1,    
    input wire [1:0] alu_srcA_1,
    input wire alu_srcB_1,
    input wire [4:0] alu_control_1,
    input wire mem_write_1,
    input wire [1:0] result_src_1,

    output reg [1:0] pc_src,
    output reg pc_en,
    output reg stall,
    output reg [1:0] alu_srcA,
    output reg alu_srcB,
    output reg [4:0] alu_control,
    output reg mem_write,
    output reg [1:0] result_src,
    output reg flag_lw,
    output reg flag_sw
);
reg [2:0] i = 3'd0;
reg [3:0] j = 4'd0;
reg flag = 1'b0;

reg [15:0] instr_temp = 16'd0;


always@(posedge clk) begin
    if(rst) begin
        A1 <= 3'b000;
        A2 <= 3'b000;
        A3 <= 3'b000;
        imm <= 16'd0;
        pc_src <= 2'b00;
        pc_en <= 1'b0;
        stall <= 1'b0;
        alu_srcA <= 2'b00;
        alu_srcB <= 1'b0;
        mem_write <= 1'b0;
        result_src <= 2'b00;
        alu_control <= 5'd31;
        i <= 3'd0;
        j <= 4'd0;
        flag <= 1'b0;
        instr_temp <= 16'd0;
        flag_sw <= 1'b0;
        flag_lw <= 1'b0;
    end
    else begin
        if(alu_control_1 == 5'd18) begin                         //LM
            if (instr[i] == 1'b1 && i < 8) begin
                A1 <= instr[11:9];
                //A2 <= instr[11:9];
                A3 <= (7-i);          //Address from R7 downwards
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                result_src <= 2'b01;
                alu_control <= 5'd18;
                if (i == 7) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    i <= 3'd0;
                    instr_temp <= 16'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    i <= i+1;
                    instr_temp <= instr_temp +2;
                end
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
            end

            else if (instr[i] == 1'b0 && i < 8)begin

                //A1 <= i
                //A2 <= instr[];
                //A3 <= instr[11:9];
                //imm
                //alu_srcA <= 2'b00;
                //alu_srcB <= 1'b1;
                //mem_write <= 1'b0;
                //result_src <= 2'b01;
                alu_control <= 5'b11111;
                if (i == 7) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    i <= 3'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    i <= i+1;
                end
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                instr_temp <= instr_temp;
            end
            else begin
                i <= 3'd0;
                pc_src <= 2'b00;
                pc_en <= 1'b1;
                stall <= 1'b0;
                instr_temp <= 16'd0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
            end
        end

        else if((alu_control_1 == 5'd19)) begin                         //LMF
            if(j == 1'b0 && flag == 1'b0) begin
                A1 <= instr[11:9];
                //A2 <= instr[11:9];
                A3 <= (8-j);          
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                result_src <= 2'b01;
                alu_control <= 5'd19;
                pc_src <= 2'b00;
                pc_en <= 1'b0;
                stall <= 1'b1;
                //j <= j+1;
                flag_lw <= 1;
                instr_temp <= instr_temp +2;
                flag <= flag + 1;
                
            end
            else if (instr[j] == 1'b1 && j < 9) begin
                A1 <= instr[11:9];
                //A2 <= instr[11:9];
                A3 <= (8-j);          //Address from R7 downwards
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                result_src <= 2'b01;
                alu_control <= 5'd19;
                flag <= 1'b0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                if (j == 8) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    j <= 4'd0;
                    instr_temp <= 16'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    j <= j+1;
                    instr_temp <= instr_temp +2;
                    flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                end
            end

            else if (instr[j] == 1'b0 && j < 9 )begin

                //A1 <= j
                //A2 <= instr[];
                //A3 <= instr[11:9];
                //alu_srcA <= 2'b00;
                //alu_srcB <= 1'b1;
                //mem_write <= 1'b0;
                //result_src <= 2'b01;
                alu_control <= 5'b11111;
                flag <= 1'b0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                if (j == 8) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    j <= 4'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    j <= j+1;
                end
                instr_temp <= instr_temp;
            end
            else begin
                j <= 4'd0;
                flag <= 1'b0;
                pc_src <= 2'b00;
                pc_en <= 1'b1;
                stall <= 1'b0;
                instr_temp <= 16'd0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
            end
        end

        
        else if (alu_control_1 == 5'd20) begin               //SM
            if (instr[i] == 1'b1 && i < 8) begin
                A1 <= instr[11:9];
                A2 <= (7-i);
                //A3 <= (7-i);
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b1;
                result_src <= 2'b01;
                alu_control <= 5'd20;
                if (i == 7) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    i <= 3'd0;
                    instr_temp <= 16'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    i <= i+1;
                    instr_temp <= instr_temp +2;
                end
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
            end

            else if (instr[i] == 1'b0 && i < 8)begin

                //A1 <= i
                //A2 <= instr[];
                //A3 <= instr[11:9];
                //alu_srcA <= 2'b00;
                //alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                //result_src <= 2'b01;
                alu_control <= 5'b11111;
                if (i == 7) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    i <= 3'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    i <= i+1;
                end
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                instr_temp <= instr_temp;
            end
            else begin
                i <= 3'd0;
                pc_src <= 2'b00;
                pc_en <= 1'b1;
                stall <= 1'b0;
                instr_temp <= 16'd0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
            end
        end

        else if (alu_control_1 == 5'd21) begin               //SMF
            if(j == 1'b0 && flag == 1'b0) begin
                A1 <= instr[11:9];
                A2 <= (8-j);
                //A3 <= (8-j);
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b1;
                result_src <= 2'b01;
                alu_control <= 5'd21;
                pc_src <= 2'b00;
                pc_en <= 1'b0;
                stall <= 1'b1;
                //j <= j+1;
                flag_sw <= 1'b1;
                instr_temp <= instr_temp +2;
                flag <= flag+1;
            end

            else if (instr[j] == 1'b1 && j < 9) begin
                A1 <= instr[11:9];
                A2 <= (8-j);
                //A3 <= (8-j);
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b1;
                result_src <= 2'b01;
                alu_control <= 5'd21;
                flag <= 1'b0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                if (j == 8) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    j <= 4'd0;  
                    instr_temp <= 16'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    j <= j+1;
                    instr_temp <= instr_temp +2;
                end
                
            end

            else if (instr[j] == 1'b0 && j < 9)begin

                //A1 <= j
                //A2 <= instr[];
                //A3 <= instr[11:9];
                //alu_srcA <= 2'b00;
                //alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                //result_src <= 2'b01;
                alu_control <= 5'b11111;
                flag <= 1'b0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                if (j == 8) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    j <= 4'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    j <= j+1;
                end
                instr_temp <= instr_temp;
            end
            else begin
                j <= 4'd0;
                pc_src <= 2'b00;
                pc_en <= 1'b1;
                stall <= 1'b0;
                flag <= 1'b0;
                flag_sw <= 1'b0;
                flag_lw <= 1'b0;
                instr_temp <= 16'd0;
            end
        end


        else begin
            A1 <= A1_1;
            A2 <= A2_1;
            A3 <= A3_1;
            imm <= imm_1;
            pc_src <= pc_src_1;
            pc_en <= pc_en_1;
            stall <= stall_1;
            alu_srcA <= alu_srcA_1;
            alu_srcB <= alu_srcB_1;
            mem_write <= mem_write_1;
            result_src <= result_src_1;
            alu_control <= alu_control_1;
            i <= 3'd0;
            j <= 4'd0;
            instr_temp <= 16'd0;
            flag <= 1'b0;
            flag_sw <= 1'b0;
            flag_lw <= 1'b0;
        end
    end
end



endmodule




/*
 else if((alu_control_1 == 5'd19)) begin                         //LMF
            if(j == 1'b0 && (flag == 2'b00 || flag ==2'b01) ) begin
                A1 <= instr[11:9];
                //A2 <= instr[11:9];
                A3 <= (8-j);          
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                result_src <= 2'b01;
                alu_control <= 5'd19;
                pc_src <= 2'b00;
                pc_en <= 1'b0;
                stall <= 1'b1;
                //j <= j+1;
                if(flag == 2'b00)
                    flag_rw <= 1;
                else if (flag == 2'b01)
                   flag_sw <= 1'b0;
flag_lw <= 1'b0; 
                    instr_temp <= instr_temp +2;
                flag <= flag + 1;
                
            end
            else if (instr[j] == 1'b1 && j < 9 && flag == 2'b10) begin
                A1 <= instr[11:9];
                //A2 <= instr[11:9];
                A3 <= (8-j);          //Address from R7 downwards
                imm <= instr_temp;
                alu_srcA <= 2'b00;
                alu_srcB <= 1'b1;
                mem_write <= 1'b0;
                result_src <= 2'b01;
                alu_control <= 5'd19;
               flag_sw <= 1'b0;
flag_lw <= 1'b0;
                if (j == 8) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    j <= 4'd0;
                    flag <= 1'b1;
                    instr_temp <= 16'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    j <= j+1;
                    flag <= 1'b1;
                    instr_temp <= instr_temp +2;
                end
            end

            else if (instr[j] == 1'b0 && j < 9 && flag == 2'b10)begin

                //A1 <= j
                //A2 <= instr[];
                //A3 <= instr[11:9];
                //alu_srcA <= 2'b00;
                //alu_srcB <= 1'b1;
                //mem_write <= 1'b0;
                //result_src <= 2'b01;
                alu_control <= 5'b11111;
               flag_sw <= 1'b0;
flag_lw <= 1'b0;
                if (j == 8) begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b1;
                    stall <= 1'b0;
                    flag <= 1'b1;
                    j <= 4'd0;
                end
                else begin
                    pc_src <= 2'b00;
                    pc_en <= 1'b0;
                    stall <= 1'b1;
                    flag <= 1'b1;
                    j <= j+1;
                end
                instr_temp <= instr_temp;
            end
            else begin
                j <= 4'd0;
                flag <= 1'b1;
                pc_src <= 2'b00;
                pc_en <= 1'b1;
                stall <= 1'b0;
                instr_temp <= 16'd0;
               flag_sw <= 1'b0;
flag_lw <= 1'b0;
            end
        end
            */