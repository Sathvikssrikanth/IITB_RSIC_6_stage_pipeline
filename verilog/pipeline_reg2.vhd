library ieee;
use ieee.std_logic_1164.all;

entity pipeline_reg2 is
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        en_d          : in  std_logic;
        clr_d         : in  std_logic;
        a1_d          : in  std_logic_vector(2 downto 0);
        a2_d          : in  std_logic_vector(2 downto 0);
        a3_d          : in  std_logic_vector(2 downto 0);
        incr_pc_d     : in  std_logic_vector(15 downto 0);
        pc_d          : in  std_logic_vector(15 downto 0);
        imm_d         : in  std_logic_vector(15 downto 0);
        alu_srcA_d    : in  std_logic_vector(1 downto 0);
        alu_srcB_d    : in  std_logic;
        alu_control_d : in  std_logic_vector(4 downto 0);
        mem_write_d   : in  std_logic;
        result_src_d  : in  std_logic_vector(1 downto 0);
        pc_src_d      : in  std_logic_vector(1 downto 0);
        flag_lw_d     : in  std_logic;
        flag_sw_d     : in  std_logic;
        a1_rd         : out std_logic_vector(2 downto 0);
        a2_rd         : out std_logic_vector(2 downto 0);
        a3_rd         : out std_logic_vector(2 downto 0);
        incr_pc_rd    : out std_logic_vector(15 downto 0);
        pc_rd         : out std_logic_vector(15 downto 0);
        imm_rd        : out std_logic_vector(15 downto 0);
        alu_srcA_rd   : out std_logic_vector(1 downto 0);
        alu_srcB_rd   : out std_logic;
        alu_control_rd: out std_logic_vector(4 downto 0);
        mem_write_rd  : out std_logic;
        result_src_rd : out std_logic_vector(1 downto 0);
        pc_src_rd     : out std_logic_vector(1 downto 0);
        flag_lw_rd    : out std_logic;
        flag_sw_rd    : out std_logic
    );
end entity pipeline_reg2;

architecture pr2 of pipeline_reg2 is
begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                a1_rd     <= (others => '0');
                a2_rd     <= (others => '0');
                a3_rd     <= (others => '0');
                incr_pc_rd   <= (others => '0');
                pc_rd        <= (others => '0');
                imm_rd       <= (others => '0');
                alu_srcA_rd  <= (others => '0');
                alu_srcB_rd    <= '0';
                alu_control_rd <= "11111";
                mem_write_rd   <= '0';
                result_src_rd  <= (others => '0');
                pc_src_rd      <= (others => '0');
                flag_lw_rd     <= '0';
                flag_sw_rd     <= '0';

            elsif clr_d = '1' then
                a1_rd      <= (others => '0');
                a2_rd      <= (others => '0');
                a3_rd      <= (others => '0');
                incr_pc_rd   <= (others => '0');
                pc_rd       <= (others => '0');
                imm_rd       <= (others => '0');
                alu_srcA_rd    <= (others => '0');
                alu_srcB_rd    <= '0';
                alu_control_rd <= "11111";
                mem_write_rd   <= '0';
                result_src_rd  <= (others => '0');
                pc_src_rd      <= (others => '0');
                flag_lw_rd     <= '0';
                flag_sw_rd     <= '0';

            elsif en_d = '1' then
                a1_rd     <= a1_d;
                a2_rd     <= a2_d;
                a3_rd     <= a3_d;
                incr_pc_rd   <= incr_pc_d;
                pc_rd        <= pc_d;
                imm_rd       <= imm_d;
                alu_srcA_rd    <= alu_srcA_d;
                alu_srcB_rd    <= alu_srcB_d;
                alu_control_rd <= alu_control_d;
                mem_write_rd   <= mem_write_d;
                result_src_rd  <= result_src_d;
                pc_src_rd      <= pc_src_d;
                flag_lw_rd     <= flag_lw_d;
                flag_sw_rd     <= flag_sw_d;

            end if;
        end if;
    end process;

end architecture pr2;
