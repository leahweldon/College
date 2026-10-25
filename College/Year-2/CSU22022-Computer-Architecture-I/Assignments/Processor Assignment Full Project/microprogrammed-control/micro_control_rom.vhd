library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity micro_control_rom is
    port (
        address : in std_logic_vector(3 downto 0);
        microinstruction : out std_logic_vector(11 downto 0)
    );
end entity;

architecture rtl of micro_control_rom is
    type rom_t is array (0 to 15) of std_logic_vector(11 downto 0);
    -- Bits: [11] stop, [10] conditional jump, [9] datapath enable,
    -- [8] memory write, [7:4] jump target, [3:0] operation select.
    constant contents : rom_t := (
        0 => x"201", -- Enable datapath operation 1.
        1 => x"002", -- Operation 2.
        2 => x"443", -- Conditional jump to address 4, operation 3.
        3 => x"004", -- Operation 4 on the fall-through path.
        4 => x"105", -- Memory write, operation 5.
        5 => x"800", -- Stop.
        others => x"800"
    );
begin
    microinstruction <= contents(to_integer(unsigned(address)));
end architecture;
