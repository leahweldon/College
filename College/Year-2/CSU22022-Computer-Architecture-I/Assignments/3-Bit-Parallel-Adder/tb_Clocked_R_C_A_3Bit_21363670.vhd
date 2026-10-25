library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_Clocked_R_C_A_3Bit_21363670 is
end entity;

architecture test of tb_Clocked_R_C_A_3Bit_21363670 is
    signal clk : std_logic := '0';
    signal reset : std_logic := '0';
    signal enable : std_logic := '0';
    signal a, b : std_logic_vector(2 downto 0) := (others => '0');
    signal carry_in, carry_out : std_logic := '0';
    signal sum : std_logic_vector(2 downto 0);
begin
    dut : entity work.Clocked_R_C_A_3Bit_21363670
        port map(clk => clk, reset => reset, enable => enable,
                 a => a, b => b, carry_in => carry_in,
                 sum => sum, carry_out => carry_out);

    process
        variable expected : integer;
        variable observed : integer;
    begin
        reset <= '1';
        wait for 1 ns;
        clk <= '1'; wait for 1 ns;
        assert sum = "000" and carry_out = '0'
            report "reset failed" severity failure;
        clk <= '0'; reset <= '0'; enable <= '1';
        wait for 1 ns;
        for left_operand in 0 to 7 loop
            for right_operand in 0 to 7 loop
                for cin in 0 to 1 loop
                    a <= std_logic_vector(to_unsigned(left_operand, 3));
                    b <= std_logic_vector(to_unsigned(right_operand, 3));
                    if cin = 0 then carry_in <= '0';
                    else carry_in <= '1'; end if;
                    wait for 1 ns;
                    clk <= '1'; wait for 1 ns;
                    expected := left_operand + right_operand + cin;
                    observed := to_integer(unsigned(carry_out & sum));
                    assert observed = expected
                        report "3-bit addition mismatch" severity failure;
                    clk <= '0'; wait for 1 ns;
                end loop;
            end loop;
        end loop;
        enable <= '0'; a <= "111"; b <= "111"; carry_in <= '1';
        wait for 1 ns; clk <= '1'; wait for 1 ns;
        assert sum = "111" and carry_out = '1'
            report "disabled register did not hold its previous value" severity failure;
        report "adder tests passed" severity note;
        wait;
    end process;
end architecture;
