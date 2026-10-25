library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_cpu_execution_regression is
end entity;

architecture sim of tb_cpu_execution_regression is
    signal clk : std_logic := '0';
    signal reset : std_logic := '0';
    signal instruction : std_logic_vector(31 downto 0) := (others => '0');
    signal pc : std_logic_vector(7 downto 0);
    signal halted, illegal : std_logic;
    signal debug_address : std_logic_vector(4 downto 0) := (others => '0');
    signal debug_register : std_logic_vector(31 downto 0);
    signal debug_memory_address : std_logic_vector(7 downto 0) := (others => '0');
    signal debug_memory : std_logic_vector(31 downto 0);

    function encode(op, rd, ra, rb : natural; imm : integer) return std_logic_vector is
        variable word_value : unsigned(31 downto 0) := (others => '0');
    begin
        word_value(30 downto 26) := to_unsigned(op, 5);
        word_value(25 downto 21) := to_unsigned(rd, 5);
        word_value(20 downto 16) := to_unsigned(ra, 5);
        word_value(15 downto 11) := to_unsigned(rb, 5);
        word_value(10 downto 0) := unsigned(to_signed(imm, 11));
        return std_logic_vector(word_value);
    end function;
begin
    dut : entity work.cpu_execution_core
        port map (clk => clk, reset => reset, instruction => instruction,
                  pc => pc, halted => halted, illegal => illegal,
                  debug_address => debug_address, debug_register => debug_register,
                  debug_memory_address => debug_memory_address, debug_memory => debug_memory);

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
        procedure execute(op, rd, ra, rb : natural; imm : integer) is
        begin
            instruction <= encode(op, rd, ra, rb, imm);
            tick;
        end procedure;
        procedure check_register(index : natural; expected : std_logic_vector(31 downto 0)) is
        begin
            debug_address <= std_logic_vector(to_unsigned(index, 5));
            wait for 1 ns;
            assert debug_register = expected report "Register value mismatch at index " & integer'image(index) severity failure;
        end procedure;
    begin
        reset <= '1'; tick; reset <= '0';
        execute(2, 1, 0, 0, 15);
        execute(2, 2, 0, 0, 6);
        execute(1, 3, 1, 2, 0);     -- add
        check_register(3, x"00000015");
        execute(1, 4, 1, 2, 64);    -- subtract (function 1)
        check_register(4, x"00000009");
        execute(1, 5, 1, 2, 128);   -- and (function 2)
        check_register(5, x"00000006");
        execute(1, 6, 1, 2, 192);   -- or (function 3)
        check_register(6, x"0000000F");
        execute(1, 7, 1, 2, 256);   -- xor (function 4)
        check_register(7, x"00000009");
        execute(2, 8, 2, 0, -1);
        check_register(8, x"00000005");
        execute(2, 0, 1, 0, 99);
        check_register(0, x"00000000");
        execute(4, 0, 0, 8, -1);    -- store to memory address 255
        debug_memory_address <= x"FF";
        wait for 1 ns;
        assert debug_memory = x"00000005" report "Signed store offset failed" severity failure;
        execute(3, 9, 0, 0, -1);
        check_register(9, x"00000005");
        execute(1, 10, 1, 2, 320); -- unknown ALU function 5
        assert illegal = '1' report "Illegal ALU function was not detected" severity failure;
        assert pc = x"0B" report "Illegal ALU instruction advanced PC" severity failure;
        check_register(10, x"00000000");
        execute(2, 11, 0, 0, 42);
        check_register(11, x"00000000");
        reset <= '1'; tick; reset <= '0';
        assert illegal = '0' and halted = '0' and pc = x"00" report "Reset did not recover processor" severity failure;
        check_register(1, x"00000000");
        debug_memory_address <= x"FF";
        wait for 1 ns;
        assert debug_memory = x"00000000" report "Reset did not clear memory" severity failure;
        execute(31, 0, 0, 0, 0);
        assert illegal = '1' report "Invalid opcode was not detected" severity failure;
        assert pc = x"00" report "Invalid opcode advanced PC" severity failure;
        report "CPU execution regression passed" severity note;
        wait;
    end process;
end architecture;
