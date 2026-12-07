library ieee;
use ieee.std_logic_1164.all;

entity pipeline_reg1 is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        clr_f     : in  std_logic;
        en_f      : in  std_logic;
        stall     : in  std_logic;

        instr_f   : in  std_logic_vector(15 downto 0);
        pc_f      : in  std_logic_vector(15 downto 0);
        incr_pc_f : in  std_logic_vector(15 downto 0);

        instr_d   : out std_logic_vector(15 downto 0);
        pc_d      : out std_logic_vector(15 downto 0);
        incr_pc_d : out std_logic_vector(15 downto 0)
    );
end entity pipeline_reg1;

architecture pr1 of pipeline_reg1 is

    signal instr_d_r   : std_logic_vector(15 downto 0) := (others => '0');
    signal pc_d_r      : std_logic_vector(15 downto 0) := (others => '0');
    signal incr_pc_d_r : std_logic_vector(15 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if (reset = '1') then
                instr_d_r  <= (others => '0');
                pc_d_r    <= (others => '0');
                incr_pc_d_r <= (others => '0');

            elsif (clr_f = '1') then
                instr_d_r  <= (others => '0');
                pc_d_r   <= (others => '0');
                incr_pc_d_r <= (others => '0');

            elsif (en_f = '0' or stall = '1') then    --Stall is for LM/SM/LMF/SMF
                instr_d_r  <= instr_d_r;
                pc_d_r   <= pc_d_r;
                incr_pc_d_r <= incr_pc_d_r;

            elsif (en_f = '1') then
                instr_d_r  <= instr_f;
                pc_d_r  <= pc_f;
                incr_pc_d_r <= incr_pc_f;

            end if;
        end if;
    end process;

    instr_d  <= instr_d_r;
    pc_d   <= pc_d_r;
    incr_pc_d <= incr_pc_d_r;

end architecture pr1;
