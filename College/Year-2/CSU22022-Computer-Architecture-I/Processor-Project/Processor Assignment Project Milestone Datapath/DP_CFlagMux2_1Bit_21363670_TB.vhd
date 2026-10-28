library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_CFlagMux2_1Bit_21363670_TB is end entity;
architecture test of DP_CFlagMux2_1Bit_21363670_TB is
  signal fs4,c_alu,c_shift,c: std_logic := '0';
begin
  uut: entity work.DP_CFlagMux2_1Bit_21363670 port map (FS4=>fs4,C_ALU=>c_alu,C_Shift=>c_shift,C=>c);
  process
  begin
    for x in 0 to 7 loop
      if (x mod 2)=1 then fs4<='1'; else fs4<='0'; end if;
      if ((x/2) mod 2)=1 then c_alu<='1'; else c_alu<='0'; end if;
      if ((x/4) mod 2)=1 then c_shift<='1'; else c_shift<='0'; end if;
      wait for 1 ns;
      if fs4='1' then assert c=c_shift severity failure;
      else assert c=c_alu severity failure; end if;
    end loop;
    report "DP_CFlagMux2_1Bit_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
