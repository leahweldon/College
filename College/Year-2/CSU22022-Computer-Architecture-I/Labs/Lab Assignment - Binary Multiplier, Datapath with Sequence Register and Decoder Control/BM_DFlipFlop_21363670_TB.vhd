library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_DFlipFlop_21363670_TB is end entity;
architecture test of BM_DFlipFlop_21363670_TB is
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal d,q : std_logic := '0';
begin
  uut : entity work.BM_DFlipFlop_21363670 port map(clk=>clk,reset=>reset,d=>d,q=>q);
  process
  begin

    reset <= '1'; wait for 1 ns; assert q='0' severity failure;
    reset <= '0'; d <= '1'; clk <= '1'; wait for 1 ns; assert q='1' severity failure;
    clk <= '0'; d <= '0'; wait for 1 ns;
    clk <= '1'; wait for 1 ns; assert q='0' severity failure;
    reset <= '1'; wait for 1 ns; assert q='0' severity failure;
    report "BM_DFlipFlop_21363670 test passed" severity note;
    wait;
  end process;
end architecture;
