library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_Mux2_32Bit_21363670_TB is end entity;
architecture test of CPU_Mux2_32Bit_21363670_TB is
  signal sel: std_logic := '0';
  signal in0,in1,z: std_logic_vector(31 downto 0) := (others=>'0');
begin
  uut: entity work.CPU_Mux2_32Bit_21363670 port map (Sel=>sel,In0=>in0,In1=>in1,Z=>z);
  process
  begin
    in0 <= x"A5A55A5A"; in1 <= x"12345678";
    sel <= '0'; wait for 1 ns; assert z = in0 severity failure;
    sel <= '1'; wait for 1 ns; assert z = in1 severity failure;
    in0 <= x"FFFFFFFF"; in1 <= x"00000000"; wait for 1 ns;
    assert z = in1 severity failure;
    sel <= '0'; wait for 1 ns; assert z = in0 severity failure;
    report "CPU_Mux2_32Bit_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
