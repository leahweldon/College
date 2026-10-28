library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_Processor_Test02_21363670 is
    port (
        Address : in std_logic_vector(7 downto 0);
        Instruction : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rom of CPU_Processor_Test02_21363670 is
begin
    process(Address)
    begin
        case to_integer(unsigned(Address)) is
            when 0 => Instruction <= x"08200013";
            when 1 => Instruction <= x"10000807";
            when 2 => Instruction <= x"0C400007";
            when 3 => Instruction <= x"18000000";
            when others => Instruction <= x"18000000";
        end case;
    end process;
end architecture;
