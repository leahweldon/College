library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_ShifterCFlagMux2_1Bit_21363670_TB is end entity;
architecture test of DP_ShifterCFlagMux2_1Bit_21363670_TB is
  signal s1,s2,lsb,msb,c: std_logic := '0';
begin
  uut: entity work.DP_ShifterCFlagMux2_1Bit_21363670 port map (S1=>s1,S2=>s2,LSB=>lsb,MSB=>msb,C=>c);
  process
  begin
    for x in 0 to 15 loop
      if (x mod 2)=1 then s1<='1'; else s1<='0'; end if;
      if ((x/2) mod 2)=1 then s2<='1'; else s2<='0'; end if;
      if ((x/4) mod 2)=1 then lsb<='1'; else lsb<='0'; end if;
      if ((x/8) mod 2)=1 then msb<='1'; else msb<='0'; end if;
      wait for 1 ns;
      if s1='1' and s2='0' then assert c=msb severity failure;
      elsif s1='0' and s2='1' then assert c=lsb severity failure;
      else assert c='0' severity failure; end if;
    end loop;
    report "DP_ShifterCFlagMux2_1Bit_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
