
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (
        a           : in std_logic_vector(15 downto 0);
        b           : in std_logic_vector(15 downto 0);
        alu_control : in std_logic_vector(4 downto 0);
        alu_out   : out std_logic_vector(15 downto 0);
        
        carry_in    : in std_logic;
        zero_in     : in std_logic;
        carry_out : out std_logic;
        zero_out  : out std_logic;
        
        jump      : out std_logic;     --Control
        reg_write : out std_logic
    );
end entity alu;

architecture alu_main of alu is
begin

    process(a, b, alu_control, carry_in, zero_in)
        variable t_a : signed(15 downto 0);         
        variable t_b : signed(15 downto 0);
        variable t_alu_out : signed(15 downto 0);
        variable t_carry_out : std_logic;
        variable t_zero_out : std_logic;
        variable t_jump : std_logic;
        variable t_reg_write : std_logic;
        variable t_temp : signed(16 downto 0);
    begin
        -- Signed operations involved
        t_a := signed(a);
        t_b := signed(b);

        t_zero_out  := zero_in;
        t_alu_out   := (others => '0');
        t_carry_out := carry_in;
        t_jump      := '0';
        t_reg_write := '0';

        case to_integer(unsigned(alu_control)) is

        when 31 => -- do nothing, hold the previous values
            t_alu_out   := t_alu_out;
            t_carry_out := carry_in;
            t_jump      := '0';
            t_reg_write := '0';      -- Used in LM/LMF to stop reg write at 0

        when 0 =>                                                       -- ADA
            t_temp      := resize(t_a, 17) + resize(t_b, 17); --Carry Detection via Width extention
            t_carry_out := t_temp(16);
            t_alu_out   := t_temp(15 downto 0);
            t_reg_write := '1';
            t_jump     := '0';

        when 1 =>                                                           -- ADC
            if carry_in = '1' then
                t_temp     := resize(t_a, 17) + resize(t_b, 17);
                t_carry_out := t_temp(16);
                t_alu_out   := t_temp(15 downto 0);
                t_reg_write := '1';
                t_jump      := '0';
            else
                t_alu_out   := t_alu_out;
                t_carry_out := carry_in;
                t_jump      := '0';
                t_reg_write := '0';
            end if;

        when 2 =>                                                          -- ADZ
            if zero_in = '1' then
                t_temp      := resize(t_a, 17) + resize(t_b, 17);
                t_carry_out := t_temp(16);
                t_alu_out   := t_temp(15 downto 0);
                t_reg_write := '1';
                t_jump     := '0';
            else
                t_alu_out   := t_alu_out;
                t_carry_out := carry_in;
                t_jump      := '0';
                t_reg_write := '0';
            end if;

        when 3 =>                                                           -- AWC
            t_temp := resize(t_a, 17) + resize(t_b, 17);
            if carry_in = '1' then
                t_temp := t_temp + 1;
            end if;
            t_carry_out := t_temp(16);
            t_alu_out   := t_temp(15 downto 0);
            t_reg_write := '1';
            t_jump      := '0';

        when 4 =>                                                               -- ACA
            t_temp      := resize(t_a, 17) + resize(not t_b, 17);
            t_carry_out := t_temp(16);
            t_alu_out   := t_temp(15 downto 0);
            t_reg_write := '1';
            t_jump      := '0';

        when 5 =>                                                                   -- ACC
            if carry_in = '1' then
                t_temp      := resize(t_a, 17) + resize(not t_b, 17);
                t_carry_out := t_temp(16);
                t_alu_out   := t_temp(15 downto 0);
                t_reg_write := '1';
                t_jump      := '0';
            else
                t_alu_out   := t_alu_out;
                t_carry_out := carry_in;
                t_jump      := '0';
                t_reg_write := '0';
            end if;

        when 6 =>                                                                   -- ACZ
            if zero_in = '1' then
                t_temp := resize(t_a, 17) + resize(not t_b, 17);
                if carry_in = '1' then
                    t_temp := t_temp + 1;
                end if;
                t_carry_out := t_temp(16);
                t_alu_out   := t_temp(15 downto 0);
                t_reg_write := '1';
                t_jump      := '0';
            else
                t_alu_out   := t_alu_out;
                t_carry_out := carry_in;
                t_jump      := '0';
                t_reg_write := '0';
            end if;

        when 7 =>                                                                   -- ACW
            t_temp := resize(t_a, 17) + resize(not t_b, 17);
            if carry_in = '1' then
                t_temp := t_temp + 1;
            end if;
            t_carry_out := t_temp(16);
            t_alu_out   := t_temp(15 downto 0);
            t_reg_write := '1';
            t_jump    := '0';

        when 8 =>                                                                       -- ADI
            t_temp      := resize(t_a, 17) + resize(t_b, 17);
            t_carry_out := t_temp(16);
            t_alu_out   := t_temp(15 downto 0);
            t_reg_write := '1';
            t_jump    := '0';

        when 9 =>                                                                   -- NDU
            t_alu_out   := not(t_a and t_b);
            t_reg_write := '1';
            t_jump      := '0';

        when 10 =>                                                      -- NDC
            if carry_in = '1' then
                t_alu_out   := not(t_a and t_b);
                t_reg_write := '1';
                t_jump    := '0';
            else
                t_alu_out  := t_alu_out;
                t_reg_write := t_reg_write;
                t_jump      := t_jump;
            end if;

        when 11 =>                                                          -- NDZ
            if zero_in = '1' then
                t_alu_out   := not(t_a and t_b);
                t_reg_write := '1';
                t_jump    := '0';
            else
                t_alu_out   := t_alu_out;
                t_reg_write := t_reg_write;
                t_jump      := t_jump;
            end if;

        when 12 =>                                                              -- NCU
            t_alu_out   := not(t_a and not t_b);
            t_reg_write := '1';
            t_jump      := '0';

        when 13 =>                                                                  -- NCC
            if carry_in = '1' then
                t_alu_out   := not(t_a and not t_b);
                t_reg_write := '1';
                t_jump      := '0';
            else
                t_alu_out   := t_alu_out;
                t_reg_write := t_reg_write;
                t_jump      := t_jump;
            end if;

        when 14 =>                                                              -- NCZ
            if zero_in = '1' then
                t_alu_out   := not(t_a and not t_b);
                t_reg_write := '1';
                t_jump      := '0';
            else
                t_alu_out   := t_alu_out;
                t_reg_write := t_reg_write;
                t_jump      := t_jump;
            end if;

        when 15 =>                                                  -- LLI
            t_alu_out   := t_a + t_b;
            t_reg_write := '1';
            t_jump      := '0';

        when 16 =>                                                       -- LW
            t_alu_out   := t_a + t_b;
            t_reg_write := '1';
            t_jump      := '0';

        when 17 =>                                                       -- SW
            t_alu_out   := t_a + t_b;
            t_reg_write := '0';
            t_jump      := '0';

        when 18 =>                                                  -- LM
            t_alu_out   := t_a + t_b;
            t_reg_write := '1';
            t_jump      := '0';

        when 19 =>                                                  -- LMF
            t_alu_out   := t_a + t_b;
            t_reg_write := '1';
            t_jump      := '0';

        when 20 =>                                                  -- SM
            t_alu_out   := t_a + t_b;
            t_reg_write := '0';
            t_jump      := '0';

        when 21 =>                                                  -- SMF
            t_alu_out   := t_a + t_b;
            t_reg_write := '0';
            t_jump      := '0';

        when 22 =>                                                   -- BEQ
            t_reg_write := '0';
            if t_a = t_b then
                t_jump := '1';
            else
                t_jump := '0';
            end if;

        when 23 =>                                                  -- BLT
            if t_a < t_b then
                t_jump := '1';
            else
                t_jump := '0';
            end if;
            t_reg_write := '0';

        when 24 =>                                                  -- BLE
            if (t_a < t_b) or (t_a = t_b) then
                t_jump := '1';
            else
                t_jump := '0';
            end if;
            t_reg_write := '0';

        when 25 =>                                                       -- JAL
            t_jump    := '1';
            t_reg_write := '1';

        when 26 =>                                                  -- JLR
            t_alu_out   := t_a + t_b;
            t_jump      := '1';
            t_reg_write := '1';

        when 27 =>                                                      -- JRI
            t_alu_out   := t_a + t_b;
            t_jump      := '1';
            t_reg_write := '0';

        when others =>
            t_alu_out   := (others => '0');
            t_carry_out := carry_in;
            t_zero_out  := zero_in;
            t_jump      := '0';
            t_reg_write := '0';

        end case;

        -- Zero flag set only for arithmetic/logic instructions (not load, store, branch, jump)
        if to_integer(unsigned(alu_control)) <= 15 then
            if t_alu_out = to_signed(0, 16) then
                t_zero_out := '1';
            else
                t_zero_out := '0';
            end if;
        else
            t_zero_out := '0';
        end if;

        alu_out   <= std_logic_vector(t_alu_out);
        carry_out <= t_carry_out;
        zero_out  <= t_zero_out;
        jump      <= t_jump;
        reg_write <= t_reg_write;

    end process;

end architecture alu_main;




