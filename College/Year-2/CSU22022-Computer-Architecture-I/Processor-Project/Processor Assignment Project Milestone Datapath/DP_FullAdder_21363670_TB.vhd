library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity DP_FullAdder_21363670_TB is end entity;
architecture test of DP_FullAdder_21363670_TB is
  signal a,b,cin,s,cout: std_logic := '0';
begin
  uut: entity work.DP_FullAdder_21363670 port map (A=>a,B=>b,C_IN=>cin,SUM=>s,C_OUT=>cout);
  process
  begin
    for x in 0 to 7 loop
      if (x mod 2)=1 then a<='1'; else a<='0'; end if;
      if ((x/2) mod 2)=1 then b<='1'; else b<='0'; end if;
      if ((x/4) mod 2)=1 then cin<='1'; else cin<='0'; end if;
      wait for 20 ns;
      assert s=(a xor b xor cin) severity failure;
      assert cout=((a and b) or (a and cin) or (b and cin)) severity failure;
    end loop;
    report "DP_FullAdder_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
