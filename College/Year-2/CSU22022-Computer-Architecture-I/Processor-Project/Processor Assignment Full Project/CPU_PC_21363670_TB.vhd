library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_PC_21363670_TB is end entity;
architecture test of CPU_PC_21363670_TB is
    signal Clock,PI,PL,Reset : std_logic := '0'; signal Displacement,InstAdd : std_logic_vector(31 downto 0) := (others => '0');
begin
    dut: entity work.CPU_PC_21363670 port map(Clock=>Clock,Displacement=>Displacement,PI=>PI,PL=>PL,Reset=>Reset,InstAdd=>InstAdd);
    process
    begin
        wait for 2 ns;
        Reset <= '1'; Clock <= '1'; wait for 2 ns; assert InstAdd = x"00000000" severity failure; Clock <= '0'; Reset <= '0'; PI <= '1'; wait for 2 ns; Clock <= '1'; wait for 2 ns; assert InstAdd = x"00000001" severity failure;
        report "CPU_PC tests completed" severity note;
        wait;
    end process;
end architecture;
