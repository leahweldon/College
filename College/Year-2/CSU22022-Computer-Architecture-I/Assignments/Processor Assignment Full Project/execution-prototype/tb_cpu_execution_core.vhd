library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cpu_execution_core is
end entity;

architecture sim of tb_cpu_execution_core is
    signal clk : std_logic := '0';
    signal reset : std_logic := '1';
    signal instruction : std_logic_vector(31 downto 0) := (others => '0');
    signal pc : std_logic_vector(7 downto 0);
    signal halted, illegal : std_logic;
    signal debug_address : std_logic_vector(4 downto 0) := (others => '0');
    signal debug_register : std_logic_vector(31 downto 0);
    signal debug_memory_address : std_logic_vector(7 downto 0) := (others => '0');
    signal debug_memory : std_logic_vector(31 downto 0);
    type program_t is array (0 to 7) of std_logic_vector(31 downto 0);
    function encode(op, rd, ra, rb, imm : natural) return std_logic_vector is
        variable word_value : unsigned(31 downto 0) := (others => '0');
    begin
        word_value(30 downto 26) := to_unsigned(op, 5);
        word_value(25 downto 21) := to_unsigned(rd, 5);
        word_value(20 downto 16) := to_unsigned(ra, 5);
        word_value(15 downto 11) := to_unsigned(rb, 5);
        word_value(10 downto 0) := to_unsigned(imm, 11);
        return std_logic_vector(word_value);
    end;
    constant program : program_t := (
        0 => encode(2, 1, 0, 0, 7),
        1 => encode(2, 2, 1, 0, 5),
        2 => encode(4, 0, 0, 2, 3),
        3 => encode(3, 3, 0, 0, 3),
        4 => encode(1, 4, 3, 1, 0),
        5 => encode(5, 0, 0, 0, 7),
        6 => encode(2, 4, 0, 0, 99),
        7 => encode(6, 0, 0, 0, 0)
    );
begin
    clk <= not clk after 5 ns;
    instruction <= program(to_integer(unsigned(pc))) when unsigned(pc) <= 7 else (others => '1');
    dut : entity work.cpu_execution_core
        port map (clk=>clk, reset=>reset, instruction=>instruction,
            pc=>pc, halted=>halted, illegal=>illegal,
            debug_address=>debug_address, debug_register=>debug_register,
            debug_memory_address=>debug_memory_address, debug_memory=>debug_memory);
    process
    begin
        wait for 12 ns;
        reset <= '0';
        wait for 81 ns;
        debug_address <= std_logic_vector(to_unsigned(4,5));
        debug_memory_address <= std_logic_vector(to_unsigned(3,8));
        wait for 1 ns;
        assert debug_register = x"00000013" report "Register arithmetic failed" severity failure;
        assert debug_memory = x"0000000C" report "Store/load failed" severity failure;
        assert halted = '1' report "HALT failed" severity failure;
        assert illegal = '0' report "Unexpected illegal instruction" severity failure;
        assert pc = x"08" report "Branch or halt PC failed" severity failure;
        wait for 20 ns;
        assert pc = x"08" report "PC advanced after halt" severity failure;
        report "CPU execution integration passed" severity note;
        wait;
    end process;
end architecture;
