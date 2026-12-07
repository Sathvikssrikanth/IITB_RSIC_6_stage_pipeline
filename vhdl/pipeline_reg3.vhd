library ieee;
use ieee.std_logic_1164.all;

entity pipeline_reg3 is
    port (
        clk            : in  std_logic;
        reset          : in  std_logic;
        clr_rd         : in  std_logic;
        en_rd          : in  std_logic;
        incr_pc_rd     : in  std_logic_vector(15 downto 0);
        pc_rd          : in  std_logic_vector(15 downto 0);
        rd1_rd         : in  std_logic_vector(15 downto 0);
        rd2_rd         : in  std_logic_vector(15 downto 0);
        a1_rd          : in  std_logic_vector(2 downto 0);
        a2_rd          : in  std_logic_vector(2 downto 0);
        a3_rd          : in  std_logic_vector(2 downto 0);
        imm_rd         : in  std_logic_vector(15 downto 0);
        pc_src_rd      : in  std_logic_vector(1 downto 0);
        alu_srcA_rd    : in  std_logic_vector(1 downto 0);
        alu_srcB_rd    : in  std_logic;
        alu_control_rd : in  std_logic_vector(4 downto 0);
        mem_write_rd   : in  std_logic;
        result_src_rd  : in  std_logic_vector(1 downto 0);
        flag_lw_rd     : in  std_logic;
        flag_sw_rd     : in  std_logic;
        incr_pc_e      : out std_logic_vector(15 downto 0);
        pc_e           : out std_logic_vector(15 downto 0);
        rd1_e          : out std_logic_vector(15 downto 0);
        rd2_e          : out std_logic_vector(15 downto 0);
        a1_e           : out std_logic_vector(2 downto 0);
        a2_e           : out std_logic_vector(2 downto 0);
        a3_e           : out std_logic_vector(2 downto 0);
        imm_e          : out std_logic_vector(15 downto 0);
        pc_src_e       : out std_logic_vector(1 downto 0);
        alu_srcA_e     : out std_logic_vector(1 downto 0);
        alu_srcB_e     : out std_logic;
        alu_control_e  : out std_logic_vector(4 downto 0);
        mem_write_e    : out std_logic;
        result_src_e   : out std_logic_vector(1 downto 0);
        flag_lw_e      : out std_logic;
        flag_sw_e      : out std_logic
    );
end entity pipeline_reg3;

architecture pr3 of pipeline_reg3 is
begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                incr_pc_e   <= (others => '0');
                pc_e        <= (others => '0');
                rd1_e       <= (others => '0');
                rd2_e       <= (others => '0');
                a1_e        <= (others => '0');
                a2_e        <= (others => '0');
                a3_e        <= (others => '0');
                imm_e       <= (others => '0');
                pc_src_e    <= (others => '0');
                alu_srcA_e    <= (others => '0');
                alu_srcB_e    <= '0';
                alu_control_e <= "11111";
                mem_write_e   <= '0';
                result_src_e  <= (others => '0');
                flag_lw_e     <= '0';
                flag_sw_e     <= '0';

            elsif clr_rd = '1' then
                incr_pc_e  <= (others => '0');
                pc_e       <= (others => '0');
                rd1_e      <= (others => '0');
                rd2_e      <= (others => '0');
                a1_e       <= (others => '0');
                a2_e       <= (others => '0');
                a3_e       <= (others => '0');
                imm_e      <= (others => '0');
                pc_src_e      <= (others => '0');
                alu_srcA_e    <= (others => '0');
                alu_srcB_e    <= '0';
                alu_control_e <= "11111";
                mem_write_e   <= '0';
                result_src_e  <= (others => '0');
                flag_lw_e     <= '0';
                flag_sw_e     <= '0';

            elsif en_rd = '1' then
                incr_pc_e  <= incr_pc_rd;
                pc_e       <= pc_rd;
                rd1_e      <= rd1_rd;
                rd2_e      <= rd2_rd;
                a1_e       <= a1_rd;
                a2_e       <= a2_rd;
                a3_e       <= a3_rd;
                imm_e      <= imm_rd;
                pc_src_e   <= pc_src_rd;
                alu_srcA_e    <= alu_srcA_rd;
                alu_srcB_e    <= alu_srcB_rd;
                alu_control_e <= alu_control_rd;
                mem_write_e   <= mem_write_rd;
                result_src_e  <= result_src_rd;
                flag_lw_e     <= flag_lw_rd;
                flag_sw_e     <= flag_sw_rd;

            end if;
        end if;
    end process;

end architecture pr3;
