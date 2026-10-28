library ieee;
use ieee.std_logic_1164.all;

entity CPU_Processor_21363670_TB is
end entity;

architecture test of CPU_Processor_21363670_TB is
    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal pc : std_logic_vector(7 downto 0);
    signal halted, illegal : std_logic;
    signal r, m : std_logic_vector(31 downto 0);
begin
    dut : entity work.CPU_Processor_21363670
        port map (Clock => clk, Reset => rst, Instruction => x"18000000",
        PC => pc, Halted => halted, Illegal => illegal,
        DebugAddress => (others => '0'), DebugRegister => r,
        DebugMemoryAddress => (others => '0'), DebugMemory => m);
    process
    begin
        clk <= '1'; wait for 5 ns;
        clk <= '0'; rst <= '0'; wait for 5 ns;
        assert pc = x"00" and halted = '0'
          report "reset state incorrect" severity failure;
        clk <= '1'; wait for 5 ns;
        assert halted = '1' report "HALT was not latched" severity failure;
        assert pc = x"01" report "HALT PC increment incorrect" severity failure;
        report "processor wrapper test verified" severity note;
        wait;
    end process;
end architecture;
