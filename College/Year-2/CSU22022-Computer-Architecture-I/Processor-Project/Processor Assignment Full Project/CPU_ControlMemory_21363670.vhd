library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_ControlMemory_21363670 is
  port (
    Address : in std_logic_vector(16 downto 0);
    NA : out std_logic_vector(16 downto 0);
    MS : out std_logic_vector(2 downto 0);
    MC, IL, PI, PL : out std_logic;
    TD, TA, TB : out std_logic_vector(3 downto 0);
    MB : out std_logic;
    FS : out std_logic_vector(4 downto 0);
    MD, RW, MM, MW, RV, RC, RN, RZ, FL : out std_logic
  );
end entity;

architecture rtl of CPU_ControlMemory_21363670 is
  subtype micro_word is std_logic_vector(50 downto 0);
  type micro_store is array(0 to 127) of micro_word;
  function encode(
    next_address : natural := 0;
    branch_selector : natural := 0;
    memory_control : std_logic := '0';
    instruction_load : std_logic := '0';
    pc_increment : std_logic := '0';
    pc_load : std_logic := '0';
    destination : natural := 0;
    operand_a : natural := 0;
    operand_b : natural := 0;
    immediate_select : std_logic := '0';
    function_select : natural := 0;
    memory_data_select : std_logic := '0';
    register_write : std_logic := '0';
    memory_mux : std_logic := '0';
    memory_write : std_logic := '0';
    reset_overflow : std_logic := '0';
    reset_carry : std_logic := '0';
    reset_negative : std_logic := '0';
    reset_zero : std_logic := '0';
    flag_load : std_logic := '0'
  ) return micro_word is
    variable word_value : micro_word := (others => '0');
  begin
    word_value(50 downto 34) := std_logic_vector(to_unsigned(next_address, 17));
    word_value(33 downto 31) := std_logic_vector(to_unsigned(branch_selector, 3));
    word_value(30) := memory_control;
    word_value(29) := instruction_load;
    word_value(28) := pc_increment;
    word_value(27) := pc_load;
    word_value(26 downto 23) := std_logic_vector(to_unsigned(destination, 4));
    word_value(22 downto 19) := std_logic_vector(to_unsigned(operand_a, 4));
    word_value(18 downto 15) := std_logic_vector(to_unsigned(operand_b, 4));
    word_value(14) := immediate_select;
    word_value(13 downto 9) := std_logic_vector(to_unsigned(function_select, 5));
    word_value(8) := memory_data_select;
    word_value(7) := register_write;
    word_value(6) := memory_mux;
    word_value(5) := memory_write;
    word_value(4) := reset_overflow;
    word_value(3) := reset_carry;
    word_value(2) := reset_negative;
    word_value(1) := reset_zero;
    word_value(0) := flag_load;
    return word_value;
  end function;

  constant rom : micro_store := (
    0 => encode(next_address => 1, instruction_load => '1', pc_increment => '1'),
    1 => encode(next_address => 2, branch_selector => 1),
    2 => encode(next_address => 0, register_write => '1', flag_load => '1'),
    3 => encode(next_address => 0, memory_data_select => '1', register_write => '1'),
    4 => encode(next_address => 0, memory_write => '1'),
    5 => encode(next_address => 0, pc_load => '1'),
    70 => encode(next_address => 71, function_select => 0, flag_load => '1'),
    71 => encode(next_address => 72, function_select => 24, flag_load => '1'),
    72 => encode(next_address => 73, function_select => 1, flag_load => '1'),
    73 => encode(next_address => 74, function_select => 8, flag_load => '1'),
    74 => encode(next_address => 75, function_select => 2, flag_load => '1'),
    75 => encode(next_address => 76, function_select => 16, flag_load => '1'),
    76 => encode(next_address => 77, function_select => 3, flag_load => '1'),
    77 => encode(next_address => 78, function_select => 20, flag_load => '1'),
    78 => encode(next_address => 79, function_select => 4, flag_load => '1'),
    79 => encode(next_address => 80, function_select => 14, flag_load => '1'),
    80 => encode(next_address => 81, function_select => 7, flag_load => '1'),
    81 => encode(next_address => 82, function_select => 10, flag_load => '1'),
    82 => encode(next_address => 83, function_select => 6, flag_load => '1'),
    83 => encode(next_address => 84, function_select => 5, flag_load => '1'),
    84 => encode(next_address => 70, function_select => 12, flag_load => '1'),
    others => (others => '0')
  );
  signal control_word : micro_word;
begin
  process(all)
  begin
    control_word <= (others => '0');
    if unsigned(Address) < to_unsigned(rom'length, Address'length) then
      control_word <= rom(to_integer(unsigned(Address)));
    end if;
  end process;
  NA <= control_word(50 downto 34);
  MS <= control_word(33 downto 31);
  MC <= control_word(30);
  IL <= control_word(29);
  PI <= control_word(28);
  PL <= control_word(27);
  TD <= control_word(26 downto 23);
  TA <= control_word(22 downto 19);
  TB <= control_word(18 downto 15);
  MB <= control_word(14);
  FS <= control_word(13 downto 9);
  MD <= control_word(8);
  RW <= control_word(7);
  MM <= control_word(6);
  MW <= control_word(5);
  RV <= control_word(4);
  RC <= control_word(3);
  RN <= control_word(2);
  RZ <= control_word(1);
  FL <= control_word(0);
end architecture;
