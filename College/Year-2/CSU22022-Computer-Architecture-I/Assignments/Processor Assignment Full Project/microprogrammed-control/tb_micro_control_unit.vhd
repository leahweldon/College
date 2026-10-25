library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_micro_control_unit is
end entity;

architecture test of tb_micro_control_unit is
    signal clk : std_logic := '0';
    signal reset : std_logic := '1';
    signal enable : std_logic := '1';
    signal condition : std_logic := '0';
    signal address : std_logic_vector(3 downto 0);
    signal operation : std_logic_vector(3 downto 0);
    signal datapath_enable, memory_write, stopped : std_logic;
    procedure tick(signal clock_signal : out std_logic) is
    begin
        clock_signal <= '0'; wait for 5 ns;
        clock_signal <= '1'; wait for 5 ns;
        clock_signal <= '0'; wait for 1 ns;
    end procedure;
begin
    dut : entity work.micro_control_unit
        port map(clk => clk, reset => reset, enable => enable,
                 condition => condition, address => address,
                 operation => operation, datapath_enable => datapath_enable,
                 memory_write => memory_write, stopped => stopped);

    process
    begin
        tick(clk);
        assert address = x"0" and stopped = '0' severity failure;
        reset <= '0';
        assert operation = x"1" and datapath_enable = '1' severity failure;
        tick(clk);
        assert address = x"1" and operation = x"2" severity failure;
        enable <= '0'; tick(clk);
        assert address = x"1" and datapath_enable = '0' severity failure;
        enable <= '1'; tick(clk);
        assert address = x"2" severity failure;
        condition <= '1'; tick(clk);
        assert address = x"4" and memory_write = '1' severity failure;
        tick(clk);
        assert address = x"5" and stopped = '0' severity failure;
        tick(clk);
        assert address = x"5" and stopped = '1' severity failure;
        assert memory_write = '0' and datapath_enable = '0' severity failure;
        reset <= '1'; tick(clk);
        assert address = x"0" and stopped = '0' severity failure;
        condition <= '0'; reset <= '0';
        tick(clk); tick(clk); tick(clk);
        assert address = x"3" severity failure;
        tick(clk);
        assert address = x"4" severity failure;
        report "micro control tests passed" severity note;
        wait;
    end process;
end architecture;
