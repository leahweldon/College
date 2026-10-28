library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_Mux2_17Bit_21363670 is
    port (
        In0 : in std_logic_vector(16 downto 0); In1 : in std_logic_vector(16 downto 0); Sel : in std_logic; Z : out std_logic_vector(16 downto 0)
    );
end entity;

architecture rtl of CPU_Mux2_17Bit_21363670 is
begin
    Z <= In0 when Sel = '0' else In1 when Sel = '1' else (others => '0');
end architecture;
