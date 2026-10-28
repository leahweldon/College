library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_SMux_21363670 is
    port (
        C_Flag : in std_logic; MS : in std_logic_vector(2 downto 0); N : in std_logic;
        Not_C_Flag : in std_logic; Not_Z_Flag : in std_logic; One : in std_logic;
        V_Flag : in std_logic; Z_Flag : in std_logic; Zero : in std_logic; CAR : out std_logic
    );
end entity;

architecture rtl of CPU_SMux_21363670 is
begin
    with MS select CAR <=
        Zero when "000", One when "001", C_Flag when "010", V_Flag when "011",
        Z_Flag when "100", N when "101", Not_C_Flag when "110", Not_Z_Flag when others;
end architecture;
