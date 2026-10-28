library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_SeqRegDec_Multipier_21363670_TB is end entity;
architecture sim of BM_SeqRegDec_Multipier_21363670_TB is
  signal clk : std_logic := '0';
  signal reset, start : std_logic := '0';
  signal a,b : std_logic_vector(4 downto 0) := (others => '0');
  signal product : std_logic_vector(9 downto 0);
  signal busy, done : std_logic;
begin
  uut : entity work.BM_SeqRegDec_Multipier_21363670
    port map(clk=>clk,reset=>reset,start=>start,multiplicand=>a,multiplier=>b,
             product=>product,busy=>busy,done=>done);
  process
  begin
    reset <= '1'; wait for 2 ns; reset <= '0';
    for i in 0 to 31 loop
      for j in 0 to 31 loop
        a <= std_logic_vector(to_unsigned(i,5));
        b <= std_logic_vector(to_unsigned(j,5));
        start <= '1'; wait for 2 ns; clk <= '1'; wait for 2 ns;
        clk <= '0'; start <= '0'; wait for 2 ns;
        assert busy = '1' report "busy should be asserted after start" severity failure;
        for k in 1 to 5 loop
          clk <= '1'; wait for 2 ns; clk <= '0'; wait for 2 ns;
        end loop;
        assert busy = '0' report "busy must clear after five cycles" severity failure;
        assert done = '1' report "completion pulse missing" severity failure;
        assert unsigned(product) = to_unsigned(i*j,10)
          report "wrong product for " & integer'image(i) & " x " & integer'image(j) severity failure;
        clk <= '1'; wait for 2 ns; clk <= '0'; wait for 2 ns;
        assert done = '0' report "done must be a pulse" severity failure;
      end loop;
    end loop;
    report "all 1024 products passed" severity note;
    wait;
  end process;
end architecture;
