library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity program_counter is
    port (
        clk     : in  std_logic;
        rst     : in  std_logic;
        next_pc : in  std_logic_vector(15 downto 0);
        pc_en   : in  std_logic;                    --for LM, SM, LMF, SMF
        pc      : out std_logic_vector(15 downto 0);
        incr_pc : out std_logic_vector(15 downto 0)
    );
end entity program_counter;

architecture pc_main of program_counter is

    signal pc_r : std_logic_vector(15 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if (rst = '1') then         
                pc_r <= (others => '0');
            elsif (pc_en = '0') then
                pc_r <= pc_r;
            else
                pc_r <= next_pc;
            end if;
        end if;
    end process;

    pc <= pc_r;
    incr_pc <= std_logic_vector(unsigned(pc_r) + 2);    --pc with the incr +2 added value included in the module

end architecture pc_main;
