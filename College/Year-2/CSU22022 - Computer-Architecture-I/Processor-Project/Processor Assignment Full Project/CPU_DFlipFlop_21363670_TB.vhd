library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_DFlipFlop_21363670_TB is end entity;
architecture test of CPU_DFlipFlop_21363670_TB is
    signal Clock,D,Enable,Reset,Q : std_logic := '0';
begin
    dut: entity work.CPU_DFlipFlop_21363670 port map(Clock=>Clock,D=>D,Enable=>Enable,Reset=>Reset,Q=>Q);
    process
    begin
        wait for 2 ns;
        Reset <= '1'; Clock <= '1'; wait for 2 ns; assert Q = '0' severity failure; Clock <= '0'; wait for 2 ns; Reset <= '0'; D <= '1'; Enable <= '1'; Clock <= '1'; wait for 2 ns; assert Q = '1' severity failure; Clock <= '0'; wait for 2 ns; Enable <= '0'; D <= '0'; Clock <= '1'; wait for 2 ns; assert Q = '1' severity failure;
        report "CPU_DFlipFlop tests completed" severity note;
        wait;
    end process;
end architecture;
