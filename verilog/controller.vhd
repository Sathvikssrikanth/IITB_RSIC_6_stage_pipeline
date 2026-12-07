library ieee;
use ieee.std_logic_1164.all;

entity controller is
    port (
        clk         : in  std_logic;
        rst         : in  std_logic;
        instr       : in  std_logic_vector(15 downto 0);
        A1          : out std_logic_vector(2 downto 0);
        A2          : out std_logic_vector(2 downto 0);
        A3          : out std_logic_vector(2 downto 0);
        imm         : out std_logic_vector(15 downto 0);
        pc_src      : out std_logic_vector(1 downto 0);
        pc_en       : out std_logic;
        stall       : out std_logic;
        alu_srcA    : out std_logic_vector(1 downto 0);
        alu_srcB    : out std_logic;
        alu_control : out std_logic_vector(4 downto 0);
        mem_write   : out std_logic;
        result_src  : out std_logic_vector(1 downto 0);
        flag_lw     : out std_logic;
        flag_sw     : out std_logic
    );
end entity controller;

architecture control_top of controller is

    signal A1_1          : std_logic_vector(2 downto 0);
    signal A2_1          : std_logic_vector(2 downto 0);
    signal A3_1          : std_logic_vector(2 downto 0);
    signal imm_1         : std_logic_vector(15 downto 0);
    signal pc_src_1      : std_logic_vector(1 downto 0);
    signal pc_en_1       : std_logic;
    signal stall_1       : std_logic;
    signal alu_srcA_1    : std_logic_vector(1 downto 0);
    signal alu_srcB_1    : std_logic;
    signal alu_control_1 : std_logic_vector(4 downto 0);
    signal mem_write_1   : std_logic;
    signal result_src_1  : std_logic_vector(1 downto 0);

begin

    d1 : entity work.decoder
        port map (
            instr       => instr,
            A1          => A1_1,
            A2          => A2_1,
            A3          => A3_1,
            imm         => imm_1,
            pc_src      => pc_src_1,
            pc_en       => pc_en_1,
            stall       => stall_1,
            alu_srcA    => alu_srcA_1,
            alu_srcB    => alu_srcB_1,
            alu_control => alu_control_1,
            mem_write   => mem_write_1,
            result_src  => result_src_1
        );

    d2 : entity work.decoder_extend
        port map (
            clk           => clk,
            rst           => rst,
            instr         => instr,
            A1_1          => A1_1,
            A2_1          => A2_1,
            A3_1          => A3_1,
            imm_1         => imm_1,
            pc_src_1      => pc_src_1,
            pc_en_1       => pc_en_1,
            stall_1       => stall_1,
            alu_srcA_1    => alu_srcA_1,
            alu_srcB_1    => alu_srcB_1,
            alu_control_1 => alu_control_1,
            mem_write_1   => mem_write_1,
            result_src_1  => result_src_1,
            A1            => A1,
            A2            => A2,
            A3            => A3,
            imm           => imm,
            pc_src        => pc_src,
            pc_en         => pc_en,
            stall         => stall,
            alu_srcA      => alu_srcA,
            alu_srcB      => alu_srcB,
            alu_control   => alu_control,
            mem_write     => mem_write,
            result_src    => result_src,
            flag_lw       => flag_lw,
            flag_sw       => flag_sw
        );

end architecture control_top;

