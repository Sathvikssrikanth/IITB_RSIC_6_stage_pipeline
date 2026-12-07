library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity register_file is
    port (
        clk   : in std_logic;
        rst   : in std_logic;
        we    : in std_logic;
        a3    : in std_logic_vector(2 downto 0);     -- Write Address
        wd    : in std_logic_vector(15 downto 0);    -- Write Data
        pc_we : in std_logic;
        pc    : in std_logic_vector(15 downto 0);    -- Write Data for R0 (PC)
        a1    : in std_logic_vector(2 downto 0);
        a2    : in std_logic_vector(2 downto 0);
        rd1   : out std_logic_vector(15 downto 0);
        rd2   : out std_logic_vector(15 downto 0)
    );
end entity register_file;

architecture rf of register_file is
    type regfile_t is array(0 to 7) of std_logic_vector(15 downto 0);
    signal regfile : regfile_t := (
        5      => x"8000",
        6      => x"C000",
        others => (others => '0')
    );
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if (rst = '1') then
                for i in 0 to 7 loop
                    if (i = 7) then
                        regfile(i) <= x"8000";       -- restore predefined values on reset
                    elsif (i = 6) then
                        regfile(i) <= x"7000";
                    elsif (i = 2) then
                        regfile(i) <= x"6000";
                    elsif (i = 3) then
                        regfile(i) <= x"3000";
                    else
                        regfile(i) <= (others => '0');
                    end if;
                end loop;

            else
                -- R0 always updating from PC
                if (pc_we = '1') then
                    regfile(0) <= pc;
                end if;

                -- R1-R7 written via write port
                --if (we = '1' and a3 /= "000") then
                if (we = '1') then
                    regfile(to_integer(unsigned(a3))) <= wd;
                end if;

            end if;
        end if;
    end process;

    rd1 <= regfile(to_integer(unsigned(a1)));    -- Read keeps happening always
    rd2 <= regfile(to_integer(unsigned(a2)));

end architecture rf;
