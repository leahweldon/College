library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_Mux2_17Bit_21363670_TB is end entity;
architecture test of CPU_Mux2_17Bit_21363670_TB is
    signal In0,In1,Z : std_logic_vector(16 downto 0); signal Sel : std_logic;
begin
    dut: entity work.CPU_Mux2_17Bit_21363670 port map(In0=>In0,In1=>In1,Sel=>Sel,Z=>Z);
    process
    begin
        wait for 2 ns;
        In0 <= (others => '0'); In1 <= (others => '1'); Sel <= '0'; wait for 2 ns; assert Z = In0 severity failure; Sel <= '1'; wait for 2 ns; assert Z = In1 severity failure;
        report "CPU_Mux2_17Bit tests completed" severity note;
        wait;
    end process;
end architecture;
