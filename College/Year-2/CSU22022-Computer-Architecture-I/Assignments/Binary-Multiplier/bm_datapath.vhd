library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bm_datapath is
    port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        load       : in  std_logic;
        advance    : in  std_logic;
        operand_a  : in  std_logic_vector(4 downto 0);
        operand_b  : in  std_logic_vector(4 downto 0);
        product    : out std_logic_vector(9 downto 0)
    );
end entity;

architecture rtl of bm_datapath is
    signal accumulator : unsigned(9 downto 0) := (others => '0');
    signal multiplicand : unsigned(9 downto 0) := (others => '0');
    signal multiplier : unsigned(4 downto 0) := (others => '0');
begin
    product <= std_logic_vector(accumulator);
    process(clk, reset)
    begin
        if reset = '1' then
            accumulator <= (others => '0');
            multiplicand <= (others => '0');
            multiplier <= (others => '0');
        elsif rising_edge(clk) then
            if load = '1' then
                accumulator <= (others => '0');
                multiplicand <= resize(unsigned(operand_a), 10);
                multiplier <= unsigned(operand_b);
            elsif advance = '1' then
                if multiplier(0) = '1' then
                    accumulator <= accumulator + multiplicand;
                end if;
                multiplicand <= shift_left(multiplicand, 1);
                multiplier <= shift_right(multiplier, 1);
            end if;
        end if;
    end process;
end architecture;
