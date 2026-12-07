library ieee;
use ieee.std_logic_1164.all;

entity pipeline_reg5 is
    port (
        clk   : in std_logic;
        reset : in std_logic;
        clr_m : in std_logic;
        en_m  : in std_logic;

        dmem_out_m   : in std_logic_vector(15 downto 0);
        alu_out_m    : in std_logic_vector(15 downto 0);
        a3_m         : in std_logic_vector(2 downto 0);
        incr_pc_m    : in std_logic_vector(15 downto 0);
        reg_write_m  : in std_logic;
        result_src_m : in std_logic_vector(1 downto 0);

        dmem_out_w   : out std_logic_vector(15 downto 0);
        alu_out_w    : out std_logic_vector(15 downto 0);
        a3_w         : out std_logic_vector(2 downto 0);
        incr_pc_w    : out std_logic_vector(15 downto 0);
        reg_write_w  : out std_logic;
        result_src_w : out std_logic_vector(1 downto 0)
    );
end entity pipeline_reg5;

architecture pr5 of pipeline_reg5 is
begin

    process(clk)
    begin
        if rising_edge(clk) then

            if (reset = '1') then
                dmem_out_w   <= (others => '0');
                alu_out_w    <= (others => '0');
                a3_w       <= (others => '0');
                incr_pc_w    <= (others => '0');
                reg_write_w  <= '0';
                result_src_w <= (others => '0');

            elsif (clr_m = '1') then
                dmem_out_w   <= (others => '0');
                alu_out_w    <= (others => '0');
                a3_w       <= (others => '0');
                incr_pc_w    <= (others => '0');
                reg_write_w  <= '0';
                result_src_w <= (others => '0');

  
            elsif (en_m = '1') then
                dmem_out_w   <= dmem_out_m;
                alu_out_w    <= alu_out_m;
                a3_w       <= a3_m;
                incr_pc_w    <= incr_pc_m;
                reg_write_w  <= reg_write_m;
                result_src_w <= result_src_m;

            end if;
        end if;
    end process;

end architecture pr5;
