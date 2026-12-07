library ieee;
use ieee.std_logic_1164.all;

entity flag_register is
    port (
        clk : in  std_logic;
        rst : in  std_logic;
        carry_in : in  std_logic;
        zero_in : in  std_logic;
        carry_out : out std_logic;
        zero_out : out std_logic;
        flag_load : in  std_logic_vector(15 downto 0);
        flag_store : out std_logic_vector(15 downto 0);
        flag_lw : in  std_logic
    );
end entity flag_register;

architecture ccr of flag_register is

    signal flag : std_logic_vector(15 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                flag <= (others => '0');
            elsif flag_lw = '1' then                  --for LMF flag load operation
                flag <= flag_load;
            else
                flag(0)  <= zero_in;                   -- in other normal cases
                flag(1)  <= carry_in;
                flag(15 downto 2) <= (others => '0');
            end if;
        end if;
    end process;

    carry_out  <= flag(1);
    zero_out   <= flag(0);
    flag_store <= flag;                                --For SMF flag store operation

end architecture ccr;
