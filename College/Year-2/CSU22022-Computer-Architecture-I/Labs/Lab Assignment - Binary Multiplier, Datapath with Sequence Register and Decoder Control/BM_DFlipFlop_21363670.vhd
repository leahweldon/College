library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_DFlipFlop_21363670 is
  port (
    clk, reset, d : in std_logic;
    q : out std_logic
  );
end entity;

architecture rtl of BM_DFlipFlop_21363670 is
  signal value : std_logic := '0';
begin
  process(clk, reset) begin
    if reset = '1' then value <= '0';
    elsif rising_edge(clk) then value <= d; end if;
  end process;
  q <= value;
end architecture;
