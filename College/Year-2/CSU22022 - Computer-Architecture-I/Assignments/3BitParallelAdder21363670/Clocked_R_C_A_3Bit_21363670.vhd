library ieee;
use ieee.std_logic_1164.all;

entity Clocked_R_C_A_3Bit_21363670 is
    port (clk, reset, enable : in std_logic;
          a, b : in std_logic_vector(2 downto 0);
          carry_in : in std_logic;
          sum : out std_logic_vector(2 downto 0);
          carry_out : out std_logic);
end entity;

architecture rtl of Clocked_R_C_A_3Bit_21363670 is
    signal add_sum : std_logic_vector(2 downto 0);
    signal add_carry : std_logic;
    signal sum_reg : std_logic_vector(2 downto 0) := (others => '0');
    signal carry_reg : std_logic := '0';
begin
    adder : entity work.RippleCarryAdder3Bit_21363670
        port map(a => a, b => b, carry_in => carry_in,
                 sum => add_sum, carry_out => add_carry);
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                sum_reg <= (others => '0');
                carry_reg <= '0';
            elsif enable = '1' then
                sum_reg <= add_sum;
                carry_reg <= add_carry;
            end if;
        end if;
    end process;
    sum <= sum_reg;
    carry_out <= carry_reg;
end architecture;
