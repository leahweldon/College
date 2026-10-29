library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_ShiftFlipFlop_21363670 is
  port (
    clk, reset, load, shift : in std_logic;
    d, serial_in : in std_logic;
    q : out std_logic
  );
end entity;

architecture rtl of BM_ShiftFlipFlop_21363670 is
  signal value : std_logic := '0';
begin
  process(clk, reset)
  begin
    if reset = '1' then value <= '0';
    elsif rising_edge(clk) then
      if load = '1' then value <= d;
      elsif shift = '1' then value <= serial_in; end if;
    end if;
  end process;
  q <= value;
end architecture;
