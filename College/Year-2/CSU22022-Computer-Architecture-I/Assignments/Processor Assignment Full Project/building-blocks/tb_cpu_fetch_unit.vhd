library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cpu_fetch_unit is
end entity;

architecture test of tb_cpu_fetch_unit is
    signal clk : std_logic := '0';
    signal reset, pc_enable, pc_load, ir_load : std_logic := '0';
    signal pc_load_data, memory_data, pc, instruction : std_logic_vector(31 downto 0) := (others => '0');
    procedure tick(signal clock : out std_logic) is
    begin
        clock <= '0'; wait for 5 ns;
        clock <= '1'; wait for 5 ns;
        clock <= '0'; wait for 1 ns;
    end procedure;
begin
    dut : entity work.cpu_fetch_unit
        port map (clk => clk, reset => reset, pc_enable => pc_enable,
                  pc_load => pc_load, pc_load_data => pc_load_data,
                  ir_load => ir_load, memory_data => memory_data,
                  pc => pc, instruction => instruction);

    process
    begin
        reset <= '1'; pc_enable <= '1'; ir_load <= '1';
        memory_data <= x"AAAAAAAA";
        tick(clk);
        assert pc = x"00000000" and instruction = x"00000000"
            report "Reset failed" severity failure;

        reset <= '0'; pc_enable <= '1'; ir_load <= '1';
        memory_data <= x"12345678";
        tick(clk);
        assert pc = x"00000001" and instruction = x"12345678"
            report "Increment/load failed" severity failure;

        pc_enable <= '0'; ir_load <= '0'; memory_data <= x"87654321";
        tick(clk);
        assert pc = x"00000001" and instruction = x"12345678"
            report "Hold failed" severity failure;

        pc_enable <= '1'; pc_load <= '1'; pc_load_data <= x"00000040";
        tick(clk);
        assert pc = x"00000040" report "PC branch load failed" severity failure;
        assert instruction = x"12345678" report "IR held incorrectly" severity failure;

        pc_load <= '0'; ir_load <= '1'; memory_data <= x"FEDCBA98";
        tick(clk);
        assert pc = x"00000041" and instruction = x"FEDCBA98"
            report "PC follow-on increment or IR reload failed" severity failure;

        report "cpu_fetch_unit checks passed" severity note;
        wait;
    end process;
end architecture;
