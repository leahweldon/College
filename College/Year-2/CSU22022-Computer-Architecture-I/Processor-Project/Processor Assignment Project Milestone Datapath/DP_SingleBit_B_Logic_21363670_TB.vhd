library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_SingleBit_B_Logic_21363670_TB is end entity;
architecture test of DP_SingleBit_B_Logic_21363670_TB is
  signal b,s0,s1,y: std_logic := '0';
begin
  uut: entity work.DP_SingleBit_B_Logic_21363670 port map (B=>b,S0=>s0,S1=>s1,Y=>y);
  process
  begin
    for x in 0 to 7 loop
      if (x mod 2)=1 then b<='1'; else b<='0'; end if;
      if ((x/2) mod 2)=1 then s0<='1'; else s0<='0'; end if;
      if ((x/4) mod 2)=1 then s1<='1'; else s1<='0'; end if;
      wait for 1 ns;
      if s0='0' and s1='0' then assert y='0' severity failure;
      elsif s0='0' and s1='1' then assert y=not b severity failure;
      elsif s0='1' and s1='0' then assert y=b severity failure;
      else assert y='1' severity failure; end if;
    end loop;
    report "DP_SingleBit_B_Logic_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
