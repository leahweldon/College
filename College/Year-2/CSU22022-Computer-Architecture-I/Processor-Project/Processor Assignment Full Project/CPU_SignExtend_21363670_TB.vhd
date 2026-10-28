library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_SignExtend_21363670_TB is end entity;
architecture test of CPU_SignExtend_21363670_TB is
    signal Input : std_logic_vector(9 downto 0); signal Output : std_logic_vector(31 downto 0);
begin
    dut: entity work.CPU_SignExtend_21363670 port map(Input=>Input,Output=>Output);
    process
    begin
        wait for 2 ns;
        Input <= "0111111111"; wait for 2 ns; assert Output = x"000001FF" severity failure; Input <= "1000000000"; wait for 2 ns; assert Output = x"FFFFFE00" severity failure;
        report "CPU_SignExtend tests completed" severity note;
        wait;
    end process;
end architecture;
