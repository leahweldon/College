library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity DP_RippleCarryAdder32Bit_21363670_TB is end entity;
architecture test of DP_RippleCarryAdder32Bit_21363670_TB is
  signal a,b,s: std_logic_vector(31 downto 0) := (others=>'0');
  signal cin,cout,v: std_logic := '0';
begin
  uut: entity work.DP_RippleCarryAdder32Bit_21363670 port map (A=>a,B=>b,C_IN=>cin,SUM=>s,C_OUT=>cout,V=>v);
  process
  begin
    a<=x"00000001"; b<=x"00000002"; cin<='0'; wait for 300 ns;
    assert s=x"00000003" and cout='0' and v='0' severity failure;
    a<=x"FFFFFFFF"; b<=x"00000001"; wait for 300 ns;
    assert s=x"00000000" and cout='1' and v='0' severity failure;
    a<=x"7FFFFFFF"; b<=x"00000001"; wait for 300 ns;
    assert s=x"80000000" and cout='0' and v='1' severity failure;
    a<=x"FFFFFFFF"; b<=x"00000000"; cin<='1'; wait for 300 ns;
    assert s=x"00000000" and cout='1' and v='0' severity failure;
    report "DP_RippleCarryAdder32Bit_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
