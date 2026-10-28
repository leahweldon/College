library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_IR_21363670 is
    port (
        Clock : in std_logic; IL : in std_logic; Instruction : in std_logic_vector(31 downto 0);
        DR : out std_logic_vector(4 downto 0); Opcode : out std_logic_vector(16 downto 0);
        SA : out std_logic_vector(4 downto 0); SB : out std_logic_vector(4 downto 0)
    );
end entity;

architecture rtl of CPU_IR_21363670 is
    signal word_reg : std_logic_vector(31 downto 0) := (others => '0');
begin
    process(Clock)
    begin
        if rising_edge(Clock) then
            if IL = '1' then word_reg <= Instruction; end if;
        end if;
    end process;
    Opcode <= word_reg(31 downto 15);
    DR <= word_reg(14 downto 10);
    SA <= word_reg(9 downto 5);
    SB <= word_reg(4 downto 0);
end architecture;
