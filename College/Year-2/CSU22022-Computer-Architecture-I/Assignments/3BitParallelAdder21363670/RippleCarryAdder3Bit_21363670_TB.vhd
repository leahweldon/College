library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RippleCarryAdder3Bit_21363670_TB is
end entity;

architecture simulation of RippleCarryAdder3Bit_21363670_TB is
    signal a, b, sum : std_logic_vector(2 downto 0) := (others => '0');
    signal carry_in, carry_out : std_logic := '0';
begin
    dut : entity work.RippleCarryAdder3Bit_21363670
        port map (a => a, b => b, carry_in => carry_in,
                  sum => sum, carry_out => carry_out);
    process
        variable expected : integer;
    begin
        for x in 0 to 7 loop
            for y in 0 to 7 loop
                for c in 0 to 1 loop
                    a <= std_logic_vector(to_unsigned(x, 3));
                    b <= std_logic_vector(to_unsigned(y, 3));
                    if c = 0 then carry_in <= '0'; else carry_in <= '1'; end if;
                    wait for 1 ns;
                    expected := x + y + c;
                    assert unsigned(sum) = to_unsigned(expected mod 8, 3)
                        report "Ripple adder sum mismatch" severity failure;
                    if expected >= 8 then
                        assert carry_out = '1' report "Ripple adder carry mismatch" severity failure;
                    else
                        assert carry_out = '0' report "Ripple adder carry mismatch" severity failure;
                    end if;
                end loop;
            end loop;
        end loop;
        report "Ripple adder exhaustive checks passed" severity note;
        wait;
    end process;
end architecture;
