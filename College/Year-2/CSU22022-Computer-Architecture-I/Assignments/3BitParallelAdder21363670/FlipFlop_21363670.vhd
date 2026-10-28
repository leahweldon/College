library ieee;
use ieee.std_logic_1164.all;

entity FlipFlop_21363670 is
    port (D : in std_logic; CLK : in std_logic; Q : out std_logic);
end entity;

architecture rtl of FlipFlop_21363670 is
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            Q <= D;
        end if;
    end process;
end architecture;
