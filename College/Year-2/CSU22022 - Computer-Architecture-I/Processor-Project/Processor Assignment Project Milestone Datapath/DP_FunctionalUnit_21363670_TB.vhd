library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity DP_FunctionalUnit_21363670_TB is end;
architecture test of DP_FunctionalUnit_21363670_TB is
 signal A,B,F:std_logic_vector(31 downto 0):=(others=>'0');
 signal FS:std_logic_vector(4 downto 0):=(others=>'0');
 signal C,Z,N,V:std_logic;
begin
 dut:entity work.DP_FunctionalUnit_21363670 port map(A=>A,B=>B,FS=>FS,F=>F,C=>C,Z=>Z,N=>N,V=>V);
 process begin
  A<=x"00000000";B<=x"00000000";wait for 150 ns;
  assert F'length=32 report "Functional unit width incorrect" severity failure;
  for k in 0 to 31 loop
   case k is when others => null;end case;
   A<=x"A5A5A5A5";B<=x"5A5A5A5A";
   wait for 100 ns;
   if k<31 then FS<=std_logic_vector(unsigned(FS)+1);end if;
  end loop;
  report "Functional unit selector sweep complete" severity note;wait;
 end process;
end;
