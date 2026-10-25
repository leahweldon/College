library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cpu_program_counter is
    generic (WIDTH : positive := 32);
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        enable    : in  std_logic;
        load      : in  std_logic;
        load_data : in  std_logic_vector(WIDTH - 1 downto 0);
        pc        : out std_logic_vector(WIDTH - 1 downto 0)
    );
end entity;

architecture rtl of cpu_program_counter is
    signal pc_reg : unsigned(WIDTH - 1 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                pc_reg <= (others => '0');
            elsif enable = '1' then
                if load = '1' then
                    pc_reg <= unsigned(load_data);
                else
                    pc_reg <= pc_reg + 1;
                end if;
            end if;
        end if;
    end process;
    pc <= std_logic_vector(pc_reg);
end architecture;
