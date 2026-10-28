library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_SignExtend_21363670 is
    port (
        Input : in std_logic_vector(9 downto 0); Output : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of CPU_SignExtend_21363670 is
begin
    Output <= std_logic_vector(resize(signed(Input), 32));
end architecture;
