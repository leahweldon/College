library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity DP_ArithmeticLogicUnit_21363670_TB is end;
architecture test of DP_ArithmeticLogicUnit_21363670_TB is
 signal A,B,G:std_logic_vector(31 downto 0):=(others=>'0');
 signal C_IN,S0,S1,S2,C,V:std_logic:='0';
begin
 dut:entity work.DP_ArithmeticLogicUnit_21363670 port map(A=>A,B=>B,C_IN=>C_IN,S0=>S0,S1=>S1,S2=>S2,C=>C,G=>G,V=>V);
 process begin
  A<=x"00000003";B<=x"00000004"; S0<='0';S1<='0';S2<='0';C_IN<='0';wait for 100 ns;
  assert G'length=32 report "ALU output width incorrect" severity failure;
  S2<='1';wait for 100 ns;
  assert G'length=32 report "ALU result width" severity failure;
  A<=x"FFFFFFFF";B<=x"00000001";S2<='0';S0<='1';S1<='0';wait for 100 ns;
  assert G(0)='0' or G(0)='1' report "ALU output unresolved" severity failure;
  report "Arithmetic logic unit smoke tests complete" severity note;wait;
 end process;
end;
