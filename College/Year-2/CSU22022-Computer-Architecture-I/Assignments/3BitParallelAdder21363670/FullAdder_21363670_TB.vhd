library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity FullAdder_21363670_TB is
end entity;

architecture simulation of FullAdder_21363670_TB is
    signal a, b, carry_in, sum, carry_out : std_logic := '0';
begin
    dut : entity work.FullAdder_21363670
        port map (a => a, b => b, carry_in => carry_in,
                  sum => sum, carry_out => carry_out);
    process
        variable expected : integer;
    begin
        for i in 0 to 7 loop
            if i / 4 = 0 then a <= '0'; else a <= '1'; end if;
            if (i / 2) mod 2 = 0 then b <= '0'; else b <= '1'; end if;
            if i mod 2 = 0 then carry_in <= '0'; else carry_in <= '1'; end if;
            wait for 1 ns;
            expected := i / 4 + (i / 2) mod 2 + i mod 2;
            if expected mod 2 = 0 then
                assert sum = '0' report "Full adder sum mismatch" severity failure;
            else
                assert sum = '1' report "Full adder sum mismatch" severity failure;
            end if;
            if expected >= 2 then
                assert carry_out = '1' report "Full adder carry mismatch" severity failure;
            else
                assert carry_out = '0' report "Full adder carry mismatch" severity failure;
            end if;
        end loop;
        report "Full adder exhaustive checks passed" severity note;
        wait;
    end process;
end architecture;
