library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder_extend is
    port (
        clk           : in  std_logic;
        rst           : in  std_logic;
        instr         : in  std_logic_vector(15 downto 0);
        
        A1_1          : in  std_logic_vector(2 downto 0);       -- _1 implies inputs from decoder
        A2_1          : in  std_logic_vector(2 downto 0);
        A3_1          : in  std_logic_vector(2 downto 0);
        imm_1         : in  std_logic_vector(15 downto 0);
        A1            : out std_logic_vector(2 downto 0);
        A2            : out std_logic_vector(2 downto 0);
        A3            : out std_logic_vector(2 downto 0);
        imm           : out std_logic_vector(15 downto 0);
        
        --Controls
        pc_src_1      : in  std_logic_vector(1 downto 0);
        pc_en_1       : in  std_logic;
        stall_1       : in  std_logic;
        alu_srcA_1    : in  std_logic_vector(1 downto 0);
        alu_srcB_1    : in  std_logic;
        alu_control_1 : in  std_logic_vector(4 downto 0);
        mem_write_1   : in  std_logic;
        result_src_1  : in  std_logic_vector(1 downto 0);
        pc_src        : out std_logic_vector(1 downto 0);
        
        pc_en         : out std_logic;
        stall         : out std_logic;
        alu_srcA      : out std_logic_vector(1 downto 0);
        alu_srcB      : out std_logic;
        alu_control   : out std_logic_vector(4 downto 0);
        mem_write     : out std_logic;
        result_src    : out std_logic_vector(1 downto 0);
        flag_lw       : out std_logic;
        flag_sw       : out std_logic
    );
end entity decoder_extend;

architecture de of decoder_extend is

    signal i : std_logic_vector(2 downto 0) := "000";
    signal j : std_logic_vector(3 downto 0) := "0000";
    signal flag : std_logic := '0';
    signal instr_temp : std_logic_vector(15 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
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
                i <= "000";
                j <= "0000";
                flag        <= '0';
                instr_temp  <= (others => '0');
                flag_sw     <= '0';
                flag_lw     <= '0';
            else
                if alu_control_1 = "10010" then                                         --LM
                    if instr(to_integer(unsigned(i))) = '1' and unsigned(i) < 8 then
                        A1          <= instr(11 downto 9);
                        A3          <= std_logic_vector(to_unsigned(7, 3) - unsigned(i));
                        imm         <= instr_temp;
                        alu_srcA    <= "00";
                        alu_srcB    <= '1';
                        mem_write   <= '0';
                        result_src  <= "01";
                        alu_control <= "10010";
                        if unsigned(i) = 7 then
                            pc_src     <= "00";
                            pc_en      <= '1';
                            stall      <= '0';
                            i  <= "000";
                            instr_temp <= (others => '0');
                        else
                            pc_src <= "00";
                            pc_en  <= '0';
                            stall  <= '1';
                            i  <= std_logic_vector(unsigned(i) + 1);
                            instr_temp <= std_logic_vector(unsigned(instr_temp) + 2);
                        end if;
                        flag_sw <= '0';
                        flag_lw <= '0';

                    elsif instr(to_integer(unsigned(i))) = '0' and unsigned(i) < 8 then
                        alu_control <= "11111";
                        if unsigned(i) = 7 then
                            pc_src <= "00";
                            pc_en  <= '1';
                            stall  <= '0';
                            i <= "000";
                        else
                            pc_src <= "00";
                            pc_en  <= '0';
                            stall  <= '1';
                            i <= std_logic_vector(unsigned(i) + 1);
                        end if;
                        flag_sw    <= '0';
                        flag_lw    <= '0';
                        instr_temp <= instr_temp;
                    else
                        i     <= "000";
                        pc_src     <= "00";
                        pc_en      <= '1';
                        stall      <= '0';
                        instr_temp <= (others => '0');
                        flag_sw    <= '0';
                        flag_lw    <= '0';
                    end if;

                elsif alu_control_1 = "10011" then                                        --LMF
                    if unsigned(j) = 0 and flag = '0' then
                        A1          <= instr(11 downto 9);
                        A3          <= std_logic_vector(resize((to_unsigned(8, 4) - unsigned(j)), 3));
                        imm         <= instr_temp;
                        alu_srcA    <= "00";
                        alu_srcB    <= '1';
                        mem_write   <= '0';
                        result_src  <= "01";
                        alu_control <= "10011";
                        pc_src      <= "00";
                        pc_en       <= '0';
                        stall       <= '1';
                        flag_lw     <= '1';
                        instr_temp  <= std_logic_vector(unsigned(instr_temp) + 2);
                        flag        <= '1';

                    elsif instr(to_integer(unsigned(j))) = '1' and unsigned(j) < 9 then
                        A1          <= instr(11 downto 9);
                        A3          <= std_logic_vector(resize((to_unsigned(8, 4) - unsigned(j)), 3));
                        imm         <= instr_temp;
                        alu_srcA    <= "00";
                        alu_srcB    <= '1';
                        mem_write   <= '0';
                        result_src  <= "01";
                        alu_control <= "10011";
                        flag        <= '0';
                        flag_sw     <= '0';
                        flag_lw     <= '0';
                        if unsigned(j) = 8 then
                            pc_src     <= "00";
                            pc_en      <= '1';
                            stall      <= '0';
                            j     <= "0000";
                            instr_temp <= (others => '0');
                        else
                            pc_src     <= "00";
                            pc_en      <= '0';
                            stall      <= '1';
                            j          <= std_logic_vector(unsigned(j) + 1);
                            instr_temp <= std_logic_vector(unsigned(instr_temp) + 2);
                            flag_sw    <= '0';
                            flag_lw    <= '0';
                        end if;

                    elsif instr(to_integer(unsigned(j))) = '0' and unsigned(j) < 9 then
                        alu_control <= "11111";
                        flag        <= '0';
                        flag_sw     <= '0';
                        flag_lw     <= '0';
                        if unsigned(j) = 8 then
                            pc_src <= "00";
                            pc_en  <= '1';
                            stall  <= '0';
                            j      <= "0000";
                        else
                            pc_src <= "00";
                            pc_en  <= '0';
                            stall  <= '1';
                            j      <= std_logic_vector(unsigned(j) + 1);
                        end if;
                        instr_temp <= instr_temp;
                    else
                        j          <= "0000";
                        flag       <= '0';
                        pc_src     <= "00";
                        pc_en      <= '1';
                        stall      <= '0';
                        instr_temp <= (others => '0');
                        flag_sw    <= '0';
                        flag_lw    <= '0';
                    end if;

                elsif alu_control_1 = "10100" then                                      --SM
                    if instr(to_integer(unsigned(i))) = '1' and unsigned(i) < 8 then
                        A1          <= instr(11 downto 9);
                        A2          <= std_logic_vector(to_unsigned(7, 3) - unsigned(i));
                        imm         <= instr_temp;
                        alu_srcA    <= "00";
                        alu_srcB    <= '1';
                        mem_write   <= '1';
                        result_src  <= "01";
                        alu_control <= "10100";
                        if unsigned(i) = 7 then
                            pc_src     <= "00";
                            pc_en      <= '1';
                            stall      <= '0';
                            i   <= "000";
                            instr_temp <= (others => '0');
                        else
                            pc_src     <= "00";
                            pc_en      <= '0';
                            stall      <= '1';
                            i   <= std_logic_vector(unsigned(i) + 1);
                            instr_temp <= std_logic_vector(unsigned(instr_temp) + 2);
                        end if;
                        flag_sw <= '0';
                        flag_lw <= '0';

                    elsif instr(to_integer(unsigned(i))) = '0' and unsigned(i) < 8 then
                        mem_write   <= '0';
                        alu_control <= "11111";
                        if unsigned(i) = 7 then
                            pc_src <= "00";
                            pc_en  <= '1';
                            stall  <= '0';
                            i  <= "000";
                        else
                            pc_src <= "00";
                            pc_en  <= '0';
                            stall  <= '1';
                            i  <= std_logic_vector(unsigned(i) + 1);
                        end if;
                        flag_sw    <= '0';
                        flag_lw    <= '0';
                        instr_temp <= instr_temp;
                    else
                        i    <= "000";
                        pc_src     <= "00";
                        pc_en      <= '1';
                        stall      <= '0';
                        instr_temp <= (others => '0');
                        flag_sw    <= '0';
                        flag_lw    <= '0';
                    end if;

                elsif alu_control_1 = "10101" then                                  --SMF
                    if unsigned(j) = 0 and flag = '0' then
                        A1          <= instr(11 downto 9);
                        A2          <= std_logic_vector(resize(to_unsigned(8, 4) - unsigned(j), 3));
                        imm         <= instr_temp;
                        alu_srcA    <= "00";
                        alu_srcB    <= '1';
                        mem_write   <= '1';
                        result_src  <= "01";
                        alu_control <= "10101";
                        pc_src      <= "00";
                        pc_en       <= '0';
                        stall       <= '1';
                        flag_sw     <= '1';
                        instr_temp  <= std_logic_vector(unsigned(instr_temp) + 2);
                        flag        <= '1';

                    elsif instr(to_integer(unsigned(j))) = '1' and unsigned(j) < 9 then
                        A1          <= instr(11 downto 9);
                        A2          <= std_logic_vector(resize((to_unsigned(8, 4) - unsigned(j)), 3));
                        imm         <= instr_temp;
                        alu_srcA    <= "00";
                        alu_srcB    <= '1';
                        mem_write   <= '1';
                        result_src  <= "01";
                        alu_control <= "10101";
                        flag        <= '0';
                        flag_sw     <= '0';
                        flag_lw     <= '0';
                        if unsigned(j) = 8 then
                            pc_src     <= "00";
                            pc_en      <= '1';
                            stall      <= '0';
                            j     <= "0000";
                            instr_temp <= (others => '0');
                        else
                            pc_src     <= "00";
                            pc_en      <= '0';
                            stall      <= '1';
                            j     <= std_logic_vector(unsigned(j) + 1);
                            instr_temp <= std_logic_vector(unsigned(instr_temp) + 2);
                        end if;

                    elsif instr(to_integer(unsigned(j))) = '0' and unsigned(j) < 9 then
                        mem_write   <= '0';
                        alu_control <= "11111";
                        flag        <= '0';
                        flag_sw     <= '0';
                        flag_lw     <= '0';
                        if unsigned(j) = 8 then
                            pc_src <= "00";
                            pc_en  <= '1';
                            stall  <= '0';
                            j      <= "0000";
                        else
                            pc_src <= "00";
                            pc_en  <= '0';
                            stall  <= '1';
                            j      <= std_logic_vector(unsigned(j) + 1);
                        end if;
                        instr_temp <= instr_temp;
                    else
                        j          <= "0000";
                        pc_src     <= "00";
                        pc_en      <= '1';
                        stall      <= '0';
                        flag       <= '0';
                        flag_sw    <= '0';
                        flag_lw    <= '0';
                        instr_temp <= (others => '0');
                    end if;

                else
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
                    i <= "000";
                    j <= "0000";
                    instr_temp <= (others => '0');
                    flag <= '0';
                    flag_sw <= '0';
                    flag_lw <= '0';
                end if;
            end if;
        end if;
    end process;

end architecture de;
