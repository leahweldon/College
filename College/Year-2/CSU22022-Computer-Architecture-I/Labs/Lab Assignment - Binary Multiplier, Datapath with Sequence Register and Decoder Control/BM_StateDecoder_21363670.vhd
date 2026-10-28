library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_StateDecoder_21363670 is
  port (
    state : in std_logic_vector(2 downto 0);
    active, finished : out std_logic
  );
end entity;

architecture rtl of BM_StateDecoder_21363670 is
begin
  active <= '1' when unsigned(state) < 5 else '0';
  finished <= '1' when unsigned(state) = 5 else '0';
end architecture;
