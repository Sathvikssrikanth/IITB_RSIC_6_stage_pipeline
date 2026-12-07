library ieee;
use ieee.std_logic_1164.all;

entity hazard_unit is
    port (
        a1_rd        : in  std_logic_vector(2 downto 0);
        a2_rd        : in  std_logic_vector(2 downto 0);
        a1_e         : in  std_logic_vector(2 downto 0);
        a2_e         : in  std_logic_vector(2 downto 0);
        a3_e         : in  std_logic_vector(2 downto 0);
        result_src_e : in  std_logic_vector(1 downto 0);
        mispredicted       : in  std_logic;
        a3_m         : in  std_logic_vector(2 downto 0);
        reg_write_m  : in  std_logic;
        a3_w         : in  std_logic_vector(2 downto 0);
        reg_write_w  : in  std_logic;

        ForwardAE    : out std_logic_vector(1 downto 0);
        ForwardBE    : out std_logic_vector(1 downto 0);
        stallF       : out std_logic;
        stallD       : out std_logic;
        stallRD      : out std_logic;
        flushF       : out std_logic;
        flushD       : out std_logic;
        flushRD      : out std_logic;
        flushE       : out std_logic
    );
end entity hazard_unit;

architecture hu of hazard_unit is
begin

    process(a1_rd, a2_rd, a1_e, a2_e, a3_e, result_src_e, mispredicted,
            a3_m, reg_write_m, a3_w, reg_write_w)
    begin
        ForwardAE <= "00";
        ForwardBE <= "00";
        stallF    <= '0';
        stallD    <= '0';
        stallRD   <= '0';
        flushF    <= '0';
        flushD    <= '0';
        flushRD   <= '0';
        flushE    <= '0';

        if (reg_write_m = '1' and a3_m /= "000" and a3_m = a1_e) then       --Single forwarding for a1
            ForwardAE <= "01";
        elsif (reg_write_w = '1' and a3_w /= "000" and a3_w = a1_e) then    --Double forwarding for a1
            ForwardAE <= "10";
        end if;

        if (reg_write_m = '1' and a3_m /= "000" and a3_m = a2_e) then       ----Single forwarding for a2
            ForwardBE <= "01";
        elsif (reg_write_w = '1' and a3_w /= "000" and a3_w = a2_e) then    --Double forwarding for a2
            ForwardBE <= "10";
        end if;

        if (mispredicted = '1') then     --branch, flush only if mispredicted, or branch prediction will take care
            flushF  <= '1';
            flushD  <= '1';
            flushRD <= '1';
        end if;

        if (result_src_e = "01" and a3_e /= "000" and   --Load type
            (a3_e = a1_rd or a3_e = a2_rd)) then
            stallF  <= '1';
            stallD  <= '1';
            --stallRD <= '1';
            flushRD  <= '1';
        end if;

    end process;

end architecture hu;