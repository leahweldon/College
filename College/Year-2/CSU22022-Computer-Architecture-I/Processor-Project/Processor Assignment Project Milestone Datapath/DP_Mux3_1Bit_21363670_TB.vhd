library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_Mux3_1Bit_21363670_TB is end entity;
architecture test of DP_Mux3_1Bit_21363670_TB is
  signal bi,s1,s2,slbi,srbi,gi: std_logic := '0';
begin
  uut: entity work.DP_Mux3_1Bit_21363670 port map (Bi=>bi,S1=>s1,S2=>s2,slBi=>slbi,srBi=>srbi,Gi=>gi);
  process
  begin
    for x in 0 to 31 loop
      if (x mod 2)=1 then bi<='1'; else bi<='0'; end if;
      if ((x/2) mod 2)=1 then s1<='1'; else s1<='0'; end if;
      if ((x/4) mod 2)=1 then s2<='1'; else s2<='0'; end if;
      if ((x/8) mod 2)=1 then slbi<='1'; else slbi<='0'; end if;
      if ((x/16) mod 2)=1 then srbi<='1'; else srbi<='0'; end if;
      wait for 1 ns;
      if s1='0' and s2='0' then assert gi=bi severity failure;
      elsif s1='1' and s2='0' then assert gi=srbi severity failure;
      elsif s1='0' and s2='1' then assert gi=slbi severity failure;
      else assert gi='0' severity failure;
      end if;
    end loop;
    report "DP_Mux3_1Bit_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
