library ieee;
use ieee.std_logic_1164.all;

entity cpu_instruction_register is
    generic (WIDTH : positive := 32);
    port (
        clk         : in std_logic;
        reset       : in std_logic;
        load        : in std_logic;
        instruction : in std_logic_vector(WIDTH - 1 downto 0);
        ir          : out std_logic_vector(WIDTH - 1 downto 0)
    );
end entity;

architecture rtl of cpu_instruction_register is
    signal ir_reg : std_logic_vector(WIDTH - 1 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                ir_reg <= (others => '0');
            elsif load = '1' then
                ir_reg <= instruction;
            end if;
        end if;
    end process;
    ir <= ir_reg;
end architecture;
