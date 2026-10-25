library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cpu_word_ram is
    generic (ADDR_WIDTH : positive := 7; DATA_WIDTH : positive := 32);
    port (
        clk        : in std_logic;
        write_en   : in std_logic;
        address    : in std_logic_vector(ADDR_WIDTH - 1 downto 0);
        write_data : in std_logic_vector(DATA_WIDTH - 1 downto 0);
        read_data  : out std_logic_vector(DATA_WIDTH - 1 downto 0)
    );
end entity;

architecture rtl of cpu_word_ram is
    type memory_t is array (0 to 2 ** ADDR_WIDTH - 1) of std_logic_vector(DATA_WIDTH - 1 downto 0);
    signal memory : memory_t := (others => (others => '0'));
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if write_en = '1' then
                memory(to_integer(unsigned(address))) <= write_data;
            end if;
        end if;
    end process;
    read_data <= memory(to_integer(unsigned(address)));
end architecture;
