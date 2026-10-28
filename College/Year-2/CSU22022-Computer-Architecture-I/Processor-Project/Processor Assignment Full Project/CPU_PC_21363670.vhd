library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_PC_21363670 is
    port (
        Clock : in std_logic; Displacement : in std_logic_vector(31 downto 0);
        PI : in std_logic; PL : in std_logic; Reset : in std_logic;
        InstAdd : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of CPU_PC_21363670 is
    signal pc_reg : unsigned(31 downto 0) := (others => '0');
begin
    process(Clock)
    begin
        if rising_edge(Clock) then
            if Reset = '1' then pc_reg <= (others => '0');
            elsif PL = '1' then pc_reg <= unsigned(Displacement);
            elsif PI = '1' then pc_reg <= pc_reg + 1;
            end if;
        end if;
    end process;
    InstAdd <= std_logic_vector(pc_reg);
end architecture;
