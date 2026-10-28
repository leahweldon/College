library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_CAR_21363670_TB is end entity;
architecture test of CPU_CAR_21363670_TB is
    signal Address,CMAdd : std_logic_vector(16 downto 0) := (others => '0'); signal Clock,LoadAdd,Reset : std_logic := '0';
begin
    dut: entity work.CPU_CAR_21363670 port map(Address=>Address,Clock=>Clock,LoadAdd=>LoadAdd,Reset=>Reset,CMAdd=>CMAdd);
    process
    begin
        wait for 2 ns;
        Reset <= '1'; Clock <= '1'; wait for 2 ns; assert unsigned(CMAdd) = 0 severity failure; Clock <= '0'; Reset <= '0'; wait for 2 ns; Clock <= '1'; wait for 2 ns; assert unsigned(CMAdd) = 1 severity failure;
        report "CPU_CAR tests completed" severity note;
        wait;
    end process;
end architecture;
