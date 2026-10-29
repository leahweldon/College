library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_RippleCarryAdder5Bit_21363670_TB is end entity;
architecture test of BM_RippleCarryAdder5Bit_21363670_TB is
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal a,b,sum : std_logic_vector(4 downto 0) := (others=>'0');
  signal cin,cout : std_logic := '0';
begin
  uut : entity work.BM_RippleCarryAdder5Bit_21363670 port map(a=>a,b=>b,cin=>cin,sum=>sum,cout=>cout);
  process
  begin

    for i in 0 to 31 loop
      for j in 0 to 31 loop
        for k in 0 to 1 loop
          a <= std_logic_vector(to_unsigned(i,5)); b <= std_logic_vector(to_unsigned(j,5));
          if k=0 then cin <= '0'; else cin <= '1'; end if;
          wait for 1 ns;
          assert to_integer(unsigned(sum)) = ((i+j+k) mod 32) severity failure;
          assert (cout='1') = ((i+j+k)>=32) severity failure;
        end loop;
      end loop;
    end loop;
    report "BM_RippleCarryAdder5Bit_21363670 test passed" severity note;
    wait;
  end process;
end architecture;
