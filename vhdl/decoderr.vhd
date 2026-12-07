library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder is
    port (
        instr  : in  std_logic_vector(15 downto 0);
        A1     : out std_logic_vector(2 downto 0);
        A2     : out std_logic_vector(2 downto 0);
        A3     : out std_logic_vector(2 downto 0);
        imm    : out std_logic_vector(15 downto 0);

        pc_src      : out std_logic_vector(1 downto 0);
        pc_en       : out std_logic;
        stall       : out std_logic;
        alu_srcA    : out std_logic_vector(1 downto 0);
        alu_srcB    : out std_logic;
        alu_control : out std_logic_vector(4 downto 0);
        mem_write   : out std_logic;
        result_src  : out std_logic_vector(1 downto 0)
    );
end entity decoder;

architecture dec of decoder is
begin

process(instr)
begin

    A1          <= "000";   --Defaults
    A2          <= "000";
    A3          <= "000";
    imm         <= (others => '0');
    pc_src      <= "00";
    pc_en       <= '0';
    stall       <= '0';
    alu_srcA    <= "00";
    alu_srcB    <= '0';
    mem_write   <= '0';
    result_src  <= "00";
    alu_control <= "11111";

    case instr(15 downto 12) is
    when "0001" =>
        A1          <= instr(11 downto 9);
        A2          <= instr(8 downto 6);
        A3          <= instr(5 downto 3);
        --imm
        pc_src      <= "00";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '0';
        mem_write   <= '0';
        result_src  <= "00";

        case instr(2 downto 0) is
        when "000" => alu_control <= "00000";       --ADA
        when "010" => alu_control <= "00001";       --ADC
        when "001" => alu_control <= "00010";       --ADZ
        when "011" => alu_control <= "00011";       --AWC
        when "100" => alu_control <= "00100";       --ACA
        when "110" => alu_control <= "00101";       --ACC
        when "101" => alu_control <= "00110";       --ACZ
        when "111" => alu_control <= "00111";       --ACW
        when others => null;
        end case;

    when "0000" =>                           --ADI
        A1 <= instr(11 downto 9);
        --A2 <= instr();
        A3 <= instr(8 downto 6);
        if instr(5) = '1' then
            imm <= "1111111111" & instr(5 downto 0);
        else
            imm <= "0000000000" & instr(5 downto 0);
        end if;
        pc_src      <= "00";
        stall       <= '0';
        pc_en       <= '1';
        alu_srcA    <= "00";
        alu_srcB    <= '1';
        mem_write   <= '0';
        result_src  <= "00";
        alu_control <= "01000";

    when "0010" =>
        A1 <= instr(11 downto 9);
        A2 <= instr(8 downto 6);               
        A3 <= instr(5 downto 3);
        --imm
        pc_src      <= "00";
        stall       <= '0';
        pc_en       <= '1';
        alu_srcA    <= "00";
        alu_srcB    <= '0';
        mem_write   <= '0';
        result_src  <= "00";

        case instr(2 downto 0) is
        when "000" => alu_control <= "01001";       --NDU
        when "010" => alu_control <= "01010";       --NDC
        when "001" => alu_control <= "01011";       --NDZ
        when "100" => alu_control <= "01100";       --NCU
        when "110" => alu_control <= "01101";       --NCC
        when "101" => alu_control <= "01110";       --NCZ
        when others => null;
        end case;

    when "0011" =>                              --LLI
        --A1 <= instr;
        --A2 <= instr;
        A3          <= instr(11 downto 9);
        imm         <= "0000000" & instr(8 downto 0);
        pc_src      <= "00";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "10";
        alu_srcB    <= '1';
        mem_write   <= '0';
        result_src  <= "00";
        alu_control <= "01111";

    when "0100" =>                              --LW
        A1 <= instr(8 downto 6);
        --A2 <= instr;
        A3 <= instr(11 downto 9);
        if instr(5) = '1' then
            imm <= "1111111111" & instr(5 downto 0);
        else
            imm <= "0000000000" & instr(5 downto 0);
        end if;
        pc_src      <= "00";
        stall       <= '0';
        pc_en       <= '1';
        alu_srcA    <= "00";
        alu_srcB    <= '1';
        mem_write   <= '0';
        result_src  <= "01";
        alu_control <= "10000";

    when "0101" =>                              --SW
        A1 <= instr(8 downto 6);
        A2 <= instr(11 downto 9);
        --A3 <= instr[11:9];
        if instr(5) = '1' then
            imm <= "1111111111" & instr(5 downto 0);
        else
            imm <= "0000000000" & instr(5 downto 0);
        end if;
        pc_src      <= "00";
        stall       <= '0';
        pc_en       <= '1';
        alu_srcA    <= "00";
        alu_srcB    <= '1';
        mem_write   <= '1';
        result_src  <= "01";
        alu_control <= "10001";

    when "0110" =>                              --LM
        A1          <= instr(8 downto 6);
        A2          <= instr(11 downto 9);
        --A3 <= instr;
        imm         <= "0000000000" & instr(5 downto 0);
        pc_src      <= "00";
        stall       <= '1';
        pc_en       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '1';
        mem_write   <= '0';
        result_src  <= "01";
        case instr(8) is
            when '0'    => alu_control <= "10010";      --LM
            when '1'    => alu_control <= "10011";      --LMF
            when others => null;
        end case;

    when "0111" =>                              --SM
        A1          <= instr(8 downto 6);
        A2          <= instr(11 downto 9);
        --A3 <= instr;
        imm         <= "0000000000" & instr(5 downto 0);
        pc_src      <= "00";
        stall       <= '1';
        pc_en       <= '1';
        alu_srcA    <= "00";
        alu_srcB    <= '1';
        mem_write   <= '1';
        result_src  <= "01";
        case instr(8) is
            when '0'    => alu_control <= "10100";      --SM
            when '1'    => alu_control <= "10101";      --SMF
            when others => null;
        end case;

    when "1000" =>                              --BEQ
        A1          <= instr(11 downto 9);
        A2          <= instr(8 downto 6);
        --A3 <= instr;
        imm         <= "000000000" & instr(5 downto 0) & '0';
        pc_src      <= "01";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '0';
        mem_write   <= '0';
        --result_src <= "00";
        alu_control <= "10110";

    when "1001" =>                              --BLT
        A1          <= instr(11 downto 9);
        A2          <= instr(8 downto 6);
        --A3 <= instr;
        imm         <= "000000000" & instr(5 downto 0) & '0';
        pc_src      <= "01";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '0';
        mem_write   <= '0';
        --result_src <= "00";
        alu_control <= "10111";

    when "1010" =>                              --BLE
        A1          <= instr(11 downto 9);
        A2          <= instr(8 downto 6);
        --A3 <= instr;
        imm         <= "000000000" & instr(5 downto 0) & '0';
        pc_src      <= "01";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '0';
        mem_write   <= '0';
        --result_src <= "00";
        alu_control <= "11000";

    when "1100" =>                              --JAL
        --A1 <= instr;
        --A2 <= instr;
        A3          <= instr(11 downto 9);
        imm         <= "000000" & instr(8 downto 0) & '0';
        pc_src      <= "01";
        pc_en       <= '1';
        stall       <= '0';
        --alu_srcA <= "00";
        --alu_srcB <= '0';
        mem_write   <= '0';
        result_src  <= "10";
        alu_control <= "11001";

    when "1101" =>                              --JLR
        --A1 <= instr;
        A2          <= instr(8 downto 6);
        A3          <= instr(11 downto 9);
        --imm ;
        pc_src      <= "11";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "10";
        alu_srcB    <= '0';
        mem_write   <= '0';
        result_src  <= "10";
        alu_control <= "11010";

    when "1111" =>                              --JRI
        A1          <= instr(11 downto 9);
        --A2 <= instr;
        --A3 <= instr;
        imm         <= "000000" & instr(8 downto 0) & '0';
        pc_src      <= "10";
        pc_en       <= '1';
        stall       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '1';
        mem_write   <= '0';
        result_src  <= "00";
        alu_control <= "11011";

    when others =>
        A1          <= "000";
        A2          <= "000";
        A3          <= "000";
        imm         <= (others => '0');
        pc_src      <= "00";
        pc_en       <= '0';
        stall       <= '0';
        alu_srcA    <= "00";
        alu_srcB    <= '0';
        mem_write   <= '0';
        result_src  <= "00";
        alu_control <= "11111";

    end case;

end process;

end architecture dec;

