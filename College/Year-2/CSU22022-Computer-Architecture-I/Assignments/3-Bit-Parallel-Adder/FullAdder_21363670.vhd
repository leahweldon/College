library ieee;
use ieee.std_logic_1164.all;

entity FullAdder_21363670 is
    port (a, b, carry_in : in std_logic;
          sum, carry_out : out std_logic);
end entity;

architecture rtl of FullAdder_21363670 is
begin
    sum <= a xor b xor carry_in;
    carry_out <= (a and b) or (carry_in and (a xor b));
end architecture;
