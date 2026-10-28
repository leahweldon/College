library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_FullAdder_21363670_TB is end entity;
architecture test of BM_FullAdder_21363670_TB is
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal a,b,cin,sum,cout : std_logic := '0';
begin
  uut : entity work.BM_FullAdder_21363670 port map(a=>a,b=>b,cin=>cin,sum=>sum,cout=>cout);
  process
  begin

    for a0 in 0 to 1 loop
      for b0 in 0 to 1 loop
        for c0 in 0 to 1 loop
          a <= std_logic'val(a0+2); b <= std_logic'val(b0+2); cin <= std_logic'val(c0+2);
          wait for 1 ns;
          assert (sum = '1') = (((a0+b0+c0) mod 2)=1) severity failure;
          assert (cout = '1') = ((a0+b0+c0)>=2) severity failure;
        end loop;
      end loop;
    end loop;
    report "BM_FullAdder_21363670 test passed" severity note;
    wait;
  end process;
end architecture;
