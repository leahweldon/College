library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity micro_control_unit is
    port (
        clk : in std_logic;
        reset : in std_logic;
        enable : in std_logic;
        condition : in std_logic;
        address : out std_logic_vector(3 downto 0);
        operation : out std_logic_vector(3 downto 0);
        datapath_enable : out std_logic;
        memory_write : out std_logic;
        stopped : out std_logic
    );
end entity;

architecture rtl of micro_control_unit is
    signal current_address : unsigned(3 downto 0) := (others => '0');
    signal word : std_logic_vector(11 downto 0);
    signal stop_latch : std_logic := '0';
begin
    rom : entity work.micro_control_rom
        port map(address => std_logic_vector(current_address), microinstruction => word);
    address <= std_logic_vector(current_address);
    operation <= word(3 downto 0);
    datapath_enable <= word(9) and enable and not stop_latch;
    memory_write <= word(8) and enable and not stop_latch;
    stopped <= stop_latch;

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                current_address <= (others => '0');
                stop_latch <= '0';
            elsif enable = '1' and stop_latch = '0' then
                if word(11) = '1' then
                    stop_latch <= '1';
                elsif word(10) = '1' and condition = '1' then
                    current_address <= unsigned(word(7 downto 4));
                else
                    current_address <= current_address + 1;
                end if;
            end if;
        end if;
    end process;
end architecture;
