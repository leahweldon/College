library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cpu_registers is
end entity;

architecture test of tb_cpu_registers is
    signal clk : std_logic := '0';
    signal reset : std_logic := '0';
    signal enable : std_logic := '0';
    signal load_pc : std_logic := '0';
    signal pc_data : std_logic_vector(7 downto 0) := (others => '0');
    signal pc : std_logic_vector(7 downto 0);
    signal load_ir : std_logic := '0';
    signal instruction : std_logic_vector(7 downto 0) := (others => '0');
    signal ir : std_logic_vector(7 downto 0);
begin
    pc_unit : entity work.cpu_program_counter
        generic map (WIDTH => 8)
        port map (clk => clk, reset => reset, enable => enable,
                  load => load_pc, load_data => pc_data, pc => pc);
    ir_unit : entity work.cpu_instruction_register
        generic map (WIDTH => 8)
        port map (clk => clk, reset => reset, load => load_ir,
                  instruction => instruction, ir => ir);

    process
        procedure tick is
        begin
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
            clk <= '0';
            wait for 1 ns;
        end procedure;
    begin
        reset <= '1';
        enable <= '1';
        load_ir <= '1';
        instruction <= x"A5";
        tick;
        assert pc = x"00" and ir = x"00" report "Reset must override updates" severity failure;

        reset <= '0';
        enable <= '1';
        load_ir <= '1';
        tick;
        assert pc = x"01" and ir = x"A5" report "Increment or instruction capture failed" severity failure;

        enable <= '0';
        load_ir <= '0';
        instruction <= x"3C";
        tick;
        assert pc = x"01" and ir = x"A5" report "Hold failed" severity failure;

        enable <= '1';
        load_pc <= '1';
        pc_data <= x"FE";
        load_ir <= '1';
        tick;
        assert pc = x"FE" and ir = x"3C" report "Program counter load or IR reload failed" severity failure;

        load_pc <= '0';
        load_ir <= '0';
        tick;
        assert pc = x"FF" report "Program counter increment to maximum failed" severity failure;
        tick;
        assert pc = x"00" report "Program counter wraparound failed" severity failure;

        enable <= '0';
        load_pc <= '1';
        pc_data <= x"44";
        tick;
        assert pc = x"00" report "Program counter loaded while disabled" severity failure;

        reset <= '1';
        tick;
        assert pc = x"00" and ir = x"00" report "Final reset failed" severity failure;
        report "tb_cpu_registers passed" severity note;
        wait;
    end process;
end architecture;
