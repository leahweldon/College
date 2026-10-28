library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_Counter_21363670 is
  port (
    clk, reset, clear, enable : in std_logic;
    count : out std_logic_vector(2 downto 0)
  );
end entity;

architecture rtl of BM_Counter_21363670 is
  signal value : unsigned(2 downto 0) := (others => '0');
begin
  process(clk,reset) begin
    if reset = '1' then value <= (others => '0');
    elsif rising_edge(clk) then
      if clear = '1' then value <= (others => '0');
      elsif enable = '1' then value <= value + 1; end if;
    end if;
  end process;
  count <= std_logic_vector(value);
end architecture;
