library ieee;
use ieee.std_logic_1164.all;

entity mux21 is
    port (
        a   : in std_logic_vector(15 downto 0);
        b   : in std_logic_vector(15 downto 0);
        sel : in std_logic;
        y   : out std_logic_vector(15 downto 0)
    );
end entity mux21;

architecture mux21 of mux21 is
begin
    y <= b when sel = '1' else a;
end architecture mux21;


library ieee;
use ieee.std_logic_1164.all;

entity mux41 is
    port (
        a   : in std_logic_vector(15 downto 0);
        b   : in std_logic_vector(15 downto 0);
        c   : in std_logic_vector(15 downto 0);
        d   : in std_logic_vector(15 downto 0);
        sel : in std_logic_vector(1 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity mux41;

architecture mux41 of mux41 is
begin
    process(a, b, c, d, sel)
    begin
        case sel is
            when "00" => y <= a;
            when "01" => y <= b;
            when "10" => y <= c;
            when "11" => y <= d;
            when others => y <= (others => '0');
        end case;
    end process;
end architecture mux41;


library ieee;
use ieee.std_logic_1164.all;

entity riscv_top is
    port (
        clk : in std_logic;
        rst : in std_logic
    );
end entity riscv_top;

architecture iitb_risc of riscv_top is
    component mux41
        port (
            a  : in  std_logic_vector(15 downto 0);
            b  : in  std_logic_vector(15 downto 0);
            c  : in  std_logic_vector(15 downto 0);
            d  : in  std_logic_vector(15 downto 0);
            sel : in  std_logic_vector(1 downto 0);
            y  : out std_logic_vector(15 downto 0)
        );
    end component;

    component mux21
        port (
            a   : in  std_logic_vector(15 downto 0);
            b   : in  std_logic_vector(15 downto 0);
            sel : in  std_logic;
            y   : out std_logic_vector(15 downto 0)
        );
    end component;

    component program_counter
        port (
            clk     : in  std_logic;
            rst     : in  std_logic;
            next_pc : in  std_logic_vector(15 downto 0);
            pc_en   : in  std_logic;
            pc      : out std_logic_vector(15 downto 0);
            incr_pc : out std_logic_vector(15 downto 0)
        );
    end component;

    component mem_inst
        port (
            a  : in  std_logic_vector(15 downto 0);
            rd : out std_logic_vector(15 downto 0)
        );
    end component;

    component pipeline_reg1
        port (
            clk      : in  std_logic;
            reset    : in  std_logic;
            clr_f    : in  std_logic;
            en_f     : in  std_logic;
            instr_f   : in  std_logic_vector(15 downto 0);
            pc_f      : in  std_logic_vector(15 downto 0);
            incr_pc_f : in  std_logic_vector(15 downto 0);
            stall     : in  std_logic;
            instr_d   : out std_logic_vector(15 downto 0);
            pc_d      : out std_logic_vector(15 downto 0);
            incr_pc_d : out std_logic_vector(15 downto 0)
        );
    end component;

    component controller
        port (
            clk      : in  std_logic;
            rst      : in  std_logic;
            instr    : in  std_logic_vector(15 downto 0);
            A1       : out std_logic_vector(2 downto 0);
            A2       : out std_logic_vector(2 downto 0);
            A3       : out std_logic_vector(2 downto 0);
            imm      : out std_logic_vector(15 downto 0);
            pc_src   : out std_logic_vector(1 downto 0);
            pc_en    : out std_logic;
            stall    : out std_logic;
            alu_srcA  : out std_logic_vector(1 downto 0);
            alu_srcB  : out std_logic;
            alu_control : out std_logic_vector(4 downto 0);
            mem_write   : out std_logic;
            result_src  : out std_logic_vector(1 downto 0);
            flag_lw     : out std_logic;
            flag_sw     : out std_logic
        );
    end component;

    component pipeline_reg2
        port (
            clk       : in  std_logic;
            reset     : in  std_logic;
            en_d      : in  std_logic;
            clr_d     : in  std_logic;
            a1_d      : in  std_logic_vector(2 downto 0);
            a2_d      : in  std_logic_vector(2 downto 0);
            a3_d      : in  std_logic_vector(2 downto 0);
            incr_pc_d     : in  std_logic_vector(15 downto 0);
            pc_d          : in  std_logic_vector(15 downto 0);
            imm_d         : in  std_logic_vector(15 downto 0);
            alu_srcA_d    : in  std_logic_vector(1 downto 0);
            alu_srcB_d    : in  std_logic;
            alu_control_d : in  std_logic_vector(4 downto 0);
            mem_write_d   : in  std_logic;
            result_src_d  : in  std_logic_vector(1 downto 0);
            pc_src_d      : in  std_logic_vector(1 downto 0);
            flag_lw_d     : in  std_logic;
            flag_sw_d     : in  std_logic;
            a1_rd         : out std_logic_vector(2 downto 0);
            a2_rd         : out std_logic_vector(2 downto 0);
            a3_rd         : out std_logic_vector(2 downto 0);
            incr_pc_rd    : out std_logic_vector(15 downto 0);
            pc_rd         : out std_logic_vector(15 downto 0);
            imm_rd        : out std_logic_vector(15 downto 0);
            alu_srcA_rd   : out std_logic_vector(1 downto 0);
            alu_srcB_rd   : out std_logic;
            alu_control_rd: out std_logic_vector(4 downto 0);
            mem_write_rd  : out std_logic;
            result_src_rd : out std_logic_vector(1 downto 0);
            pc_src_rd     : out std_logic_vector(1 downto 0);
            flag_lw_rd    : out std_logic;
            flag_sw_rd    : out std_logic
        );
    end component;

    component register_file
        port (
            clk   : in  std_logic;
            rst   : in  std_logic;
            we    : in  std_logic;
            a3    : in  std_logic_vector(2 downto 0);
            wd    : in  std_logic_vector(15 downto 0);
            pc_we : in  std_logic;
            pc    : in  std_logic_vector(15 downto 0);
            a1    : in  std_logic_vector(2 downto 0);
            a2    : in  std_logic_vector(2 downto 0);
            rd1   : out std_logic_vector(15 downto 0);
            rd2   : out std_logic_vector(15 downto 0)
        );
    end component;

    component pipeline_reg3
        port (
            clk            : in  std_logic;
            reset          : in  std_logic;
            clr_rd         : in  std_logic;
            en_rd          : in  std_logic;
            incr_pc_rd     : in  std_logic_vector(15 downto 0);
            pc_rd          : in  std_logic_vector(15 downto 0);
            rd1_rd         : in  std_logic_vector(15 downto 0);
            rd2_rd         : in  std_logic_vector(15 downto 0);
            a1_rd          : in  std_logic_vector(2 downto 0);
            a2_rd          : in  std_logic_vector(2 downto 0);
            a3_rd          : in  std_logic_vector(2 downto 0);
            imm_rd         : in  std_logic_vector(15 downto 0);
            pc_src_rd      : in  std_logic_vector(1 downto 0);
            alu_srcA_rd    : in  std_logic_vector(1 downto 0);
            alu_srcB_rd    : in  std_logic;
            alu_control_rd : in  std_logic_vector(4 downto 0);
            mem_write_rd   : in  std_logic;
            result_src_rd  : in  std_logic_vector(1 downto 0);
            flag_lw_rd     : in  std_logic;
            flag_sw_rd     : in  std_logic;
            incr_pc_e      : out std_logic_vector(15 downto 0);
            pc_e           : out std_logic_vector(15 downto 0);
            rd1_e          : out std_logic_vector(15 downto 0);
            rd2_e          : out std_logic_vector(15 downto 0);
            a1_e           : out std_logic_vector(2 downto 0);
            a2_e           : out std_logic_vector(2 downto 0);
            a3_e           : out std_logic_vector(2 downto 0);
            imm_e          : out std_logic_vector(15 downto 0);
            pc_src_e       : out std_logic_vector(1 downto 0);
            alu_srcA_e     : out std_logic_vector(1 downto 0);
            alu_srcB_e     : out std_logic;
            alu_control_e  : out std_logic_vector(4 downto 0);
            mem_write_e    : out std_logic;
            result_src_e   : out std_logic_vector(1 downto 0);
            flag_lw_e      : out std_logic;
            flag_sw_e      : out std_logic
        );
    end component;

    component alu
        port (
            a           : in  std_logic_vector(15 downto 0);
            b           : in  std_logic_vector(15 downto 0);
            alu_control : in  std_logic_vector(4 downto 0);
            carry_in    : in  std_logic;
            zero_in     : in  std_logic;
            alu_out     : out std_logic_vector(15 downto 0);
            carry_out   : out std_logic;
            zero_out    : out std_logic;
            jump        : out std_logic;
            reg_write   : out std_logic
        );
    end component;

    component flag_register
        port (
            clk        : in  std_logic;
            rst        : in  std_logic;
            carry_in   : in  std_logic;
            zero_in    : in  std_logic;
            carry_out  : out std_logic;
            zero_out   : out std_logic;
            flag_load  : in  std_logic_vector(15 downto 0);
            flag_store : out std_logic_vector(15 downto 0);
            flag_lw    : in  std_logic
        );
    end component;

    component addr_calc
        port (
            pc     : in  std_logic_vector(15 downto 0);
            imm    : in  std_logic_vector(15 downto 0);
            new_pc : out std_logic_vector(15 downto 0)
        );
    end component;

    component pc_src_ctrl
        port (
            branch     : in  std_logic;
            pc_src_in  : in  std_logic_vector(1 downto 0);
            pc_src_out : out std_logic_vector(1 downto 0)
        );
    end component;

    component pipeline_reg4
        port (
            clk          : in  std_logic;
            reset        : in  std_logic;
            clr_e        : in  std_logic;
            en_e         : in  std_logic;
            incr_pc_e    : in  std_logic_vector(15 downto 0);
            alu_out_e    : in  std_logic_vector(15 downto 0);
            rd2_e        : in  std_logic_vector(15 downto 0);
            a3_e         : in  std_logic_vector(2 downto 0);
            flag_store_e : in  std_logic_vector(15 downto 0);
            reg_write_e  : in  std_logic;
            mem_write_e  : in  std_logic;
            result_src_e : in  std_logic_vector(1 downto 0);
            flag_lw_e    : in  std_logic;
            flag_sw_e    : in  std_logic;
            incr_pc_m    : out std_logic_vector(15 downto 0);
            alu_out_m    : out std_logic_vector(15 downto 0);
            rd2_m        : out std_logic_vector(15 downto 0);
            a3_m         : out std_logic_vector(2 downto 0);
            flag_store_m : out std_logic_vector(15 downto 0);
            reg_write_m  : out std_logic;
            mem_write_m  : out std_logic;
            result_src_m : out std_logic_vector(1 downto 0);
            flag_lw_m    : out std_logic;
            flag_sw_m    : out std_logic
        );
    end component;

    component mem_data
        port (
            clk : in  std_logic;
            a   : in  std_logic_vector(15 downto 0);
            we  : in  std_logic;
            wd  : in  std_logic_vector(15 downto 0);
            rd  : out std_logic_vector(15 downto 0)
        );
    end component;

    component pipeline_reg5
        port (
            clk          : in  std_logic;
            reset        : in  std_logic;
            clr_m        : in  std_logic;
            en_m         : in  std_logic;
            dmem_out_m   : in  std_logic_vector(15 downto 0);
            alu_out_m    : in  std_logic_vector(15 downto 0);
            a3_m         : in  std_logic_vector(2 downto 0);
            incr_pc_m    : in  std_logic_vector(15 downto 0);
            reg_write_m  : in  std_logic;
            result_src_m : in  std_logic_vector(1 downto 0);
            dmem_out_w   : out std_logic_vector(15 downto 0);
            alu_out_w    : out std_logic_vector(15 downto 0);
            a3_w         : out std_logic_vector(2 downto 0);
            incr_pc_w    : out std_logic_vector(15 downto 0);
            reg_write_w  : out std_logic;
            result_src_w : out std_logic_vector(1 downto 0)
        );
    end component;

    component hazard_unit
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
    end component;
    
        component branch_predictor
        port (
            clk             : in  std_logic;
            rst             : in  std_logic;
            pc_f            : in  std_logic_vector(15 downto 0);
            predict_taken   : out std_logic;
            predict_target_addr  : out std_logic_vector(15 downto 0);
            branch_ex : in  std_logic;
            actual_taken    : in  std_logic;
            actual_target_addr   : in  std_logic_vector(15 downto 0);
            branch_pc_ex     : in  std_logic_vector(15 downto 0)
        );
    end component;


    --PC MUX
    signal incr_pc_f   : std_logic_vector(15 downto 0);
    signal new_pc      : std_logic_vector(15 downto 0);
    signal result_out  : std_logic_vector(15 downto 0);
    signal alu_out_w   : std_logic_vector(15 downto 0);
    signal pc_src      : std_logic_vector(1 downto 0);
    
    --PC
    signal pc          : std_logic_vector(15 downto 0);
    signal pc_corrected : std_logic_vector(15 downto 0);   -- after misprediction correction
    signal next_pc_f   : std_logic_vector(15 downto 0);
    signal pc_en       : std_logic;
    signal stall       : std_logic;
    signal pc_en_gated : std_logic;
    
    --Fetch Stage Pipeline
    signal instr_f     : std_logic_vector(15 downto 0);
    signal clr_f       : std_logic;
    signal en_f        : std_logic;
    
    signal instr_d     : std_logic_vector(15 downto 0);
    signal next_pc_d   : std_logic_vector(15 downto 0);
    signal incr_pc_d   : std_logic_vector(15 downto 0);
    
    --Controller
    signal a1_d        : std_logic_vector(2 downto 0);
    signal a2_d        : std_logic_vector(2 downto 0);
    signal a3_d        : std_logic_vector(2 downto 0);
    signal imm_d       : std_logic_vector(15 downto 0);
    
    signal pc_src_d    : std_logic_vector(1 downto 0);
    signal pc_en_d     : std_logic;
    signal stall_d     : std_logic;
    signal alu_srcA_d  : std_logic_vector(1 downto 0);
    signal alu_srcB_d  : std_logic;
    signal alu_control_d : std_logic_vector(4 downto 0);
    signal mem_write_d : std_logic;
    signal result_src_d: std_logic_vector(1 downto 0);
    
    --Decode Stage Pipeline
    signal en_d        : std_logic;
    signal clr_d       : std_logic;
    signal a1_rd       : std_logic_vector(2 downto 0);
    signal a2_rd       : std_logic_vector(2 downto 0);
    signal a3_rd       : std_logic_vector(2 downto 0);
    signal incr_pc_rd  : std_logic_vector(15 downto 0);
    signal next_pc_rd  : std_logic_vector(15 downto 0);
    signal imm_rd      : std_logic_vector(15 downto 0);
    signal alu_srcA_rd : std_logic_vector(1 downto 0);
    signal alu_srcB_rd : std_logic;
    signal alu_control_rd : std_logic_vector(4 downto 0);
    signal mem_write_rd: std_logic;
    signal result_src_rd : std_logic_vector(1 downto 0);
    signal pc_src_rd   : std_logic_vector(1 downto 0);
    
    --Reg file
    signal we          : std_logic;
    signal a3_w        : std_logic_vector(2 downto 0);
    signal reg_write_w : std_logic;
    signal rd1_rd      : std_logic_vector(15 downto 0);
    signal rd2_rd      : std_logic_vector(15 downto 0);
    
    --RD Stage Pipeline
    
    signal clr_rd      : std_logic;
    signal en_rd       : std_logic;
    signal incr_pc_e   : std_logic_vector(15 downto 0);
    signal pc_e        : std_logic_vector(15 downto 0);
    signal next_pc_e   : std_logic_vector(15 downto 0);
    signal rd1_e       : std_logic_vector(15 downto 0);
    signal rd2_e       : std_logic_vector(15 downto 0);
    signal a1_e        : std_logic_vector(2 downto 0);
    signal a2_e        : std_logic_vector(2 downto 0);
    signal a3_e        : std_logic_vector(2 downto 0);
    signal imm_e       : std_logic_vector(15 downto 0);
    
    signal alu_srcA_e  : std_logic_vector(1 downto 0);
    signal alu_srcB_e  : std_logic;
    signal alu_control_e : std_logic_vector(4 downto 0);
    signal mem_write_e : std_logic;
    signal result_src_e: std_logic_vector(1 downto 0);
    signal pc_src_e    : std_logic_vector(1 downto 0);
    
    --ALU
    signal forwardAE   : std_logic_vector(1 downto 0);
    signal forwardBE   : std_logic_vector(1 downto 0);
    signal alu_a1      : std_logic_vector(15 downto 0);
    signal alu_b1      : std_logic_vector(15 downto 0);
    signal alu_out_m   : std_logic_vector(15 downto 0);
    signal alu_a       : std_logic_vector(15 downto 0);
    signal alu_b       : std_logic_vector(15 downto 0);
    signal carry_in    : std_logic;
    signal zero_in     : std_logic;
    signal carry_out   : std_logic;
    signal zero_out    : std_logic;
    signal branch      : std_logic;
    signal reg_write_e : std_logic;
    signal alu_out_e   : std_logic_vector(15 downto 0);
    
    --Execute stage Pipeline
    signal clr_e       : std_logic;
    signal en_e        : std_logic;
    signal incr_pc_m   : std_logic_vector(15 downto 0);
    signal rd2_m       : std_logic_vector(15 downto 0);
    signal rd2_m1      : std_logic_vector(15 downto 0);
    signal a3_m        : std_logic_vector(2 downto 0);
    signal reg_write_m : std_logic;
    signal mem_write_m : std_logic;
    signal result_src_m: std_logic_vector(1 downto 0);
    
    --memory
    signal dmem_out_m  : std_logic_vector(15 downto 0);
    
    --Memory STage Pipeline
    signal clr_m       : std_logic;
    signal en_m        : std_logic;
    signal dmem_out_w  : std_logic_vector(15 downto 0);
    signal incr_pc_w   : std_logic_vector(15 downto 0);
    signal result_src_w: std_logic_vector(1 downto 0);
    
    --Extra
    signal flag_sw_d : std_logic;
    signal flag_sw_rd : std_logic;
    signal flag_sw_e : std_logic;
    signal flag_sw_m : std_logic;
    signal flag_lw_d : std_logic;
    signal flag_lw_rd : std_logic;
    signal flag_lw_e : std_logic;
    signal flag_lw_m : std_logic;
    signal flag_store_e : std_logic_vector(15 downto 0);
    signal flag_store_m : std_logic_vector(15 downto 0);
    signal stallF : std_logic;
    signal stallD : std_logic;
    signal stallRD: std_logic;
    
    --Branch Predictor Signals
    signal predict_taken_f       : std_logic;                       
    signal predict_target_addr_f : std_logic_vector(15 downto 0);   
    signal bp_pc                 : std_logic_vector(15 downto 0);   
    
    signal predict_pipe     : std_logic_vector(2 downto 0);    --3 stage register to align with ex
    signal predict_taken_e  : std_logic;                      

    signal branch_true_ex      : std_logic;                   -- 1 when ex has a branch/jump
    signal mispredicted     : std_logic;                       -- 1 when prediction was wrong
    signal mispredicted_nt  : std_logic;                       -- mispredicted and not taken

    signal actual_target_addr_e  : std_logic_vector(15 downto 0);

begin

    en_f  <= not stallF;
    en_d  <= not stallD;
    en_rd <= not stallRD;
    
    bp_pc <= predict_target_addr_f when predict_taken_f = '1' else    --PC given to the mux as per BP
             incr_pc_f;

    branch_true_ex     <= '1' when pc_src_e /= "00" else 
                          '0';
    mispredicted    <= branch_true_ex and (predict_taken_e xor branch);
    mispredicted_nt <= branch_true_ex and predict_taken_e and (not branch);

    actual_target_addr_e <= rd2_e       when pc_src_e = "11" else
                            alu_out_e  when pc_src_e = "10" else
                            new_pc;

    pc_corrected <= incr_pc_e when mispredicted_nt = '1' else pc;

    -- 3 reg delay given to the fetch cycle signal to compare it with ex cycle signal
    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                predict_pipe <= "000";
            else
                predict_pipe(0) <= predict_taken_f;
                predict_pipe(1) <= predict_pipe(0);
                predict_pipe(2) <= predict_pipe(1);
            end if;
        end if;
    end process;
    predict_taken_e <= predict_pipe(2);
    

    pc_mux : mux41
        port map (
            a   => bp_pc,
            b   => new_pc,
            c   => alu_out_e,
            d   => rd2_e,
            sel => pc_src,
            y   => pc
        );

    pc_en_gated <= pc_en and (not stallF);
    -- To make sure hazard unit also can stall pc
    pc_main : program_counter
        port map (
            clk     => clk,
            rst     => rst,
            next_pc => pc_corrected,
            pc_en   => pc_en_gated,
            pc      => next_pc_f,
            incr_pc => incr_pc_f
        );

    imem : mem_inst
        port map (
            a  => next_pc_f,
            rd => instr_f
        );

    pr1 : pipeline_reg1
        port map (
            clk       => clk,
            reset     => rst,
            clr_f     => clr_f,
            en_f     => en_f,
            stall     => stall,
            instr_f   => instr_f,
            pc_f      => next_pc_f,
            incr_pc_f => incr_pc_f,
            instr_d   => instr_d,
            pc_d      => next_pc_d,
            incr_pc_d => incr_pc_d
        );

    decoder : controller
        port map (
            clk       => clk,
            rst       => rst,
            instr       => instr_d,
            A1          => a1_d,
            A2          => a2_d,
            A3          => a3_d,
            imm         => imm_d,
            pc_src      => pc_src_d,
            pc_en       => pc_en,
            stall       => stall,
            alu_srcA    => alu_srcA_d,
            alu_srcB    => alu_srcB_d,
            alu_control => alu_control_d,
            mem_write   => mem_write_d,
            result_src  => result_src_d,
            flag_lw     => flag_lw_d,
            flag_sw     => flag_sw_d
        );

    pr2 : pipeline_reg2
        port map (
            clk          => clk,
            reset        => rst,
            en_d           => en_d,
            clr_d          => clr_d,
            a1_d           => a1_d,
            a2_d           => a2_d,
            a3_d           => a3_d,
            incr_pc_d      => incr_pc_d,
            pc_d           => next_pc_d,
            imm_d          => imm_d,
            alu_srcA_d     => alu_srcA_d,
            alu_srcB_d     => alu_srcB_d,
            alu_control_d  => alu_control_d,
            mem_write_d    => mem_write_d,
            result_src_d   => result_src_d,
            pc_src_d       => pc_src_d,
            flag_lw_d      => flag_lw_d,
            flag_sw_d      => flag_sw_d,
            a1_rd          => a1_rd,
            a2_rd          => a2_rd,
            a3_rd          => a3_rd,
            incr_pc_rd     => incr_pc_rd,
            pc_rd          => next_pc_rd,
            imm_rd         => imm_rd,
            alu_srcA_rd    => alu_srcA_rd,
            alu_srcB_rd    => alu_srcB_rd,
            alu_control_rd => alu_control_rd,
            mem_write_rd   => mem_write_rd,
            result_src_rd  => result_src_rd,
            pc_src_rd      => pc_src_rd,
            flag_lw_rd     => flag_lw_rd,
            flag_sw_rd     => flag_sw_rd
        );

    rf : register_file
        port map (
            clk   => clk,
            rst   => rst,
            we    => reg_write_w,
            a3    => a3_w,
            wd    => result_out,
            pc_we => '1',            --Keeping the enable high always
            pc    => next_pc_f,
            a1    => a1_rd,
            a2    => a2_rd,
            rd1   => rd1_rd,
            rd2   => rd2_rd
        );

    pr3 : pipeline_reg3
        port map (
            clk          => clk,
            reset        => rst,
            clr_rd         => clr_rd,
            en_rd          => en_rd,
            incr_pc_rd     => incr_pc_rd,
            pc_rd          => next_pc_rd,
            rd1_rd         => rd1_rd,
            rd2_rd         => rd2_rd,
            a3_rd          => a3_rd,
            imm_rd         => imm_rd,
            a1_rd          => a1_rd,
            a2_rd          => a2_rd,
            alu_srcA_rd    => alu_srcA_rd,
            alu_srcB_rd    => alu_srcB_rd,
            alu_control_rd => alu_control_rd,
            mem_write_rd   => mem_write_rd,
            result_src_rd  => result_src_rd,
            pc_src_rd      => pc_src_rd,
            flag_lw_rd     => flag_lw_rd,
            flag_sw_rd     => flag_sw_rd,
            incr_pc_e      => incr_pc_e,
            pc_e           => next_pc_e,
            rd1_e          => rd1_e,
            rd2_e          => rd2_e,
            a3_e           => a3_e,
            imm_e          => imm_e,
            a1_e           => a1_e,
            a2_e           => a2_e,
            alu_srcA_e     => alu_srcA_e,
            alu_srcB_e     => alu_srcB_e,
            alu_control_e  => alu_control_e,
            mem_write_e    => mem_write_e,
            result_src_e   => result_src_e,
            pc_src_e       => pc_src_e,
            flag_lw_e      => flag_lw_e,
            flag_sw_e      => flag_sw_e
        );

    forward1 : mux41
        port map (
            a   => rd1_e,
            b   => alu_out_m,
            c   => result_out,
            d   => (others => '0'),
            sel => forwardAE,
            y   => alu_a1
        );

    forward2 : mux41
        port map (
            a   => rd2_e,
            b   => alu_out_m,
            c   => result_out,
            d   => (others => '0'),
            sel => forwardBE,
            y   => alu_b1
        );

    alu1 : mux41
        port map (
            a   => alu_a1,
            b   => next_pc_e,
            c   => (others => '0'),
            d   => (others => '0'),
            sel => alu_srcA_e,
            y   => alu_a
        );

    alu2 : mux21
        port map (
            a   => alu_b1,
            b   => imm_e,
            sel => alu_srcB_e,
            y   => alu_b
        );

    alu_main : alu
        port map (
            a           => alu_a,
            b           => alu_b,
            alu_control => alu_control_e,
            carry_in    => carry_in,
            zero_in     => zero_in,
            alu_out     => alu_out_e,
            carry_out   => carry_out,
            zero_out    => zero_out,
            jump        => branch,
            reg_write   => reg_write_e
        );

    ccr : flag_register
        port map (
            clk        => clk,
            rst        => rst,
            carry_in   => carry_out,
            zero_in    => zero_out,
            carry_out  => carry_in,
            zero_out   => zero_in,
            flag_load  => dmem_out_m,
            flag_store => flag_store_e,
            flag_lw    => flag_lw_m
        );

    pc_imm_2 : addr_calc
        port map (
            pc     => next_pc_e,
            imm    => imm_e,
            new_pc => new_pc
        );

    combo : pc_src_ctrl
        port map (
            branch     => branch,
            pc_src_in  => pc_src_e,
            pc_src_out => pc_src
        );

    pr4 : pipeline_reg4
        port map (
            clk        => clk,
            reset      => rst,
            clr_e        => clr_e,
            en_e         => '1',
            incr_pc_e    => incr_pc_e,
            alu_out_e    => alu_out_e,
            rd2_e        => alu_b1,
            a3_e         => a3_e,
            flag_store_e => flag_store_e,
            reg_write_e  => reg_write_e,
            mem_write_e  => mem_write_e,
            result_src_e => result_src_e,
            flag_lw_e    => flag_lw_e,
            flag_sw_e    => flag_sw_e,
            incr_pc_m    => incr_pc_m,
            alu_out_m    => alu_out_m,
            rd2_m        => rd2_m,
            a3_m         => a3_m,
            flag_store_m => flag_store_m,
            reg_write_m  => reg_write_m,
            mem_write_m  => mem_write_m,
            result_src_m => result_src_m,
            flag_lw_m    => flag_lw_m,
            flag_sw_m    => flag_sw_m
        );

    mem_wd_mux : mux21
        port map (
            a   => rd2_m,
            b   => flag_store_m,
            sel => flag_sw_m,
            y   => rd2_m1
        );

    dmem : mem_data
        port map (
            clk => clk,
            a   => alu_out_m,
            we  => mem_write_m,
            wd  => rd2_m1,
            rd  => dmem_out_m
        );

    pr5 : pipeline_reg5
        port map (
            clk        => clk,
            reset      => rst,
            clr_m        => '0',
            en_m         => '1',
            dmem_out_m   => dmem_out_m,
            alu_out_m    => alu_out_m,
            a3_m         => a3_m,
            incr_pc_m    => incr_pc_m,
            reg_write_m  => reg_write_m,
            result_src_m => result_src_m,
            dmem_out_w   => dmem_out_w,
            alu_out_w    => alu_out_w,
            a3_w         => a3_w,
            incr_pc_w    => incr_pc_w,
            reg_write_w  => reg_write_w,
            result_src_w => result_src_w
        );

    result_mux : mux41
        port map (
            a   => alu_out_w,
            b   => dmem_out_w,
            c   => incr_pc_w,
            d   => (others => '0'),
            sel => result_src_w,
            y   => result_out
        );
        
    bp : branch_predictor
        port map (
            clk                => clk,
            rst                => rst,
            pc_f               => next_pc_f,      
            predict_taken      => predict_taken_f,
            predict_target_addr  => predict_target_addr_f,
            branch_ex          => branch_true_ex,   
            actual_taken       => branch,           
            actual_target_addr   => actual_target_addr_e,  
            branch_pc_ex        => next_pc_e        
        );

    hu : hazard_unit
        port map (
            a1_rd        => a1_rd,
            a2_rd        => a2_rd,
            a1_e         => a1_e,
            a2_e         => a2_e,
            a3_e         => a3_e,
            result_src_e => result_src_e,
            mispredicted  => mispredicted,    --Used instead of taking direct branch, since branch predictor was included
            a3_m         => a3_m,
            reg_write_m  => reg_write_m,
            a3_w         => a3_w,
            reg_write_w  => reg_write_w,
            ForwardAE    => forwardAE,
            ForwardBE    => forwardBE,
            stallF       => stallF,
            stallD       => stallD,
            stallRD      => stallRD,
            flushF       => clr_f,
            flushD       => clr_d,
            flushRD      => clr_rd,
            flushE       => clr_e
        );

end architecture iitb_risc;




--library ieee;
--use ieee.std_logic_1164.all;

--entity mux21 is
--    port (
--        a   : in std_logic_vector(15 downto 0);
--        b   : in std_logic_vector(15 downto 0);
--        sel : in std_logic;
--        y   : out std_logic_vector(15 downto 0)
--    );
--end entity mux21;

--architecture mux21 of mux21 is
--begin
--    y <= b when sel = '1' else a;
--end architecture mux21;


--library ieee;
--use ieee.std_logic_1164.all;

--entity mux41 is
--    port (
--        a   : in std_logic_vector(15 downto 0);
--        b   : in std_logic_vector(15 downto 0);
--        c   : in std_logic_vector(15 downto 0);
--        d   : in std_logic_vector(15 downto 0);
--        sel : in std_logic_vector(1 downto 0);
--        y   : out std_logic_vector(15 downto 0)
--    );
--end entity mux41;

--architecture mux41 of mux41 is
--begin
--    process(a, b, c, d, sel)
--    begin
--        case sel is
--            when "00"   => y <= a;
--            when "01"   => y <= b;
--            when "10"   => y <= c;
--            when "11"   => y <= d;
--            when others => y <= (others => '0');
--        end case;
--    end process;
--end architecture mux41;


--library ieee;
--use ieee.std_logic_1164.all;

--entity riscv_top is
--    port (
--        clk : in std_logic;
--        rst : in std_logic
--    );
--end entity riscv_top;

--architecture iitb_risc of riscv_top is

--    component mux41
--        port (
--            a   : in  std_logic_vector(15 downto 0);
--            b   : in  std_logic_vector(15 downto 0);
--            c   : in  std_logic_vector(15 downto 0);
--            d   : in  std_logic_vector(15 downto 0);
--            sel : in  std_logic_vector(1 downto 0);
--            y   : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component mux21
--        port (
--            a   : in  std_logic_vector(15 downto 0);
--            b   : in  std_logic_vector(15 downto 0);
--            sel : in  std_logic;
--            y   : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component program_counter
--        port (
--            clk     : in  std_logic;
--            rst     : in  std_logic;
--            next_pc : in  std_logic_vector(15 downto 0);
--            pc_en   : in  std_logic;
--            pc      : out std_logic_vector(15 downto 0);
--            incr_pc : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component mem_inst
--        port (
--            a  : in  std_logic_vector(15 downto 0);
--            rd : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component pipeline_reg1
--        port (
--            clk       : in  std_logic;
--            reset     : in  std_logic;
--            clr_f     : in  std_logic;
--            en_f      : in  std_logic;
--            instr_f   : in  std_logic_vector(15 downto 0);
--            pc_f      : in  std_logic_vector(15 downto 0);
--            incr_pc_f : in  std_logic_vector(15 downto 0);
--            stall     : in  std_logic;
--            instr_d   : out std_logic_vector(15 downto 0);
--            pc_d      : out std_logic_vector(15 downto 0);
--            incr_pc_d : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component controller
--        port (
--            clk         : in  std_logic;
--            rst         : in  std_logic;
--            instr       : in  std_logic_vector(15 downto 0);
--            A1          : out std_logic_vector(2 downto 0);
--            A2          : out std_logic_vector(2 downto 0);
--            A3          : out std_logic_vector(2 downto 0);
--            imm         : out std_logic_vector(15 downto 0);
--            pc_src      : out std_logic_vector(1 downto 0);
--            pc_en       : out std_logic;
--            stall       : out std_logic;
--            alu_srcA    : out std_logic_vector(1 downto 0);
--            alu_srcB    : out std_logic;
--            alu_control : out std_logic_vector(4 downto 0);
--            mem_write   : out std_logic;
--            result_src  : out std_logic_vector(1 downto 0);
--            flag_lw     : out std_logic;
--            flag_sw     : out std_logic
--        );
--    end component;

--    component pipeline_reg2
--        port (
--            clk            : in  std_logic;
--            reset          : in  std_logic;
--            en_d           : in  std_logic;
--            clr_d          : in  std_logic;
--            a1_d           : in  std_logic_vector(2 downto 0);
--            a2_d           : in  std_logic_vector(2 downto 0);
--            a3_d           : in  std_logic_vector(2 downto 0);
--            incr_pc_d      : in  std_logic_vector(15 downto 0);
--            pc_d           : in  std_logic_vector(15 downto 0);
--            imm_d          : in  std_logic_vector(15 downto 0);
--            alu_srcA_d     : in  std_logic_vector(1 downto 0);
--            alu_srcB_d     : in  std_logic;
--            alu_control_d  : in  std_logic_vector(4 downto 0);
--            mem_write_d    : in  std_logic;
--            result_src_d   : in  std_logic_vector(1 downto 0);
--            pc_src_d       : in  std_logic_vector(1 downto 0);
--            flag_lw_d      : in  std_logic;
--            flag_sw_d      : in  std_logic;
--            a1_rd          : out std_logic_vector(2 downto 0);
--            a2_rd          : out std_logic_vector(2 downto 0);
--            a3_rd          : out std_logic_vector(2 downto 0);
--            incr_pc_rd     : out std_logic_vector(15 downto 0);
--            pc_rd          : out std_logic_vector(15 downto 0);
--            imm_rd         : out std_logic_vector(15 downto 0);
--            alu_srcA_rd    : out std_logic_vector(1 downto 0);
--            alu_srcB_rd    : out std_logic;
--            alu_control_rd : out std_logic_vector(4 downto 0);
--            mem_write_rd   : out std_logic;
--            result_src_rd  : out std_logic_vector(1 downto 0);
--            pc_src_rd      : out std_logic_vector(1 downto 0);
--            flag_lw_rd     : out std_logic;
--            flag_sw_rd     : out std_logic
--        );
--    end component;

--    component register_file
--        port (
--            clk   : in  std_logic;
--            rst   : in  std_logic;
--            we    : in  std_logic;
--            a3    : in  std_logic_vector(2 downto 0);
--            wd    : in  std_logic_vector(15 downto 0);
--            pc_we : in  std_logic;
--            pc    : in  std_logic_vector(15 downto 0);
--            a1    : in  std_logic_vector(2 downto 0);
--            a2    : in  std_logic_vector(2 downto 0);
--            rd1   : out std_logic_vector(15 downto 0);
--            rd2   : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component pipeline_reg3
--        port (
--            clk            : in  std_logic;
--            reset          : in  std_logic;
--            clr_rd         : in  std_logic;
--            en_rd          : in  std_logic;
--            incr_pc_rd     : in  std_logic_vector(15 downto 0);
--            pc_rd          : in  std_logic_vector(15 downto 0);
--            rd1_rd         : in  std_logic_vector(15 downto 0);
--            rd2_rd         : in  std_logic_vector(15 downto 0);
--            a1_rd          : in  std_logic_vector(2 downto 0);
--            a2_rd          : in  std_logic_vector(2 downto 0);
--            a3_rd          : in  std_logic_vector(2 downto 0);
--            imm_rd         : in  std_logic_vector(15 downto 0);
--            pc_src_rd      : in  std_logic_vector(1 downto 0);
--            alu_srcA_rd    : in  std_logic_vector(1 downto 0);
--            alu_srcB_rd    : in  std_logic;
--            alu_control_rd : in  std_logic_vector(4 downto 0);
--            mem_write_rd   : in  std_logic;
--            result_src_rd  : in  std_logic_vector(1 downto 0);
--            flag_lw_rd     : in  std_logic;
--            flag_sw_rd     : in  std_logic;
--            incr_pc_e      : out std_logic_vector(15 downto 0);
--            pc_e           : out std_logic_vector(15 downto 0);
--            rd1_e          : out std_logic_vector(15 downto 0);
--            rd2_e          : out std_logic_vector(15 downto 0);
--            a1_e           : out std_logic_vector(2 downto 0);
--            a2_e           : out std_logic_vector(2 downto 0);
--            a3_e           : out std_logic_vector(2 downto 0);
--            imm_e          : out std_logic_vector(15 downto 0);
--            pc_src_e       : out std_logic_vector(1 downto 0);
--            alu_srcA_e     : out std_logic_vector(1 downto 0);
--            alu_srcB_e     : out std_logic;
--            alu_control_e  : out std_logic_vector(4 downto 0);
--            mem_write_e    : out std_logic;
--            result_src_e   : out std_logic_vector(1 downto 0);
--            flag_lw_e      : out std_logic;
--            flag_sw_e      : out std_logic
--        );
--    end component;

--    component alu
--        port (
--            a           : in  std_logic_vector(15 downto 0);
--            b           : in  std_logic_vector(15 downto 0);
--            alu_control : in  std_logic_vector(4 downto 0);
--            carry_in    : in  std_logic;
--            zero_in     : in  std_logic;
--            alu_out     : out std_logic_vector(15 downto 0);
--            carry_out   : out std_logic;
--            zero_out    : out std_logic;
--            jump        : out std_logic;
--            reg_write   : out std_logic
--        );
--    end component;

--    component flag_register
--        port (
--            clk        : in  std_logic;
--            rst        : in  std_logic;
--            carry_in   : in  std_logic;
--            zero_in    : in  std_logic;
--            carry_out  : out std_logic;
--            zero_out   : out std_logic;
--            flag_load  : in  std_logic_vector(15 downto 0);
--            flag_store : out std_logic_vector(15 downto 0);
--            flag_lw    : in  std_logic
--        );
--    end component;

--    component addr_calc
--        port (
--            pc     : in  std_logic_vector(15 downto 0);
--            imm    : in  std_logic_vector(15 downto 0);
--            new_pc : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component pc_src_ctrl
--        port (
--            branch     : in  std_logic;
--            pc_src_in  : in  std_logic_vector(1 downto 0);
--            pc_src_out : out std_logic_vector(1 downto 0)
--        );
--    end component;

--    component pipeline_reg4
--        port (
--            clk          : in  std_logic;
--            reset        : in  std_logic;
--            clr_e        : in  std_logic;
--            en_e         : in  std_logic;
--            incr_pc_e    : in  std_logic_vector(15 downto 0);
--            alu_out_e    : in  std_logic_vector(15 downto 0);
--            rd2_e        : in  std_logic_vector(15 downto 0);
--            a3_e         : in  std_logic_vector(2 downto 0);
--            flag_store_e : in  std_logic_vector(15 downto 0);
--            reg_write_e  : in  std_logic;
--            mem_write_e  : in  std_logic;
--            result_src_e : in  std_logic_vector(1 downto 0);
--            flag_lw_e    : in  std_logic;
--            flag_sw_e    : in  std_logic;
--            incr_pc_m    : out std_logic_vector(15 downto 0);
--            alu_out_m    : out std_logic_vector(15 downto 0);
--            rd2_m        : out std_logic_vector(15 downto 0);
--            a3_m         : out std_logic_vector(2 downto 0);
--            flag_store_m : out std_logic_vector(15 downto 0);
--            reg_write_m  : out std_logic;
--            mem_write_m  : out std_logic;
--            result_src_m : out std_logic_vector(1 downto 0);
--            flag_lw_m    : out std_logic;
--            flag_sw_m    : out std_logic
--        );
--    end component;

--    component mem_data
--        port (
--            clk : in  std_logic;
--            a   : in  std_logic_vector(15 downto 0);
--            we  : in  std_logic;
--            wd  : in  std_logic_vector(15 downto 0);
--            rd  : out std_logic_vector(15 downto 0)
--        );
--    end component;

--    component pipeline_reg5
--        port (
--            clk          : in  std_logic;
--            reset        : in  std_logic;
--            clr_m        : in  std_logic;
--            en_m         : in  std_logic;
--            dmem_out_m   : in  std_logic_vector(15 downto 0);
--            alu_out_m    : in  std_logic_vector(15 downto 0);
--            a3_m         : in  std_logic_vector(2 downto 0);
--            incr_pc_m    : in  std_logic_vector(15 downto 0);
--            reg_write_m  : in  std_logic;
--            result_src_m : in  std_logic_vector(1 downto 0);
--            dmem_out_w   : out std_logic_vector(15 downto 0);
--            alu_out_w    : out std_logic_vector(15 downto 0);
--            a3_w         : out std_logic_vector(2 downto 0);
--            incr_pc_w    : out std_logic_vector(15 downto 0);
--            reg_write_w  : out std_logic;
--            result_src_w : out std_logic_vector(1 downto 0)
--        );
--    end component;

--    component hazard_unit
--        port (
--            a1_rd        : in  std_logic_vector(2 downto 0);
--            a2_rd        : in  std_logic_vector(2 downto 0);
--            a1_e         : in  std_logic_vector(2 downto 0);
--            a2_e         : in  std_logic_vector(2 downto 0);
--            a3_e         : in  std_logic_vector(2 downto 0);
--            result_src_e : in  std_logic_vector(1 downto 0);
--            mispredicted : in  std_logic;
--            a3_m         : in  std_logic_vector(2 downto 0);
--            reg_write_m  : in  std_logic;
--            a3_w         : in  std_logic_vector(2 downto 0);
--            reg_write_w  : in  std_logic;
--            ForwardAE    : out std_logic_vector(1 downto 0);
--            ForwardBE    : out std_logic_vector(1 downto 0);
--            stallF       : out std_logic;
--            stallD       : out std_logic;
--            stallRD      : out std_logic;
--            flushF       : out std_logic;
--            flushD       : out std_logic;
--            flushRD      : out std_logic;
--            flushE       : out std_logic
--        );
--    end component;

--    -- NEW: Branch Predictor component
--    component branch_predictor
--        port (
--            clk             : in  std_logic;
--            rst             : in  std_logic;
--            pc_f            : in  std_logic_vector(15 downto 0);
--            predict_taken   : out std_logic;
--            predict_target  : out std_logic_vector(15 downto 0);
--            branch_resolved : in  std_logic;
--            actual_taken    : in  std_logic;
--            actual_target   : in  std_logic_vector(15 downto 0);
--            branch_pc_e     : in  std_logic_vector(15 downto 0)
--        );
--    end component;

--    -- PC signals
--    signal incr_pc_f    : std_logic_vector(15 downto 0);
--    signal new_pc       : std_logic_vector(15 downto 0);
--    signal result_out   : std_logic_vector(15 downto 0);
--    signal alu_out_w    : std_logic_vector(15 downto 0);
--    signal pc_src       : std_logic_vector(1 downto 0);
--    signal pc           : std_logic_vector(15 downto 0);   -- pc_mux output
--    signal pc_corrected : std_logic_vector(15 downto 0);   -- after misprediction correction
--    signal next_pc_f    : std_logic_vector(15 downto 0);
--    signal pc_en        : std_logic;
--    signal stall        : std_logic;

--    -- Fetch stage
--    signal instr_f      : std_logic_vector(15 downto 0);
--    signal clr_f        : std_logic;
--    signal en_f         : std_logic;
--    signal instr_d      : std_logic_vector(15 downto 0);
--    signal next_pc_d    : std_logic_vector(15 downto 0);
--    signal incr_pc_d    : std_logic_vector(15 downto 0);

--    -- Controller outputs
--    signal a1_d         : std_logic_vector(2 downto 0);
--    signal a2_d         : std_logic_vector(2 downto 0);
--    signal a3_d         : std_logic_vector(2 downto 0);
--    signal imm_d        : std_logic_vector(15 downto 0);
--    signal pc_src_d     : std_logic_vector(1 downto 0);
--    signal pc_en_d      : std_logic;
--    signal stall_d      : std_logic;
--    signal alu_srcA_d   : std_logic_vector(1 downto 0);
--    signal alu_srcB_d   : std_logic;
--    signal alu_control_d: std_logic_vector(4 downto 0);
--    signal mem_write_d  : std_logic;
--    signal result_src_d : std_logic_vector(1 downto 0);

--    -- Decode stage
--    signal en_d         : std_logic;
--    signal clr_d        : std_logic;
--    signal a1_rd        : std_logic_vector(2 downto 0);
--    signal a2_rd        : std_logic_vector(2 downto 0);
--    signal a3_rd        : std_logic_vector(2 downto 0);
--    signal incr_pc_rd   : std_logic_vector(15 downto 0);
--    signal next_pc_rd   : std_logic_vector(15 downto 0);
--    signal imm_rd       : std_logic_vector(15 downto 0);
--    signal alu_srcA_rd  : std_logic_vector(1 downto 0);
--    signal alu_srcB_rd  : std_logic;
--    signal alu_control_rd : std_logic_vector(4 downto 0);
--    signal mem_write_rd : std_logic;
--    signal result_src_rd: std_logic_vector(1 downto 0);
--    signal pc_src_rd    : std_logic_vector(1 downto 0);

--    -- Register file
--    signal we           : std_logic;
--    signal a3_w         : std_logic_vector(2 downto 0);
--    signal reg_write_w  : std_logic;
--    signal rd1_rd       : std_logic_vector(15 downto 0);
--    signal rd2_rd       : std_logic_vector(15 downto 0);

--    -- RD stage
--    signal clr_rd       : std_logic;
--    signal en_rd        : std_logic;
--    signal incr_pc_e    : std_logic_vector(15 downto 0);
--    signal next_pc_e    : std_logic_vector(15 downto 0);
--    signal rd1_e        : std_logic_vector(15 downto 0);
--    signal rd2_e        : std_logic_vector(15 downto 0);
--    signal a1_e         : std_logic_vector(2 downto 0);
--    signal a2_e         : std_logic_vector(2 downto 0);
--    signal a3_e         : std_logic_vector(2 downto 0);
--    signal imm_e        : std_logic_vector(15 downto 0);
--    signal alu_srcA_e   : std_logic_vector(1 downto 0);
--    signal alu_srcB_e   : std_logic;
--    signal alu_control_e: std_logic_vector(4 downto 0);
--    signal mem_write_e  : std_logic;
--    signal result_src_e : std_logic_vector(1 downto 0);
--    signal pc_src_e     : std_logic_vector(1 downto 0);

--    -- ALU
--    signal forwardAE    : std_logic_vector(1 downto 0);
--    signal forwardBE    : std_logic_vector(1 downto 0);
--    signal alu_a1       : std_logic_vector(15 downto 0);
--    signal alu_b1       : std_logic_vector(15 downto 0);
--    signal alu_out_m    : std_logic_vector(15 downto 0);
--    signal alu_a        : std_logic_vector(15 downto 0);
--    signal alu_b        : std_logic_vector(15 downto 0);
--    signal carry_in     : std_logic;
--    signal zero_in      : std_logic;
--    signal carry_out    : std_logic;
--    signal zero_out     : std_logic;
--    signal branch       : std_logic;
--    signal reg_write_e  : std_logic;
--    signal alu_out_e    : std_logic_vector(15 downto 0);

--    -- Execute stage pipeline
--    signal clr_e        : std_logic;
--    signal incr_pc_m    : std_logic_vector(15 downto 0);
--    signal rd2_m        : std_logic_vector(15 downto 0);
--    signal rd2_m1       : std_logic_vector(15 downto 0);
--    signal a3_m         : std_logic_vector(2 downto 0);
--    signal reg_write_m  : std_logic;
--    signal mem_write_m  : std_logic;
--    signal result_src_m : std_logic_vector(1 downto 0);

--    -- Memory
--    signal dmem_out_m   : std_logic_vector(15 downto 0);

--    -- Memory stage pipeline
--    signal dmem_out_w   : std_logic_vector(15 downto 0);
--    signal incr_pc_w    : std_logic_vector(15 downto 0);
--    signal result_src_w : std_logic_vector(1 downto 0);

--    -- Flags
--    signal flag_sw_d    : std_logic;
--    signal flag_sw_rd   : std_logic;
--    signal flag_sw_e    : std_logic;
--    signal flag_sw_m    : std_logic;
--    signal flag_lw_d    : std_logic;
--    signal flag_lw_rd   : std_logic;
--    signal flag_lw_e    : std_logic;
--    signal flag_lw_m    : std_logic;
--    signal flag_store_e : std_logic_vector(15 downto 0);
--    signal flag_store_m : std_logic_vector(15 downto 0);

--    -- Hazard
--    signal stallF       : std_logic;
--    signal stallD       : std_logic;
--    signal stallRD      : std_logic;

--    -- =========================================================
--    -- NEW: Branch Predictor signals
--    -- =========================================================
--    signal predict_taken_f  : std_logic;                       -- prediction for current fetch PC
--    signal predict_target_f : std_logic_vector(15 downto 0);   -- BTB target for current fetch PC
--    signal bp_pc            : std_logic_vector(15 downto 0);   -- PC input after prediction mux

--    -- predict_taken pipelined through 3 stages to align with EX
--    signal predict_pipe     : std_logic_vector(2 downto 0);
--    signal predict_taken_e  : std_logic;                       -- prediction aligned with EX stage

--    -- Misprediction detection
--    signal is_branch_e      : std_logic;                       -- '1' when EX has a branch/jump
--    signal mispredicted     : std_logic;                       -- '1' when prediction was wrong
--    signal mispredicted_nt  : std_logic;                       -- mispredicted AND not taken

--    -- Actual branch target selected based on pc_src_e
--    signal actual_target_e  : std_logic_vector(15 downto 0);

--begin

--    en_f  <= not stallF;
--    en_d  <= not stallD;
--    en_rd <= not stallRD;

--    -- =========================================================
--    -- Branch Prediction: fetch-stage PC redirect
--    -- If predicted taken, use BTB target; otherwise use PC+2
--    -- =========================================================
--    bp_pc <= predict_target_f when predict_taken_f = '1' else incr_pc_f;

--    -- =========================================================
--    -- Misprediction detection (in EX stage)
--    -- is_branch_e: instruction in EX is a branch or jump
--    -- mispredicted: prediction outcome differs from actual outcome
--    -- mispredicted_nt: was taken prediction but branch not taken
--    -- =========================================================
--    is_branch_e     <= '1' when pc_src_e /= "00" else '0';
--    mispredicted    <= is_branch_e and (predict_taken_e xor branch);
--    mispredicted_nt <= is_branch_e and predict_taken_e and (not branch);

--    -- =========================================================
--    -- Actual target mux: select correct target based on jump type
--    -- Used to update the BTB with the right address
--    -- =========================================================
--    actual_target_e <= rd2_e      when pc_src_e = "11" else
--                       result_out  when pc_src_e = "10" else
--                       new_pc;

--    -- =========================================================
--    -- Misprediction correction for "predicted taken, not taken"
--    -- In this case pc_src stays "00" so the normal mux would
--    -- select bp_pc (which points to wrong target).
--    -- Override with incr_pc_e (address after the branch).
--    -- =========================================================
--    pc_corrected <= incr_pc_e when mispredicted_nt = '1' else pc;

--    -- =========================================================
--    -- Pipeline the prediction flag through 3 stages to EX
--    -- =========================================================
--    process(clk)
--    begin
--        if rising_edge(clk) then
--            if rst = '1' then
--                predict_pipe <= "000";
--            else
--                predict_pipe(0) <= predict_taken_f;
--                predict_pipe(1) <= predict_pipe(0);
--                predict_pipe(2) <= predict_pipe(1);
--            end if;
--        end if;
--    end process;
--    predict_taken_e <= predict_pipe(2);

--    -- PC mux: "00"=bp_pc(sequential or predicted), "01"=branch target,
--    --         "10"=JRI target, "11"=JLR target
--    pc_mux : mux41
--        port map (
--            a   => bp_pc,        -- was incr_pc_f; now includes prediction redirect
--            b   => new_pc,
--            c   => result_out,
--            d   => rd2_e,
--            sel => pc_src,
--            y   => pc
--        );

--    pc_main : program_counter
--        port map (
--            clk     => clk,
--            rst     => rst,
--            next_pc => pc_corrected,   -- was 'pc'; now has misprediction correction layer
--            pc_en   => pc_en,
--            pc      => next_pc_f,
--            incr_pc => incr_pc_f
--        );

--    imem : mem_inst
--        port map (
--            a  => next_pc_f,
--            rd => instr_f
--        );

--    pr1 : pipeline_reg1
--        port map (
--            clk       => clk,
--            reset     => rst,
--            clr_f     => clr_f,
--            en_f      => en_f,
--            stall     => stall,
--            instr_f   => instr_f,
--            pc_f      => next_pc_f,
--            incr_pc_f => incr_pc_f,
--            instr_d   => instr_d,
--            pc_d      => next_pc_d,
--            incr_pc_d => incr_pc_d
--        );

--    decoder : controller
--        port map (
--            clk         => clk,
--            rst         => rst,
--            instr       => instr_d,
--            A1          => a1_d,
--            A2          => a2_d,
--            A3          => a3_d,
--            imm         => imm_d,
--            pc_src      => pc_src_d,
--            pc_en       => pc_en,
--            stall       => stall,
--            alu_srcA    => alu_srcA_d,
--            alu_srcB    => alu_srcB_d,
--            alu_control => alu_control_d,
--            mem_write   => mem_write_d,
--            result_src  => result_src_d,
--            flag_lw     => flag_lw_d,
--            flag_sw     => flag_sw_d
--        );

--    pr2 : pipeline_reg2
--        port map (
--            clk            => clk,
--            reset          => rst,
--            en_d           => en_d,
--            clr_d          => clr_d,
--            a1_d           => a1_d,
--            a2_d           => a2_d,
--            a3_d           => a3_d,
--            incr_pc_d      => incr_pc_d,
--            pc_d           => next_pc_d,
--            imm_d          => imm_d,
--            alu_srcA_d     => alu_srcA_d,
--            alu_srcB_d     => alu_srcB_d,
--            alu_control_d  => alu_control_d,
--            mem_write_d    => mem_write_d,
--            result_src_d   => result_src_d,
--            pc_src_d       => pc_src_d,
--            flag_lw_d      => flag_lw_d,
--            flag_sw_d      => flag_sw_d,
--            a1_rd          => a1_rd,
--            a2_rd          => a2_rd,
--            a3_rd          => a3_rd,
--            incr_pc_rd     => incr_pc_rd,
--            pc_rd          => next_pc_rd,
--            imm_rd         => imm_rd,
--            alu_srcA_rd    => alu_srcA_rd,
--            alu_srcB_rd    => alu_srcB_rd,
--            alu_control_rd => alu_control_rd,
--            mem_write_rd   => mem_write_rd,
--            result_src_rd  => result_src_rd,
--            pc_src_rd      => pc_src_rd,
--            flag_lw_rd     => flag_lw_rd,
--            flag_sw_rd     => flag_sw_rd
--        );

--    rf : register_file
--        port map (
--            clk   => clk,
--            rst   => rst,
--            we    => reg_write_w,
--            a3    => a3_w,
--            wd    => result_out,
--            pc_we => '1',
--            pc    => next_pc_f,
--            a1    => a1_rd,
--            a2    => a2_rd,
--            rd1   => rd1_rd,
--            rd2   => rd2_rd
--        );

--    pr3 : pipeline_reg3
--        port map (
--            clk            => clk,
--            reset          => rst,
--            clr_rd         => clr_rd,
--            en_rd          => en_rd,
--            incr_pc_rd     => incr_pc_rd,
--            pc_rd          => next_pc_rd,
--            rd1_rd         => rd1_rd,
--            rd2_rd         => rd2_rd,
--            a3_rd          => a3_rd,
--            imm_rd         => imm_rd,
--            a1_rd          => a1_rd,
--            a2_rd          => a2_rd,
--            alu_srcA_rd    => alu_srcA_rd,
--            alu_srcB_rd    => alu_srcB_rd,
--            alu_control_rd => alu_control_rd,
--            mem_write_rd   => mem_write_rd,
--            result_src_rd  => result_src_rd,
--            pc_src_rd      => pc_src_rd,
--            flag_lw_rd     => flag_lw_rd,
--            flag_sw_rd     => flag_sw_rd,
--            incr_pc_e      => incr_pc_e,
--            pc_e           => next_pc_e,
--            rd1_e          => rd1_e,
--            rd2_e          => rd2_e,
--            a3_e           => a3_e,
--            imm_e          => imm_e,
--            a1_e           => a1_e,
--            a2_e           => a2_e,
--            alu_srcA_e     => alu_srcA_e,
--            alu_srcB_e     => alu_srcB_e,
--            alu_control_e  => alu_control_e,
--            mem_write_e    => mem_write_e,
--            result_src_e   => result_src_e,
--            pc_src_e       => pc_src_e,
--            flag_lw_e      => flag_lw_e,
--            flag_sw_e      => flag_sw_e
--        );

--    forward1 : mux41
--        port map (
--            a   => rd1_e,
--            b   => alu_out_m,
--            c   => result_out,
--            d   => (others => '0'),
--            sel => forwardAE,
--            y   => alu_a1
--        );

--    forward2 : mux41
--        port map (
--            a   => rd2_e,
--            b   => alu_out_m,
--            c   => result_out,
--            d   => (others => '0'),
--            sel => forwardBE,
--            y   => alu_b1
--        );

--    alu1 : mux41
--        port map (
--            a   => alu_a1,
--            b   => next_pc_e,
--            c   => (others => '0'),
--            d   => (others => '0'),
--            sel => alu_srcA_e,
--            y   => alu_a
--        );

--    alu2 : mux21
--        port map (
--            a   => alu_b1,
--            b   => imm_e,
--            sel => alu_srcB_e,
--            y   => alu_b
--        );

--    alu_main : alu
--        port map (
--            a           => alu_a,
--            b           => alu_b,
--            alu_control => alu_control_e,
--            carry_in    => carry_in,
--            zero_in     => zero_in,
--            alu_out     => alu_out_e,
--            carry_out   => carry_out,
--            zero_out    => zero_out,
--            jump        => branch,
--            reg_write   => reg_write_e
--        );

--    ccr : flag_register
--        port map (
--            clk        => clk,
--            rst        => rst,
--            carry_in   => carry_out,
--            zero_in    => zero_out,
--            carry_out  => carry_in,
--            zero_out   => zero_in,
--            flag_load  => dmem_out_m,
--            flag_store => flag_store_e,
--            flag_lw    => flag_lw_m
--        );

--    pc_imm_2 : addr_calc
--        port map (
--            pc     => next_pc_e,
--            imm    => imm_e,
--            new_pc => new_pc
--        );

--    combo : pc_src_ctrl
--        port map (
--            branch     => branch,
--            pc_src_in  => pc_src_e,
--            pc_src_out => pc_src
--        );

--    pr4 : pipeline_reg4
--        port map (
--            clk          => clk,
--            reset        => rst,
--            clr_e        => clr_e,
--            en_e         => '1',
--            incr_pc_e    => incr_pc_e,
--            alu_out_e    => alu_out_e,
--            rd2_e        => rd2_e,
--            a3_e         => a3_e,
--            flag_store_e => flag_store_e,
--            reg_write_e  => reg_write_e,
--            mem_write_e  => mem_write_e,
--            result_src_e => result_src_e,
--            flag_lw_e    => flag_lw_e,
--            flag_sw_e    => flag_sw_e,
--            incr_pc_m    => incr_pc_m,
--            alu_out_m    => alu_out_m,
--            rd2_m        => rd2_m,
--            a3_m         => a3_m,
--            flag_store_m => flag_store_m,
--            reg_write_m  => reg_write_m,
--            mem_write_m  => mem_write_m,
--            result_src_m => result_src_m,
--            flag_lw_m    => flag_lw_m,
--            flag_sw_m    => flag_sw_m
--        );

--    mem_wd_mux : mux21
--        port map (
--            a   => rd2_m,
--            b   => flag_store_m,
--            sel => flag_sw_m,
--            y   => rd2_m1
--        );

--    dmem : mem_data
--        port map (
--            clk => clk,
--            a   => alu_out_m,
--            we  => mem_write_m,
--            wd  => rd2_m1,
--            rd  => dmem_out_m
--        );

--    pr5 : pipeline_reg5
--        port map (
--            clk          => clk,
--            reset        => rst,
--            clr_m        => '0',
--            en_m         => '1',
--            dmem_out_m   => dmem_out_m,
--            alu_out_m    => alu_out_m,
--            a3_m         => a3_m,
--            incr_pc_m    => incr_pc_m,
--            reg_write_m  => reg_write_m,
--            result_src_m => result_src_m,
--            dmem_out_w   => dmem_out_w,
--            alu_out_w    => alu_out_w,
--            a3_w         => a3_w,
--            incr_pc_w    => incr_pc_w,
--            reg_write_w  => reg_write_w,
--            result_src_w => result_src_w
--        );

--    result_mux : mux41
--        port map (
--            a   => alu_out_w,
--            b   => dmem_out_w,
--            c   => incr_pc_w,
--            d   => (others => '0'),
--            sel => result_src_w,
--            y   => result_out
--        );

--    -- Branch Predictor instance
--    bp : branch_predictor
--        port map (
--            clk             => clk,
--            rst             => rst,
--            pc_f            => next_pc_f,       -- current fetch PC for lookup
--            predict_taken   => predict_taken_f,
--            predict_target  => predict_target_f,
--            branch_resolved => is_branch_e,     -- '1' when branch/jump is in EX
--            actual_taken    => branch,           -- ALU jump output
--            actual_target   => actual_target_e,  -- computed target (new_pc / rd2_e / result_out)
--            branch_pc_e     => next_pc_e        -- PC of branch instruction in EX
--        );

--    hu : hazard_unit
--        port map (
--            a1_rd        => a1_rd,
--            a2_rd        => a2_rd,
--            a1_e         => a1_e,
--            a2_e         => a2_e,
--            a3_e         => a3_e,
--            result_src_e => result_src_e,
--            mispredicted => mispredicted,        -- was 'branch'; now only flush on wrong prediction
--            a3_m         => a3_m,
--            reg_write_m  => reg_write_m,
--            a3_w         => a3_w,
--            reg_write_w  => reg_write_w,
--            ForwardAE    => forwardAE,
--            ForwardBE    => forwardBE,
--            stallF       => stallF,
--            stallD       => stallD,
--            stallRD      => stallRD,
--            flushF       => clr_f,
--            flushD       => clr_d,
--            flushRD      => clr_rd,
--            flushE       => clr_e
--        );

--end architecture iitb_risc;
