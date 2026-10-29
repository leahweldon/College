library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity DP_Shifter_21363670_TB is end entity;
architecture test of DP_Shifter_21363670_TB is
  signal b,g: std_logic_vector(31 downto 0) := (others=>'0');
  signal s1,s2,c: std_logic := '0';
begin
  uut: entity work.DP_Shifter_21363670 port map (B=>b,S1=>s1,S2=>s2,G=>g,C=>c);
  process
  begin
    b<=x"80000001"; s1<='0'; s2<='0'; wait for 10 ns;
    assert g=b severity failure;
    s1<='1'; s2<='0'; wait for 10 ns;
    assert g=x"40000000" and c='1' severity failure;
    s1<='0'; s2<='1'; wait for 10 ns;
    assert g=x"00000002" and c='1' severity failure;
    report "DP_Shifter_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
