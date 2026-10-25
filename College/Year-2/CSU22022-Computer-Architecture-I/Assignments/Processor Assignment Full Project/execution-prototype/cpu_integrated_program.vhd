library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cpu_integrated_program is
    port (
        clk : in std_logic;
        reset : in std_logic;
        pc : out std_logic_vector(7 downto 0);
        halted : out std_logic;
        illegal : out std_logic;
        debug_address : in std_logic_vector(4 downto 0);
        debug_register : out std_logic_vector(31 downto 0);
        debug_memory_address : in std_logic_vector(7 downto 0);
        debug_memory : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of cpu_integrated_program is
    type program_t is array (0 to 255) of std_logic_vector(31 downto 0);
    function encode(op, rd, ra, rb : natural; imm : integer) return std_logic_vector is
        variable bits : unsigned(31 downto 0) := (others => '0');
    begin
        bits(30 downto 26) := to_unsigned(op, 5);
        bits(25 downto 21) := to_unsigned(rd, 5);
        bits(20 downto 16) := to_unsigned(ra, 5);
        bits(15 downto 11) := to_unsigned(rb, 5);
        bits(10 downto 0) := unsigned(to_signed(imm, 11));
        return std_logic_vector(bits);
    end function;
    constant program : program_t := (
        0 => encode(2, 1, 0, 0, 7),
        1 => encode(2, 2, 1, 0, 5),
        2 => encode(4, 0, 0, 2, 3),
        3 => encode(3, 3, 0, 0, 3),
        4 => encode(1, 4, 3, 1, 0),
        5 => encode(5, 0, 0, 0, 7),
        6 => encode(2, 4, 0, 0, 99),
        7 => encode(6, 0, 0, 0, 0),
        others => (others => '0')
    );
    signal pc_internal : std_logic_vector(7 downto 0);
    signal instruction : std_logic_vector(31 downto 0);
begin
    instruction <= program(to_integer(unsigned(pc_internal)));
    pc <= pc_internal;
    core : entity work.cpu_execution_core
        port map (
            clk => clk, reset => reset, instruction => instruction,
            pc => pc_internal, halted => halted, illegal => illegal,
            debug_address => debug_address, debug_register => debug_register,
            debug_memory_address => debug_memory_address, debug_memory => debug_memory
        );
end architecture;
