library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BM_FullAdder_21363670 is
  port (
    a, b, cin : in std_logic;
    sum, cout : out std_logic
  );
end entity;

architecture rtl of BM_FullAdder_21363670 is
begin
  sum <= a xor b xor cin;
  cout <= (a and b) or (a and cin) or (b and cin);
end architecture;
