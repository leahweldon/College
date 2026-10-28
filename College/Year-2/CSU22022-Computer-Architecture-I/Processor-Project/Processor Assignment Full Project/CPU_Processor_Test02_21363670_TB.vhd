library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CPU_Processor_Test02_21363670_TB is
end entity;

architecture test of CPU_Processor_Test02_21363670_TB is
    signal Clock : std_logic := '0';
    signal Reset : std_logic := '1';
    signal PC : std_logic_vector(7 downto 0);
    signal Instruction : std_logic_vector(31 downto 0);
    signal Halted, Illegal : std_logic;
    signal RegisterValue, MemoryValue : std_logic_vector(31 downto 0);
begin
    program : entity work.CPU_Processor_Test02_21363670
        port map (Address => PC, Instruction => Instruction);
    dut : entity work.CPU_Processor_21363670
        port map (
            Clock => Clock, Reset => Reset, Instruction => Instruction,
            PC => PC, Halted => Halted, Illegal => Illegal,
            DebugAddress => std_logic_vector(to_unsigned(2,5)),
            DebugRegister => RegisterValue,
            DebugMemoryAddress => (others => '0'), DebugMemory => MemoryValue
        );
    process
    begin
        Clock <= '0'; wait for 5 ns;
        Clock <= '1'; wait for 5 ns;
        Clock <= '0'; Reset <= '0'; wait for 5 ns;
        for i in 0 to 7 loop
            Clock <= '0'; wait for 5 ns;
            Clock <= '1'; wait for 5 ns;
            Clock <= '0'; wait for 5 ns;
            exit when Halted = '1' or Illegal = '1';
        end loop;
        assert Halted = '1' and Illegal = '0'
          report "program did not halt normally" severity failure;
        assert RegisterValue = std_logic_vector(to_unsigned(19,32))
          report "program register result mismatch" severity failure;
        report "processor program 02 verified" severity note;
        wait;
    end process;
end architecture;
