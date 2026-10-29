library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cpu_execution_core is
    port (
        clk : in std_logic;
        reset : in std_logic;
        instruction : in std_logic_vector(31 downto 0);
        pc : out std_logic_vector(7 downto 0);
        halted : out std_logic;
        illegal : out std_logic;
        debug_address : in std_logic_vector(4 downto 0);
        debug_register : out std_logic_vector(31 downto 0);
        debug_memory_address : in std_logic_vector(7 downto 0);
        debug_memory : out std_logic_vector(31 downto 0)
    );
end entity;

architecture rtl of cpu_execution_core is
    type registers_t is array (0 to 31) of unsigned(31 downto 0);
    type memory_t is array (0 to 255) of unsigned(31 downto 0);
    signal registers : registers_t := (others => (others => '0'));
    signal memory : memory_t := (others => (others => '0'));
    signal pc_register : unsigned(7 downto 0) := (others => '0');
    signal halt_register : std_logic := '0';
    signal illegal_register : std_logic := '0';
begin
    pc <= std_logic_vector(pc_register);
    halted <= halt_register;
    illegal <= illegal_register;
    debug_register <= std_logic_vector(registers(to_integer(unsigned(debug_address))));
    debug_memory <= std_logic_vector(memory(to_integer(unsigned(debug_memory_address))));

    process(clk)
        variable op : natural range 0 to 31;
        variable ra, rb, rd : natural range 0 to 31;
        variable address : natural range 0 to 255;
        variable operand : unsigned(31 downto 0);
        variable result_value : unsigned(31 downto 0);
        variable immediate : signed(31 downto 0);
        variable function_code : natural range 0 to 31;
    begin
        if rising_edge(clk) then
            if reset = '1' then
                registers <= (others => (others => '0'));
                memory <= (others => (others => '0'));
                pc_register <= (others => '0');
                halt_register <= '0';
                illegal_register <= '0';
            elsif halt_register = '0' and illegal_register = '0' then
                op := to_integer(unsigned(instruction(30 downto 26)));
                ra := to_integer(unsigned(instruction(20 downto 16)));
                rb := to_integer(unsigned(instruction(15 downto 11)));
                rd := to_integer(unsigned(instruction(25 downto 21)));
                immediate := resize(signed(instruction(10 downto 0)), 32);
                function_code := to_integer(unsigned(instruction(10 downto 6)));
                operand := registers(rb);
                result_value := (others => '0');
                pc_register <= pc_register + 1;
                case op is
                    when 0 => null;
                    when 1 | 2 =>
                        if op = 2 then
                            operand := unsigned(immediate);
                            function_code := 0;
                        end if;
                        case function_code is
                            when 0 => result_value := registers(ra) + operand;
                            when 1 => result_value := registers(ra) - operand;
                            when 2 => result_value := registers(ra) and operand;
                            when 3 => result_value := registers(ra) or operand;
                            when 4 => result_value := registers(ra) xor operand;
                            when others =>
                                illegal_register <= '1';
                                pc_register <= pc_register;
                        end case;
                        if function_code <= 4 and rd /= 0 then
                            registers(rd) <= result_value;
                        end if;
                    when 3 | 4 =>
                        address := to_integer(resize(registers(ra) + unsigned(immediate), 8));
                        if op = 3 then
                            if rd /= 0 then registers(rd) <= memory(address); end if;
                        else
                            memory(address) <= registers(rb);
                        end if;
                    when 5 =>
                        pc_register <= unsigned(instruction(7 downto 0));
                    when 6 => halt_register <= '1';
                    when others =>
                        illegal_register <= '1';
                        pc_register <= pc_register;
                end case;
                registers(0) <= (others => '0');
            end if;
        end if;
    end process;
end architecture;
