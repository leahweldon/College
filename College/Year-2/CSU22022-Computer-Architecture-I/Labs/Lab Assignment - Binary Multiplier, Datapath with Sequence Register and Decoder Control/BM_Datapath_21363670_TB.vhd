library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity BM_Datapath_21363670_TB is end entity;
architecture test of BM_Datapath_21363670_TB is
 signal clk : std_logic := '0';
 signal reset, start : std_logic := '0';
 signal multiplicand, multiplier : std_logic_vector(4 downto 0) := (others=>'0');
 signal product : std_logic_vector(9 downto 0);
 signal busy, done : std_logic;
begin
 dut: entity work.BM_Datapath_21363670 port map(clk=>clk,reset=>reset,start=>start,multiplicand=>multiplicand,multiplier=>multiplier,product=>product,busy=>busy,done=>done);
 process
  procedure tick is
  begin
   wait for 1 ns; clk<='1'; wait for 1 ns; clk<='0'; wait for 1 ns;
  end procedure;
 begin
  reset<='1'; tick; reset<='0';
  assert busy='0' and done='0' report "Incorrect reset state" severity failure;
  for x in 0 to 31 loop
   for y in 0 to 31 loop
    multiplicand<=std_logic_vector(to_unsigned(x,5));
    multiplier<=std_logic_vector(to_unsigned(y,5));
    start<='1'; tick; start<='0';
    assert busy='1' and done='0' report "Start did not enter busy state" severity failure;
    for cycle in 1 to 4 loop
     tick;
     assert busy='1' and done='0' report "Premature completion" severity failure;
    end loop;
    tick;
    assert busy='0' and done='1' report "Missing completion" severity failure;
    assert unsigned(product)=to_unsigned(x*y,10) report "Incorrect multiplication" severity failure;
    tick;
    assert done='0' and busy='0' report "Completion not a pulse" severity failure;
    assert unsigned(product)=to_unsigned(x*y,10) report "Product retention failed" severity failure;
   end loop;
  end loop;
  report "Exhaustive multiplier datapath tests passed" severity note;
  wait;
 end process;
end architecture;
