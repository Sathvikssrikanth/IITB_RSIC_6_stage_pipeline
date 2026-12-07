library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mem_inst is
    port (
        a  : in  std_logic_vector(15 downto 0);
        rd : out std_logic_vector(15 downto 0)
    );
end entity mem_inst;

architecture imem of mem_inst is

    type mem_t is array(0 to 31) of std_logic_vector(15 downto 0);

    constant imem : mem_t := (              --constant chosen since there is no write, imem is read only
 
 0  => x"3206",  -- LLI R1, #0x06
        1  => x"3403",  -- LLI R2, #0x03
        2  => x"3602",  -- LLI R3, #0x02
        3  => x"3602",  -- LLI R3, #0x02
        4  => x"3602",  -- LLI R3, #0x02
        5  => x"5442",  -- SW
        6  => x"4842",  -- LW
        
        
--0  => x"3E44",  -- LLI R7, #0x44        BLT test marker
--1  => x"3205",  -- LLI R1, #5           R1 = 5
--2  => x"340A",  -- LLI R2, #10          R2 = 10
--3  => x"3000",  -- NOP
--4  => x"3000",  -- NOP
--5  => x"9282",  -- BLT R1, R2, +2       if R1 < R2 jump to inst 8
--6  => x"3EFF",  -- LLI R7, #0xFF        TRAP (skipped if branch taken)
--7  => x"3000",  -- NOP
--8  => x"3EB1",  -- LLI R7, #0xB1        BLT success
--9  => x"3000",  -- NOP
--10 => x"3000",  -- NOP

--8  => x"340A",  -- LLI R2, #10
--9  => x"3000",  -- NOP
--10 => x"1BA0",  -- ADA
--11 => x"2299",  -- NDZ R5, R1, R2
--12 => x"3000",  -- NOP
--13 => x"1BA0",  -- NOP
--14 => x"229D",  -- NCZ R5, R1, R2
--15 => x"3000",  -- NOP
--16 => x"3000",  -- NOP
--18 => x"3000",  -- NOP
--19 => x"3000",  -- NOP
--21 => x"3000",  -- NOP
--22 => x"3000",  -- NOP

-- 0  => x"3206",  -- LLI R1, #0x06
--        1  => x"3403",  -- LLI R2, #0x03
--        2  => x"3602",  -- LLI R3, #0x02
--        3  => x"3602",  -- LLI R3, #0x02
--        4  => x"3602",  -- LLI R3, #0x02
--        5  => x"5442",  -- SW
--        6  => x"4842",  -- LW

--0  => x"320A",  -- LLI R1, #0x06
--        1  => x"6226",  -- LM
--        2  => x"6226",  -- LM

--        0  => x"320A",  -- LLI R1, #0x06
--        1  => x"6327",  -- LMF
--        2  => x"6327",  -- LMF


--1  => x"7226",  -- SM
--        2  => x"7226",  -- SM
--        3  => x"320A",  -- LLI R3, #0x02

--1  => x"7327",  -- SMF
--        2  => x"7327",  -- SMF
--        3  => x"320A",  -- LLI R3, #0x02


--FORWARDING
-- 0  => x"3204",  -- LLI R1, #0x06
--        1  => x"3402",  -- SMF
--        2  => x"1298",  -- SMF
--        3  => x"3402",  
--        4  => x"12E0",  -- LLI R3, #0x02
--        5  => x"320A",  -- LLI 
--        6  => x"320A",  -- SW

--BEQ FORWARDING
--          0  => x"3202",  -- LLI R1, #0x06
--        1  => x"3402",  -- SMF
--        2  => x"1298",  -- SMF
--        3  => x"3602",  
--        4  => x"3602",  -- LLI R3, #0x02
--        5  => x"3602",  -- LLI 
--        6  => x"3602",  -- SW
--        7  => x"8281",  -- LW
--8  => x"320A",  -- LLI R1, #5


--0  => x"3E66",  -- LLI R7, #0x66
--1  => x"3205",  -- LLI R1, #5
--2  => x"340A",  -- LLI R2, #10
--3  => x"3000",  -- NOP
--4  => x"3000",  -- NOP
--5  => x"CA03",  -- JAL R5, +3
--6  => x"3EAA",  -- LLI R7, #0xAA        TRAP
--7  => x"3EBB",  -- LLI R7, #0xBB        TRAP
--8  => x"3EA1",  -- LLI R7, #0xA1        JAL success
--9  => x"3000",  -- NOP
--10 => x"3000",  -- NOP
--11 => x"3000",  -- NOP
--12 => x"3603",  -- LLI R3, #332   ? needs fixing (see below)
--13 => x"3000",  -- NOP
--14 => x"3000",  -- NOP
--15 => x"3000",  -- NOP
--16 => x"DAC0",  -- JLR R5, R3
--17 => x"3EA2",  -- LLI R7, #0xA2        JLR success
--18 => x"3000",  -- NOP
--19 => x"3000",  -- NOP
--20 => x"3000",  -- NOP
--21 => x"FA08",  -- JRI R5, +8
--22 => x"3ECC",  -- LLI R7, #0xCC        TRAP
--23 => x"3EDD",  -- LLI R7, #0xDD        TRAP
--24 => x"3EEE",  -- LLI R7, #0xEE        TRAP
--25 => x"3EA3",  -- LLI R7, #0xA3        JRI success
--26 => x"3000",  -- NOP
--27 => x"3000",  -- NOP


--0  => x"3E00",  -- LLI R7, #0
--1  => x"3205",  -- LLI R1, #5
--2  => x"3604",  -- LLI R3, #362
--3  => x"3000",  -- NOP
--4  => x"3EB1",  -- LLI R7, #0xB1        BEQ body sentinel (x5)
--5  => x"027F",  -- ADI R1, R1, #-1
--6  => x"3000",  -- NOP
--7  => x"3000",  -- NOP
--8  => x"8304",  -- BEQ R1, R4, +4
--9  => x"3000",  -- NOP
--10 => x"3000",  -- NOP
--11 => x"F603",  -- JRI R3, #3
--12 => x"3EB2",  -- LLI R7, #0xB2        BEQ exit success
--13 => x"3000",  -- NOP
--14 => x"3000",  -- NOP
--15 => x"3000",  -- NOP

        others => x"0000"
    );

begin

    --Since pc is +2, we right shift to make addr = 0,1,2,3...
    rd <= imem(to_integer(shift_right(unsigned(a), 1)));

end architecture imem;

