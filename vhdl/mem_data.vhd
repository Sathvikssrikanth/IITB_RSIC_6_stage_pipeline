library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mem_data is
    port (
        clk : in  std_logic;
        
        a   : in  std_logic_vector(15 downto 0);
        we  : in  std_logic;
        wd  : in  std_logic_vector(15 downto 0);
        rd  : out std_logic_vector(15 downto 0)
    );
end entity mem_data;

architecture dmem of mem_data is

    type mem_t is array(0 to 31) of std_logic_vector(15 downto 0);

    signal dmem : mem_t := (
        0  => x"000A",  -- data value 10
        1  => x"0014",  -- data value 20
        2  => x"0004",  -- data value 5
        3  => x"0003",  -- data value 20
        4  => x"0002",  -- data value 5
        5  => x"0001",  -- data value 20
        6  => x"0006",  -- data value 5
        7  => x"0007",  -- data value 20
        8  => x"0008",  -- data value 5
        9  => x"000A",  -- data value 10
        10 => x"0005",  -- data value 20
        11 => x"0004",  -- data value 5
        12 => x"0003",  -- data value 20
        13 => x"0002",  -- data value 5
        14 => x"0001",  -- data value 20
        15 => x"0006",  -- data value 5
        16 => x"0007",  -- data value 20
        17 => x"0008",  -- data value 5
        others => x"0000"
    );

    signal addr : integer range 0 to 31;

begin

    addr <= to_integer(shift_right(unsigned(a(4 downto 0)), 1));   --Since pc does +2, we right shift here

    process(clk)
    begin
        if rising_edge(clk) then
            if (we = '1') then
                dmem(addr) <= wd;
            end if;
        end if;
    end process;

    rd <= dmem(addr);

end architecture dmem;

