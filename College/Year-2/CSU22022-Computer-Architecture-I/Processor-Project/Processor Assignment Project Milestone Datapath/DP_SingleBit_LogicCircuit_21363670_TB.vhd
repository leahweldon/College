library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_SingleBit_LogicCircuit_21363670_TB is end entity;
architecture test of DP_SingleBit_LogicCircuit_21363670_TB is
  signal a,b,s0,s1,g: std_logic := '0';
begin
  uut: entity work.DP_SingleBit_LogicCircuit_21363670 port map (A=>a,B=>b,S0=>s0,S1=>s1,G=>g);
  process
  begin
    for x in 0 to 15 loop
      if (x mod 2)=1 then a<='1'; else a<='0'; end if;
      if ((x/2) mod 2)=1 then b<='1'; else b<='0'; end if;
      if ((x/4) mod 2)=1 then s0<='1'; else s0<='0'; end if;
      if ((x/8) mod 2)=1 then s1<='1'; else s1<='0'; end if;
      wait for 1 ns;
      if s0='0' and s1='0' then assert g=(a and b) severity failure;
      elsif s0='1' and s1='0' then assert g=(a or b) severity failure;
      elsif s0='0' and s1='1' then assert g=(a xor b) severity failure;
      else assert g=(not a) severity failure; end if;
    end loop;
    report "DP_SingleBit_LogicCircuit_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
