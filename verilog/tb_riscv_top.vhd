library ieee;
use ieee.std_logic_1164.all;

entity tb_riscv_top is
end entity tb_riscv_top;

architecture tb of tb_riscv_top is

    signal clk : std_logic := '0';
    signal rst : std_logic;

    component riscv_top is
        port (
            clk : in std_logic;
            rst : in std_logic
        );
    end component;

begin

    dut : riscv_top
        port map (
            clk => clk,
            rst => rst
        );

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 40 ns;
        rst <= '0'; wait for 1000 ns;
        wait;
    end process;

end architecture tb;
