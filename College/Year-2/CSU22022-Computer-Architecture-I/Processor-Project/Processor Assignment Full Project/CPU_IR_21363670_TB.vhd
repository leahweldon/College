library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_IR_21363670_TB is end entity;
architecture test of CPU_IR_21363670_TB is
    signal Clock,IL : std_logic := '0'; signal Instruction : std_logic_vector(31 downto 0) := (others => '0'); signal DR,SA,SB : std_logic_vector(4 downto 0); signal Opcode : std_logic_vector(16 downto 0);
begin
    dut: entity work.CPU_IR_21363670 port map(Clock=>Clock,IL=>IL,Instruction=>Instruction,DR=>DR,SA=>SA,SB=>SB,Opcode=>Opcode);
    process
    begin
        wait for 2 ns;
        Instruction <= x"ABCD1234"; IL <= '1'; Clock <= '1'; wait for 2 ns; assert DR = Instruction(14 downto 10) and SA = Instruction(9 downto 5) and SB = Instruction(4 downto 0) and Opcode = Instruction(31 downto 15) severity failure;
        report "CPU_IR tests completed" severity note;
        wait;
    end process;
end architecture;
