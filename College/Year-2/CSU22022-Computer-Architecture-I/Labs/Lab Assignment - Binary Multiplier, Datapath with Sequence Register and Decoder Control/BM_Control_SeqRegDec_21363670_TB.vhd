library ieee;
use ieee.std_logic_1164.all;
entity BM_Control_SeqRegDec_21363670_TB is end entity;
architecture test of BM_Control_SeqRegDec_21363670_TB is
 signal clk,reset,start : std_logic := '0';
 signal step_enable,done : std_logic;
begin
 dut: entity work.BM_Control_SeqRegDec_21363670 port map(clk=>clk,reset=>reset,start=>start,step_enable=>step_enable,done=>done);
 process
  procedure tick is
  begin
   wait for 1 ns; clk<='1'; wait for 1 ns; clk<='0'; wait for 1 ns;
  end procedure;
 begin
  reset<='1'; tick; reset<='0';
  assert step_enable='0' and done='0' report "Reset incorrect" severity failure;
  for trial in 0 to 7 loop
   start<='1'; tick; start<='0';
   assert step_enable='1' and done='0' report "Start incorrect" severity failure;
   for cycle in 1 to 4 loop
    tick;
    assert step_enable='1' and done='0' report "Sequence terminated early" severity failure;
   end loop;
   tick;
   assert step_enable='0' and done='1' report "Sequence completion incorrect" severity failure;
   tick;
   assert step_enable='0' and done='0' report "Completion pulse not cleared" severity failure;
  end loop;
  start<='1'; tick; start<='0';
  assert step_enable='1' severity failure;
  reset<='1'; wait for 1 ns;
  assert step_enable='0' and done='0' report "Asynchronous reset failed" severity failure;
  reset<='0';
  report "Multiplier controller tests passed" severity note;
  wait;
 end process;
end architecture;
