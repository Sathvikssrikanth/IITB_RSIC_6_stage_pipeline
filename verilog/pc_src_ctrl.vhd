library ieee;
use ieee.std_logic_1164.all;

entity pc_src_ctrl is
    port (
        branch     : in  std_logic;                      
        pc_src_in  : in  std_logic_vector(1 downto 0);
        pc_src_out : out std_logic_vector(1 downto 0)
    );
end entity pc_src_ctrl;

architecture combo of pc_src_ctrl is
begin

    process(branch, pc_src_in)         --branch includes both branch and jump here
    begin
        if (branch = '1') then
            pc_src_out <= pc_src_in;
        else
            pc_src_out <= "00";
        end if;
    end process;

end architecture combo;
