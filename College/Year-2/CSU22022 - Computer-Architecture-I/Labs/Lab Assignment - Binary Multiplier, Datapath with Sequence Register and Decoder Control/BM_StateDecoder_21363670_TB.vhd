library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_StateDecoder_21363670_TB is end entity;
architecture test of BM_StateDecoder_21363670_TB is
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal state : std_logic_vector(2 downto 0) := (others=>'0');
  signal active,finished : std_logic;
begin
  uut : entity work.BM_StateDecoder_21363670 port map(state=>state,active=>active,finished=>finished);
  process
  begin

    for i in 0 to 7 loop
      state <= std_logic_vector(to_unsigned(i,3)); wait for 1 ns;
      assert (active='1') = (i<5) severity failure;
      assert (finished='1') = (i=5) severity failure;
    end loop;
    report "BM_StateDecoder_21363670 test passed" severity note;
    wait;
  end process;
end architecture;
