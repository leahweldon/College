library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_RAM_21363670 is
    port (Clock : in std_logic; Address : in std_logic_vector(31 downto 0);
          DataIn : in std_logic_vector(31 downto 0); WriteEnable : in std_logic;
          DataOut : out std_logic_vector(31 downto 0));
end entity;
architecture rtl of CPU_RAM_21363670 is
    type memory_type is array (0 to 127) of std_logic_vector(31 downto 0);
    signal memory : memory_type := (others => (others => '0'));
    signal index_address : integer range 0 to 127;
    signal valid_address : std_logic;
begin
    index_address <= to_integer(unsigned(Address(6 downto 0)));
    valid_address <= '1';
    DataOut <= memory(index_address) when valid_address = '1' else (others => '0');
    process(Clock)
    begin
        if rising_edge(Clock) then
            if WriteEnable = '1' and valid_address = '1' then
                memory(index_address) <= DataIn;
            end if;
        end if;
    end process;
end architecture;
