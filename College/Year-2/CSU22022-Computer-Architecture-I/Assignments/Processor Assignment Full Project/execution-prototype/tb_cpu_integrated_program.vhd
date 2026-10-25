library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cpu_integrated_program is end entity;

architecture sim of tb_cpu_integrated_program is
    signal clk : std_logic := '0';
    signal reset : std_logic := '1';
    signal pc : std_logic_vector(7 downto 0);
    signal halted, illegal : std_logic;
    signal debug_address : std_logic_vector(4 downto 0) := (others => '0');
    signal debug_register : std_logic_vector(31 downto 0);
    signal debug_memory_address : std_logic_vector(7 downto 0) := (others => '0');
    signal debug_memory : std_logic_vector(31 downto 0);
begin
    clk <= not clk after 5 ns;
    dut : entity work.cpu_integrated_program
        port map (
            clk => clk, reset => reset, pc => pc, halted => halted,
            illegal => illegal, debug_address => debug_address,
            debug_register => debug_register,
            debug_memory_address => debug_memory_address, debug_memory => debug_memory
        );
    process
    begin
        wait for 12 ns;
        assert pc = x"00" report "PC did not reset" severity failure;
        reset <= '0';
        wait for 81 ns;
        debug_address <= std_logic_vector(to_unsigned(4, 5));
        debug_memory_address <= x"03";
        wait for 1 ns;
        assert debug_register = x"00000013" report "Expected result 19 in register 4" severity failure;
        assert debug_memory = x"0000000C" report "Expected stored result 12" severity failure;
        assert halted = '1' report "Expected halt" severity failure;
        assert illegal = '0' report "Unexpected illegal opcode" severity failure;
        assert pc = x"08" report "Unexpected terminal PC" severity failure;
        wait for 20 ns;
        assert pc = x"08" report "PC changed after halt" severity failure;
        reset <= '1';
        wait for 12 ns;
        assert pc = x"00" and halted = '0' report "Reset after halt failed" severity failure;
        debug_address <= std_logic_vector(to_unsigned(4, 5));
        wait for 1 ns;
        assert debug_register = x"00000000" report "Register was not cleared" severity failure;
        report "Integrated ROM programme checks passed" severity note;
        wait;
    end process;
end architecture;
