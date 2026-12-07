library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity addr_calc is                  --The Adder present in Execute stage
    port (
        pc     : in  std_logic_vector(15 downto 0);
        imm    : in  std_logic_vector(15 downto 0);
        new_pc : out std_logic_vector(15 downto 0)      --Gives (pc + imm*2)
    );                                                  --imm*2 as a whole comes from decoder unit
end entity addr_calc;

architecture pcimm2 of addr_calc is
begin

    new_pc <= std_logic_vector(unsigned(pc) + unsigned(imm));

end architecture pcimm2;
