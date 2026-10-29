library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_DFlipFlop_21363670 is
    port (
        Clock : in std_logic; D : in std_logic; Enable : in std_logic; Reset : in std_logic; Q : out std_logic
    );
end entity;

architecture rtl of CPU_DFlipFlop_21363670 is
    signal q_reg : std_logic := '0';
begin
    process(Clock)
    begin
        if rising_edge(Clock) then
            if Reset = '1' then q_reg <= '0';
            elsif Enable = '1' then q_reg <= D;
            end if;
        end if;
    end process;
    Q <= q_reg;
end architecture;
