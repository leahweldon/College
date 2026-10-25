library ieee;
use ieee.std_logic_1164.all;

entity tb_cpu_word_ram is
end entity;

architecture test of tb_cpu_word_ram is
    signal clk, write_en : std_logic := '0';
    signal address : std_logic_vector(2 downto 0) := (others => '0');
    signal write_data, read_data : std_logic_vector(31 downto 0) := (others => '0');
begin
    dut : entity work.cpu_word_ram
        generic map (ADDR_WIDTH => 3, DATA_WIDTH => 32)
        port map (clk => clk, write_en => write_en,
                  address => address, write_data => write_data, read_data => read_data);
    process
    begin
        wait for 1 ns;
        assert read_data = x"00000000" report "Initial RAM value incorrect" severity failure;
        write_en <= '1'; address <= "011"; write_data <= x"CAFEBABE";
        wait for 2 ns; clk <= '1'; wait for 2 ns; clk <= '0';
        wait for 1 ns;
        assert read_data = x"CAFEBABE" report "RAM write/read incorrect" severity failure;
        address <= "100"; wait for 1 ns;
        assert read_data = x"00000000" report "Independent RAM address incorrect" severity failure;
        write_en <= '0'; clk <= '1'; wait for 1 ns; clk <= '0';
        address <= "011"; wait for 1 ns;
        assert read_data = x"CAFEBABE" report "RAM retention incorrect" severity failure;
        report "cpu_word_ram checks passed" severity note;
        wait;
    end process;
end architecture;
