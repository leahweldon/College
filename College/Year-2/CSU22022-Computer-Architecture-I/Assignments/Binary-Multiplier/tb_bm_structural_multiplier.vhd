library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.all;

entity tb_bm_structural_multiplier is
end entity;

architecture test of tb_bm_structural_multiplier is
    signal clk       : std_logic := '0';
    signal reset     : std_logic := '0';
    signal start     : std_logic := '0';
    signal operand_a : std_logic_vector(4 downto 0) := (others => '0');
    signal operand_b : std_logic_vector(4 downto 0) := (others => '0');
    signal product   : std_logic_vector(9 downto 0);
    signal busy      : std_logic;
    signal done      : std_logic;
begin
    clk <= not clk after 5 ns;

    dut : entity work.bm_structural_multiplier
        port map (
            clk => clk, reset => reset, start => start,
            operand_a => operand_a, operand_b => operand_b,
            product => product, busy => busy, done => done
        );

    process
    begin
        reset <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;
        assert product = std_logic_vector(to_unsigned(0, 10))
            report "reset did not clear product" severity failure;
        assert busy = '0' and done = '0'
            report "reset did not clear status" severity failure;
        reset <= '0';

        for a in 0 to 31 loop
            for b in 0 to 31 loop
                operand_a <= std_logic_vector(to_unsigned(a, 5));
                operand_b <= std_logic_vector(to_unsigned(b, 5));
                start <= '1';
                wait until rising_edge(clk);
                wait for 1 ns;
                assert busy = '1' and done = '0'
                    report "multiplier did not start" severity failure;
                start <= '0';
                for cycle in 1 to 5 loop
                    wait until rising_edge(clk);
                    wait for 1 ns;
                    if cycle < 5 then
                        assert busy = '1' and done = '0'
                            report "multiplier finished early" severity failure;
                    end if;
                end loop;
                assert busy = '0' and done = '1'
                    report "multiplier did not finish on fifth cycle" severity failure;
                assert unsigned(product) = to_unsigned(a * b, 10)
                    report "product mismatch: a=" & integer'image(a) &
                           " b=" & integer'image(b) severity failure;
                wait until rising_edge(clk);
                wait for 1 ns;
                assert done = '0' and busy = '0'
                    report "done must be one clock long" severity failure;
                assert unsigned(product) = to_unsigned(a * b, 10)
                    report "idle product retention failed" severity failure;
            end loop;
        end loop;
        report "PASS: all 1024 unsigned 5x5 products" severity note;
        finish;
        wait;
    end process;
end architecture;
