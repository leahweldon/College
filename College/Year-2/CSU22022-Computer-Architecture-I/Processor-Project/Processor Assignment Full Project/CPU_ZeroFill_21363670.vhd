library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_ZeroFill_21363670 is
    port (
        SB : in std_logic_vector(4 downto 0); MuxB : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of CPU_ZeroFill_21363670 is
begin
    MuxB <= std_logic_vector(resize(unsigned(SB), 32));
end architecture;
