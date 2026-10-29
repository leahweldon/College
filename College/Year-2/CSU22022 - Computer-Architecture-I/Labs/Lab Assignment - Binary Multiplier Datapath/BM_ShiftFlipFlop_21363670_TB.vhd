library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_ShiftFlipFlop_21363670_TB is end entity;
architecture test of BM_ShiftFlipFlop_21363670_TB is
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal load,shift,d,serial_in,q : std_logic := '0';
begin
  uut : entity work.BM_ShiftFlipFlop_21363670 port map(clk=>clk,reset=>reset,load=>load,shift=>shift,d=>d,serial_in=>serial_in,q=>q);
  process
  begin

    reset <= '1'; wait for 1 ns; assert q='0' severity failure;
    reset <= '0'; d <= '1'; load <= '1'; clk <= '1'; wait for 1 ns; assert q='1' severity failure;
    clk <= '0'; load <= '0'; shift <= '1'; serial_in <= '0'; wait for 1 ns;
    clk <= '1'; wait for 1 ns; assert q='0' severity failure;
    clk <= '0'; shift <= '0'; serial_in <= '1'; wait for 1 ns;
    clk <= '1'; wait for 1 ns; assert q='0' severity failure;
    report "BM_ShiftFlipFlop_21363670 test passed" severity note;
    wait;
  end process;
end architecture;
