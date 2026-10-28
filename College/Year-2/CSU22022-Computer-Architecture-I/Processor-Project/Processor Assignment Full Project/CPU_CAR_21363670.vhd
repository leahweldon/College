library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_CAR_21363670 is
    port (
        Address : in std_logic_vector(16 downto 0); Clock : in std_logic;
        LoadAdd : in std_logic; Reset : in std_logic; CMAdd : out std_logic_vector(16 downto 0)
    );
end entity;

architecture rtl of CPU_CAR_21363670 is
    signal address_reg : unsigned(16 downto 0) := (others => '0');
begin
    process(Clock)
    begin
        if rising_edge(Clock) then
            if Reset = '1' then address_reg <= (others => '0');
            elsif LoadAdd = '1' then address_reg <= unsigned(Address);
            else address_reg <= address_reg + 1;
            end if;
        end if;
    end process;
    CMAdd <= std_logic_vector(address_reg);
end architecture;
