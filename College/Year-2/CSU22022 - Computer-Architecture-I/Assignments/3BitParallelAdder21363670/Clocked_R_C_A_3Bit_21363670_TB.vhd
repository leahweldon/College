library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Clocked_R_C_A_3Bit_21363670_TB is
end entity;

architecture simulation of Clocked_R_C_A_3Bit_21363670_TB is
    signal clk, reset, enable, carry_in, carry_out : std_logic := '0';
    signal a, b, sum : std_logic_vector(2 downto 0) := (others => '0');
begin
    dut : entity work.Clocked_R_C_A_3Bit_21363670
        port map (clk => clk, reset => reset, enable => enable,
                  a => a, b => b, carry_in => carry_in,
                  sum => sum, carry_out => carry_out);
    process
        variable expected : integer;
    begin
        reset <= '1';
        wait for 2 ns;
        clk <= '1';
        wait for 2 ns;
        assert sum = "000" and carry_out = '0'
            report "Reset failed" severity failure;
        clk <= '0'; reset <= '0'; enable <= '1';
        for x in 0 to 7 loop
            for y in 0 to 7 loop
                for c in 0 to 1 loop
                    a <= std_logic_vector(to_unsigned(x, 3));
                    b <= std_logic_vector(to_unsigned(y, 3));
                    if c = 0 then carry_in <= '0'; else carry_in <= '1'; end if;
                    wait for 2 ns;
                    clk <= '1';
                    wait for 2 ns;
                    expected := x + y + c;
                    assert unsigned(sum) = to_unsigned(expected mod 8, 3)
                        report "Clocked adder sum mismatch" severity failure;
                    if expected >= 8 then
                        assert carry_out = '1' report "Clocked adder carry mismatch" severity failure;
                    else
                        assert carry_out = '0' report "Clocked adder carry mismatch" severity failure;
                    end if;
                    clk <= '0';
                    wait for 1 ns;
                end loop;
            end loop;
        end loop;
        enable <= '0'; a <= "111"; b <= "111"; carry_in <= '1';
        wait for 2 ns; clk <= '1'; wait for 2 ns;
        assert sum = "111" and carry_out = '1'
            report "Disabled register did not hold" severity failure;
        report "Clocked adder exhaustive checks passed" severity note;
        wait;
    end process;
end architecture;
