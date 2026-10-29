library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_Shift_C_RegA_RegQ_21363670_TB is end entity;
architecture test of BM_Shift_C_RegA_RegQ_21363670_TB is
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal load,shift : std_logic := '0';
  signal d,q : std_logic_vector(10 downto 0) := (others=>'0');
begin
  uut : entity work.BM_Shift_C_RegA_RegQ_21363670 port map(clk=>clk,reset=>reset,load=>load,shift=>shift,d=>d,q=>q);
  process
  begin

    reset <= '1'; wait for 1 ns; assert q = (q'range => '0') severity failure;
    reset <= '0'; load <= '1'; d <= "10101010101"; clk <= '1'; wait for 1 ns; assert q=d severity failure;
    clk <= '0'; load <= '0'; shift <= '1'; wait for 1 ns;
    clk <= '1'; wait for 1 ns; assert q="01010101010" severity failure;
    clk <= '0'; shift <= '0'; wait for 1 ns;
    clk <= '1'; wait for 1 ns; assert q="01010101010" severity failure;
    report "BM_Shift_C_RegA_RegQ_21363670 test passed" severity note;
    wait;
  end process;
end architecture;
