library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_Processor_Test03_21363670 is
    port (
        Address : in std_logic_vector(7 downto 0);
        Instruction : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rom of CPU_Processor_Test03_21363670 is
begin
    process(Address)
    begin
        case to_integer(unsigned(Address)) is
            when 0 => Instruction <= x"08200003";
            when 1 => Instruction <= x"14000003";
            when 2 => Instruction <= x"08210001";
            when 3 => Instruction <= x"08410009";
            when 4 => Instruction <= x"18000000";
            when others => Instruction <= x"18000000";
        end case;
    end process;
end architecture;
