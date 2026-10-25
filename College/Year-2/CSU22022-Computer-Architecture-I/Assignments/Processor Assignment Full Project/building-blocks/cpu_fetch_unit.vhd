library ieee;
use ieee.std_logic_1164.all;

entity cpu_fetch_unit is
    generic (WIDTH : positive := 32);
    port (
        clk          : in std_logic;
        reset        : in std_logic;
        pc_enable    : in std_logic;
        pc_load      : in std_logic;
        pc_load_data : in std_logic_vector(WIDTH - 1 downto 0);
        ir_load      : in std_logic;
        memory_data  : in std_logic_vector(WIDTH - 1 downto 0);
        pc           : out std_logic_vector(WIDTH - 1 downto 0);
        instruction  : out std_logic_vector(WIDTH - 1 downto 0)
    );
end entity;

architecture structural of cpu_fetch_unit is
begin
    u_pc : entity work.cpu_program_counter
        generic map (WIDTH => WIDTH)
        port map (clk => clk, reset => reset, enable => pc_enable,
                  load => pc_load, load_data => pc_load_data, pc => pc);

    u_ir : entity work.cpu_instruction_register
        generic map (WIDTH => WIDTH)
        port map (clk => clk, reset => reset, load => ir_load,
                  instruction => memory_data, ir => instruction);
end architecture;
