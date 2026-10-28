library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_ZeroFill_21363670_TB is end entity;
architecture test of CPU_ZeroFill_21363670_TB is
    signal SB : std_logic_vector(4 downto 0); signal MuxB : std_logic_vector(31 downto 0);
begin
    dut: entity work.CPU_ZeroFill_21363670 port map(SB=>SB,MuxB=>MuxB);
    process
    begin
        wait for 2 ns;
        SB <= "10101"; wait for 2 ns; assert MuxB = x"00000015" severity failure;
        report "CPU_ZeroFill tests completed" severity note;
        wait;
    end process;
end architecture;
