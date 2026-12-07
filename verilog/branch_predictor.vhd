library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity branch_predictor is
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;
        
        --Fetch stage
        pc_f            : in  std_logic_vector(15 downto 0);
        predict_taken   : out std_logic;
        predict_target_addr  : out std_logic_vector(15 downto 0);
        
        --Execute stage 
        branch_ex       : in  std_logic;                        -- high when branch/jump is in execute
        actual_taken    : in  std_logic;                       
        actual_target_addr   : in  std_logic_vector(15 downto 0);   
        branch_pc_ex     : in  std_logic_vector(15 downto 0)    
    );
end entity branch_predictor;

architecture bp of branch_predictor is

    type hb   is array(0 to 15) of std_logic_vector(1 downto 0);
    type btaddr   is array(0 to 15) of std_logic_vector(15 downto 0);
    type valid is array(0 to 15) of std_logic;

    --Branch Predictor table
    signal history_bit      : hb   := (others => "01");             -- initially = Weakly Not Taken
    signal bta       : btaddr   := (others => (others => '0'));
    signal bta_valid : valid := (others => '0');

begin
    --Process to update the branch predictor table everytie branch comes
    process(clk)
        variable ip_addr : integer range 0 to 15;           --IP Addr equivalent, its the index for bta, hb
    begin
        if rising_edge(clk) then
            if rst = '1' then
                history_bit    <= (others => "01");
                bta_valid <= (others => '0');
            elsif branch_ex = '1' then
                ip_addr := to_integer(unsigned(branch_pc_ex(4 downto 1)));
                bta(ip_addr)       <= actual_target_addr;
                bta_valid(ip_addr) <= '1';

                if actual_taken = '1' then
                    case history_bit(ip_addr) is
                        when "00"   => history_bit(ip_addr) <= "01";
                        when "01"   => history_bit(ip_addr) <= "10";
                        when "10"   => history_bit(ip_addr) <= "11";
                        when others => history_bit(ip_addr) <= "11";   
                    end case;
                else
                    case history_bit(ip_addr) is
                        when "11"   => history_bit(ip_addr) <= "10";
                        when "10"   => history_bit(ip_addr) <= "01";
                        when "01"   => history_bit(ip_addr) <= "00";
                        when others => history_bit(ip_addr) <= "00";  
                    end case;
                end if;
            end if;
        end if;
    end process;

    -- Process to predict when a new branch comes 
    process(pc_f, history_bit, bta, bta_valid)
        variable ip_addr : integer range 0 to 15;
    begin
        ip_addr := to_integer(unsigned(pc_f(4 downto 1)));
        if (history_bit(ip_addr)(1) = '1' and bta_valid(ip_addr) = '1') then   --Branch should be predicted only when valid is high 
            predict_taken  <= '1';                                             --(Previously branch had occured and the memory has been stored into the BP table)
            predict_target_addr <= bta(ip_addr);
        else
            predict_taken  <= '0';
            predict_target_addr <= (others => '0');
        end if;
    end process;

end architecture bp;



    -- "00" = Strongly Not Taken
    -- "01" = Weakly Not Taken
    -- "10" = Weakly Taken
    -- "11" = Strongly Taken

