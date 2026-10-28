library ieee;
use ieee.std_logic_1164.all;

entity CPU_Processor_21363670 is
    port (
        Clock : in std_logic;
        Reset : in std_logic;
        Instruction : in std_logic_vector(31 downto 0);
        PC : out std_logic_vector(7 downto 0);
        Halted : out std_logic;
        Illegal : out std_logic;
        DebugAddress : in std_logic_vector(4 downto 0);
        DebugRegister : out std_logic_vector(31 downto 0);
        DebugMemoryAddress : in std_logic_vector(7 downto 0);
        DebugMemory : out std_logic_vector(31 downto 0)
    );
end entity;

architecture structural of CPU_Processor_21363670 is
begin
    core : entity work.cpu_execution_core
        port map (
            clk => Clock, reset => Reset, instruction => Instruction,
            pc => PC, halted => Halted, illegal => Illegal,
            debug_address => DebugAddress, debug_register => DebugRegister,
            debug_memory_address => DebugMemoryAddress, debug_memory => DebugMemory
        );
end architecture;
