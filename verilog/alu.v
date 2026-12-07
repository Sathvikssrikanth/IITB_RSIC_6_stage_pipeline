
module alu(
    input signed [15:0] a,
    input signed [15:0] b,
    input [4:0] alu_control,
    input wire carry_in,
    input wire zero_in,

    output reg signed [15:0] alu_out,
    output reg carry_out,
    output reg zero_out,
    output reg jump,
    output reg reg_write
);


always @(*)
begin
    //Defaults
    zero_out  = 1'b0;
    alu_out   = 16'd0;
    carry_out = 1'b0;
    jump      = 1'b0;
    reg_write = 1'b0;

    case(alu_control)
    
    5'd31: // do nothing , hold the previous values
    begin
        alu_out =  alu_out;
        carry_out  =  carry_in;
        jump    =  1'b0;
        reg_write   =  1'b0;      //Used in LM/LMF to stop reg write at 0
    end
    
    5'd0: // ADA
    begin
        {carry_out, alu_out} =  a + b;
        reg_write           =  1'b1;
        jump                =  1'b0;
    end
    
    5'd1: // ADC
    begin
        if(carry_in)
        begin
            {carry_out, alu_out}    =  a + b;
            reg_write              =  1'b1;
            jump                =  1'b0; 
        end    
        else 
        begin
            alu_out =  alu_out;
            carry_out  =  carry_in;
            jump    =  1'b0;
            reg_write      =  1'b0;
        end
    end    
    
    5'd2: //ADZ
    begin
        if(zero_in)
        begin
            {carry_out, alu_out}    =  a + b;
            reg_write                =  1'b1;
            jump                =  1'b0; 
        end    
        else 
        begin
            alu_out =  alu_out;
            carry_out  =  carry_in;
            jump    =  1'b0;
            reg_write      =  1'b0;
        end
    end
    
    5'd3: // AWC
    begin
        {carry_out, alu_out}    =  a + b + carry_in;
        reg_write                  =  1'b1;
        jump                =  1'b0;
    end
    
    5'd4: // ACA
    begin
        {carry_out, alu_out}    =  a + ~b;
        reg_write           =  1'b1;
        jump                =  1'b0;
    end
    
    5'd5: //ACC
    begin
        if(carry_in)
        begin
            {carry_out, alu_out}    =  a + ~b ;
            reg_write           =  1'b1;
            jump                =  1'b0; 
        end    
        else 
        begin
            alu_out =  alu_out;
            carry_out  =  carry_in;
            jump    =  1'b0;
            reg_write      =  1'b0;
        end
    end
    
    5'd6: // ACZ
    begin
        if(zero_in)
        begin
            {carry_out, alu_out}    =  a + ~b ;
            reg_write           =  1'b1;
            jump                =  1'b0; 
        end    
        else 
        begin
            alu_out =  alu_out;
            carry_out  =  carry_in;
            jump    =  1'b0;
            reg_write      =  1'b0;
        end
    end
    
    5'd7: //ACW
    begin
        {carry_out, alu_out} =  a + ~b + carry_in;
        reg_write           =  1'b1;
        jump                =  1'b0;
    end
    
    5'd8: // ADI
    begin
        {carry_out, alu_out}    =  a + b;
        reg_write           =  1'b1;
        jump                =  1'b0;
    end
    
    5'd9: //NDU
    begin
        alu_out     = ~(a & b);
        reg_write   =  1'b1;
        jump        =  1'b0;
    end
    
    5'd10: //NDC
    begin
        if(carry_in)
        begin
            alu_out    = ~(a & b);
            reg_write  =  1'b1;
            jump       =  1'b0;
        end
        
        else
        begin
            alu_out     =  alu_out;
            reg_write   =  reg_write;
            jump        =  jump;
        end   
        end 
        
        5'd11: //NDZ
        begin
        if(zero_in)
        begin
            alu_out    = ~(a & b);
            reg_write  =  1'b1;
            jump       =  1'b0;
        end
        
        else
        begin
            alu_out     =  alu_out;
            reg_write   =  reg_write;
            jump        =  jump;
        end   
        end  
        
        5'd12: //NCU
        begin
        alu_out    = ~(a & ~(b));
        reg_write  =  1'b1;
        jump       =  1'b0;
    end
    
    5'd13: //NCC
    begin
        if(carry_in)
        begin
            alu_out    = ~(a & ~(b));
            reg_write  =  1'b1;
            jump       =  1'b0;
        end
        
        else
        begin
            alu_out    =  alu_out;
            reg_write   =  reg_write;
            jump        =  jump;
        end   
        end 
        
        5'd14: //NCZ
        begin
        if(zero_in)
        begin
            alu_out   = ~(a & ~(b));
            reg_write =  1'b1;
            jump      =  1'b0;
        end
        
        else
        begin
            alu_out    =  alu_out;
            reg_write  =  reg_write;
            jump       =  jump;
        end   
        end 
        
        5'd15:// LLI
        begin
        alu_out    =  a + b;
        reg_write  =  1'b1;
        jump       =  1'b0;
        end
        
        5'd16: //LW
        begin
        alu_out    =  a + b;
        reg_write  =  1'b1;
        jump       =  1'b0;
        end
        
        5'd17: //SW
        begin
        alu_out    =  a + b;
        reg_write  =  1'b0;
        jump       =  1'b0;
        
        end
        
        5'd18: //LM
        begin
        alu_out    =  a + b;
        reg_write  =  1'b1;
        jump       =  1'b0;
        end
        
        5'd19: //LMF
        begin
        alu_out    =  a + b;
        reg_write  =  1'b1;
        jump       =  1'b0;
        end
        
        5'd20: //SM
        begin
        alu_out    =  a + b;
        reg_write  =  1'b0;
        jump       =  1'b0;
        end
        
        5'd21: //SMF
        begin
        alu_out    =  a + b;
        reg_write  =  1'b0;
        jump       =  1'b0;
        end
        
        5'd22: //BEQ
        begin
        reg_write = 1'b0;
        
        if(a==b) 
            jump  = 1'b1;
        else 
            jump  = 1'b0;
        end
        
        
        5'd23: //BLT
        begin
            jump = ($signed(a) < $signed(b));
            reg_write   = 1'b0;     
        end
        
        5'd24: //BLE
        begin
            jump = ($signed(a) < $signed(b)) || ( a == b);
            reg_write   = 1'b0;
        end
        
        5'd25: //JAL
        begin
            //alu_out    =  a + 16'd2;
            jump = 1'b1;
            reg_write  =  1'b1;  
        end
        
        5'd26: //JLR
        begin
            alu_out  =  a + b;
            jump   = 1'b1;
            reg_write  =  1'b1;  
        end

        5'd27: //JRI
        begin
            alu_out    =  a + b;
            jump   = 1'b1;
            reg_write  =  1'b0;  
        end
        
    endcase

    // only when instr not load , store, branch and jump
    zero_out = (alu_control <= 5'd17) ? (alu_out == 16'd0) : 1'b0;
    
end
        
endmodule



/* VHDL CODE
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
port(
    a          : in  signed(15 downto 0);
    b          : in  signed(15 downto 0);
    alu_control : in  std_logic_vector(4 downto 0);
    reset      : in  std_logic;

    alu_out : out signed(15 downto 0);
    carry_out  : out std_logic;
    zero    : out std_logic;
    jump    : out std_logic;
    reg_write      : out std_logic
);
end entity;

architecture Behavioral of alu is

signal alu_out_reg : signed(15 downto 0);
signal carry_reg   : std_logic;
signal zero_reg    : std_logic;
signal jump_reg    : std_logic;
signal reg_write_reg      : std_logic;

begin

alu_out <= alu_out_reg;
carry_out  <= carry_reg;
zero    <= zero_reg;
jump    <= jump_reg;
reg_write      <= reg_write_reg;

------------------------------------------------
-- ZERO FLAG
------------------------------------------------
process(all)
begin
    if unsigned(alu_control) >= 17 then
        if alu_out_reg = 0 then
            zero_reg <= '1';
        else
            zero_reg <= '0';
        end if;
    end if;
end process;

------------------------------------------------
-- MAIN ALU
------------------------------------------------
process(all)

variable temp : signed(16 downto 0);

begin

if reset = '1' then

    alu_out_reg <= (others => '0');
    carry_reg   <= '0';
    jump_reg    <= '0';
    reg_write_reg      <= '0';

else

case alu_control is

when "11111" => -- hold
    alu_out_reg <= alu_out_reg;
    carry_reg   <= carry_reg;
    jump_reg    <= jump_reg;
    reg_write_reg      <= reg_write_reg;

------------------------------------------------
-- ADA
when "00000" =>
    temp := resize(a,17) + resize(b,17);
    carry_reg   <= temp(16);
    alu_out_reg <= temp(15 downto 0);
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- ADC
when "00001" =>
    if carry_reg = '1' then
        temp := resize(a,17) + resize(b,17);
        carry_reg   <= temp(16);
        alu_out_reg <= temp(15 downto 0);
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        carry_reg   <= carry_reg;
        jump_reg    <= '0';
        reg_write_reg      <= '0';
    end if;

------------------------------------------------
-- ADZ
when "00010" =>
    if zero_reg = '1' then
        temp := resize(a,17) + resize(b,17);
        carry_reg   <= temp(16);
        alu_out_reg <= temp(15 downto 0);
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        carry_reg   <= carry_reg;
        jump_reg    <= '0';
        reg_write_reg      <= '0';
    end if;

------------------------------------------------
-- AWC
when "00011" =>
    temp := resize(a,17) + resize(b,17) +
            to_signed(to_integer(unsigned(carry_reg & "0")),17);
    carry_reg   <= temp(16);
    alu_out_reg <= temp(15 downto 0);
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- ACA
when "00100" =>
    temp := resize(a,17) + resize(not b,17);
    carry_reg   <= temp(16);
    alu_out_reg <= temp(15 downto 0);
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- ACC
when "00101" =>
    if carry_reg = '1' then
        temp := resize(a,17) + resize(b,17) +
                to_signed(to_integer(unsigned(carry_reg & "0")),17);
        carry_reg   <= temp(16);
        alu_out_reg <= temp(15 downto 0);
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        carry_reg   <= carry_reg;
        jump_reg    <= '0';
        reg_write_reg      <= '0';
    end if;

------------------------------------------------
-- ACZ
when "00110" =>
    if zero_reg = '1' then
        temp := resize(a,17) + resize(b,17) +
                to_signed(to_integer(unsigned(carry_reg & "0")),17);
        carry_reg   <= temp(16);
        alu_out_reg <= temp(15 downto 0);
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        carry_reg   <= carry_reg;
        jump_reg    <= '0';
        reg_write_reg      <= '0';
    end if;

------------------------------------------------
-- ACW
when "00111" =>
    temp := resize(a,17) + resize(not b,17) +
            to_signed(to_integer(unsigned(carry_reg & "0")),17);
    carry_reg   <= temp(16);
    alu_out_reg <= temp(15 downto 0);
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- ADI
when "01000" =>
    temp := resize(a,17) + resize(b,17);
    carry_reg   <= temp(16);
    alu_out_reg <= temp(15 downto 0);
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- NDU
when "01001" =>
    alu_out_reg <= not(a and b);
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- NDC
when "01010" =>
    if carry_reg = '1' then
        alu_out_reg <= not(a and b);
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        reg_write_reg      <= reg_write_reg;
        jump_reg    <= jump_reg;
    end if;

------------------------------------------------
-- NDZ
when "01011" =>
    if zero_reg = '1' then
        alu_out_reg <= not(a and b);
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        reg_write_reg      <= reg_write_reg;
        jump_reg    <= jump_reg;
    end if;

------------------------------------------------
-- NCU
when "01100" =>
    alu_out_reg <= not(a and not(b));
    reg_write_reg      <= '1';
    jump_reg    <= '0';

------------------------------------------------
-- NCC
when "01101" =>
    if carry_reg = '1' then
        alu_out_reg <= not(a and not(b));
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        reg_write_reg      <= reg_write_reg;
        jump_reg    <= jump_reg;
    end if;

------------------------------------------------
-- NCZ
when "01110" =>
    if zero_reg = '1' then
        alu_out_reg <= not(a and not(b));
        reg_write_reg      <= '1';
        jump_reg    <= '0';
    else
        alu_out_reg <= alu_out_reg;
        reg_write_reg      <= reg_write_reg;
        jump_reg    <= jump_reg;
    end if;

------------------------------------------------
-- LLI
when "01111" => null;

------------------------------------------------

--LW
when "10000" => null;

------------------------------------------------

--SW
when "10001" => null;

------------------------------------------------

--LM
when "10010" => null;

------------------------------------------------

--SM
when "10011" => null;

------------------------------------------------

--LMF
when "10100" => null;

------------------------------------------------

--SMF
when "10101" => null;


------------------------------------------------
-- BEQ
when "10110" =>
    reg_write_reg <= '0';
    if a = b then
        jump_reg <= '1';
    else
        jump_reg <= '0';
    end if;

------------------------------------------------
-- BLT
when "10111" =>
    reg_write_reg <= '0';
    if a < b then
        jump_reg <= '1';
    else
        jump_reg <= '0';
    end if;

------------------------------------------------
-- BLTE
when "11000" =>
    reg_write_reg <= '0';
    if (a < b) or (a = b) then
        jump_reg <= '1';
    else
        jump_reg <= '0';
    end if;

------------------------------------------------
-- JAL
when "11001" =>
    alu_out_reg <= a + 2;
    reg_write_reg      <= '1';

------------------------------------------------
-- JLR
when "11010" =>
    alu_out_reg <= a + 2;
    reg_write_reg      <= '1';

------------------------------------------------
when others =>
    null;

end case;

end if;

end process;

end architecture;

*/