library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity RF_RegisterFile_32_15_21363670_TB is
end RF_RegisterFile_32_15_21363670_TB;

architecture Test of RF_RegisterFile_32_15_21363670_TB is
    signal clk : std_logic := '0';
    signal sa, sb, dr : std_logic_vector(4 downto 0) := (others => '0');
    signal ta, tb, td : std_logic_vector(3 downto 0) := (others => '0');
    signal rw : std_logic := '0';
    signal data_in : std_logic_vector(31 downto 0) := (others => '0');
    signal a_out, b_out : std_logic_vector(31 downto 0);
begin
    uut : entity work.RF_RegisterFile_32_15_21363670
        port map (
            SA => sa, SB => sb,
            dr_00 => dr(0), dr_01 => dr(1), dr_02 => dr(2),
            dr_03 => dr(3), dr_04 => dr(4),
            RW => rw, Clk => clk, D => data_in,
            TA => ta, TB => tb,
            tdr_00 => td(0), tdr_01 => td(1),
            tdr_02 => td(2), tdr_03 => td(3),
            a16out => a_out, b16out => b_out
        );

    process
        variable expected : std_logic_vector(31 downto 0);
    begin
        -- General-purpose register bank: destination select 0.
        td <= (others => '0');
        ta <= (others => '0');
        tb <= (others => '0');
        rw <= '1';
        for index in 0 to 31 loop
            dr <= std_logic_vector(to_unsigned(index, 5));
            expected := std_logic_vector(to_unsigned(4096 + index * 29, 32));
            data_in <= expected;
            wait for 2 ns;
            clk <= '1';
            wait for 2 ns;
            clk <= '0';
            wait for 2 ns;
        end loop;
        rw <= '0';
        for index in 0 to 31 loop
            expected := std_logic_vector(to_unsigned(4096 + index * 29, 32));
            sa <= std_logic_vector(to_unsigned(index, 5));
            sb <= std_logic_vector(to_unsigned(index, 5));
            wait for 2 ns;
            assert a_out = expected
                report "Register bank output A mismatch at register " & integer'image(index)
                severity failure;
            assert b_out = expected
                report "Register bank output B mismatch at register " & integer'image(index)
                severity failure;
        end loop;

        -- Disabled writes must preserve the contents of the selected register.
        dr <= std_logic_vector(to_unsigned(7, 5));
        sa <= std_logic_vector(to_unsigned(7, 5));
        sb <= std_logic_vector(to_unsigned(7, 5));
        data_in <= x"DEADBEEF";
        wait for 2 ns;
        clk <= '1';
        wait for 2 ns;
        assert a_out = std_logic_vector(to_unsigned(4096 + 7 * 29, 32))
            report "Write-disable check failed" severity failure;
        clk <= '0';

        -- Temporary bank: destination selects 1 through 15.
        rw <= '1';
        for index in 1 to 15 loop
            td <= std_logic_vector(to_unsigned(index, 4));
            expected := std_logic_vector(to_unsigned(16384 + index * 31, 32));
            data_in <= expected;
            wait for 2 ns;
            clk <= '1';
            wait for 2 ns;
            clk <= '0';
            wait for 2 ns;
        end loop;
        rw <= '0';
        for index in 1 to 15 loop
            expected := std_logic_vector(to_unsigned(16384 + index * 31, 32));
            ta <= std_logic_vector(to_unsigned(index, 4));
            tb <= std_logic_vector(to_unsigned(index, 4));
            wait for 2 ns;
            assert a_out = expected
                report "Temporary bank output A mismatch at register " & integer'image(index)
                severity failure;
            assert b_out = expected
                report "Temporary bank output B mismatch at register " & integer'image(index)
                severity failure;
        end loop;

        -- Confirm general and temporary write paths remain isolated.
        ta <= (others => '0');
        tb <= (others => '0');
        sa <= std_logic_vector(to_unsigned(7, 5));
        sb <= std_logic_vector(to_unsigned(7, 5));
        td <= std_logic_vector(to_unsigned(5, 4));
        dr <= std_logic_vector(to_unsigned(7, 5));
        data_in <= x"13579BDF";
        rw <= '1';
        wait for 2 ns;
        clk <= '1'; wait for 2 ns;
        clk <= '0'; wait for 2 ns;
        assert a_out = std_logic_vector(to_unsigned(4096 + 7 * 29, 32))
            report "Temporary write altered general register 7" severity failure;
        ta <= std_logic_vector(to_unsigned(5, 4));
        tb <= std_logic_vector(to_unsigned(5, 4));
        wait for 2 ns;
        assert a_out = x"13579BDF" and b_out = x"13579BDF"
            report "Temporary register 5 write or read failed" severity failure;
        td <= (others => '0');
        data_in <= x"2468ACE0";
        ta <= (others => '0');
        tb <= (others => '0');
        wait for 2 ns;
        clk <= '1'; wait for 2 ns;
        clk <= '0'; wait for 2 ns;
        ta <= std_logic_vector(to_unsigned(5, 4));
        tb <= std_logic_vector(to_unsigned(5, 4));
        wait for 2 ns;
        assert a_out = x"13579BDF" and b_out = x"13579BDF"
            report "General-purpose write altered temporary register 5" severity failure;
        ta <= (others => '0');
        tb <= (others => '0');
        wait for 2 ns;
        assert a_out = x"2468ACE0" and b_out = x"2468ACE0"
            report "General-purpose register 7 write or read failed" severity failure;
        report "RF_EXHAUSTIVE_COMPLETE" severity note;
        wait;
    end process;
end Test;
