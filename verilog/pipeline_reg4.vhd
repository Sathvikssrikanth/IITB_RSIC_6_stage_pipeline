library ieee;
use ieee.std_logic_1164.all;

entity pipeline_reg4 is
    port (
        clk          : in  std_logic;
        reset        : in  std_logic;
        clr_e        : in  std_logic;
        en_e         : in  std_logic;
        incr_pc_e    : in  std_logic_vector(15 downto 0);
        alu_out_e    : in  std_logic_vector(15 downto 0);
        rd2_e        : in  std_logic_vector(15 downto 0);
        a3_e         : in  std_logic_vector(2 downto 0);
        flag_store_e : in  std_logic_vector(15 downto 0);
        reg_write_e  : in  std_logic;
        mem_write_e  : in  std_logic;
        result_src_e : in  std_logic_vector(1 downto 0);
        flag_lw_e    : in  std_logic;
        flag_sw_e    : in  std_logic;
        incr_pc_m    : out std_logic_vector(15 downto 0);
        alu_out_m    : out std_logic_vector(15 downto 0);
        rd2_m        : out std_logic_vector(15 downto 0);
        a3_m         : out std_logic_vector(2 downto 0);
        flag_store_m : out std_logic_vector(15 downto 0);
        reg_write_m  : out std_logic;
        mem_write_m  : out std_logic;
        result_src_m : out std_logic_vector(1 downto 0);
        flag_lw_m    : out std_logic;
        flag_sw_m    : out std_logic
    );
end entity pipeline_reg4;

architecture pr4 of pipeline_reg4 is
begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then
                incr_pc_m    <= (others => '0');
                alu_out_m    <= (others => '0');
                rd2_m      <= (others => '0');
                a3_m       <= (others => '0');
                flag_store_m <= (others => '0');
                reg_write_m  <= '0';
                mem_write_m  <= '0';
                result_src_m <= (others => '0');
                flag_lw_m    <= '0';
                flag_sw_m   <= '0';

            elsif clr_e = '1' then
                incr_pc_m    <= (others => '0');
                alu_out_m    <= (others => '0');
                rd2_m      <= (others => '0');
                a3_m       <= (others => '0');
                flag_store_m <= (others => '0');
                reg_write_m  <= '0';
                mem_write_m  <= '0';
                result_src_m <= (others => '0');
                flag_lw_m    <= '0';
                flag_sw_m   <= '0';

            elsif en_e = '1' then
                incr_pc_m    <= incr_pc_e;
                alu_out_m    <= alu_out_e;
                rd2_m      <= rd2_e;
                a3_m       <= a3_e;
                flag_store_m <= flag_store_e;
                reg_write_m  <= reg_write_e;
                mem_write_m  <= mem_write_e;
                result_src_m <= result_src_e;
                flag_lw_m    <= flag_lw_e;
                flag_sw_m   <= flag_sw_e;

            end if;
        end if;
    end process;

end architecture pr4;
