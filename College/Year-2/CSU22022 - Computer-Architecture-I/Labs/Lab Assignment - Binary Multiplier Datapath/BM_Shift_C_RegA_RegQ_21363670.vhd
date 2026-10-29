library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_Shift_C_RegA_RegQ_21363670 is
  port (
    clk, reset, load, shift : in std_logic;
    d : in std_logic_vector(10 downto 0);
    q : out std_logic_vector(10 downto 0)
  );
end entity;

architecture rtl of BM_Shift_C_RegA_RegQ_21363670 is
  signal value : std_logic_vector(10 downto 0) := (others => '0');
begin
  process(clk, reset)
  begin
    if reset = '1' then value <= (others => '0');
    elsif rising_edge(clk) then
      if load = '1' then value <= d;
      elsif shift = '1' then value <= '0' & value(10 downto 1); end if;
    end if;
  end process;
  q <= value;
end architecture;
