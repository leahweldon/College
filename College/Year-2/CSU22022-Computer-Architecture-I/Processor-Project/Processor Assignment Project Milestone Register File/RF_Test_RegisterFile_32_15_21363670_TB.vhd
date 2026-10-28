library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RF_Test_RegisterFile_32_15_21363670_TB is
end RF_Test_RegisterFile_32_15_21363670_TB;

architecture Test of RF_Test_RegisterFile_32_15_21363670_TB is
    signal clk : std_logic := '0';
    signal mode : std_logic_vector(1 downto 0) := "10";
    signal data : std_logic_vector(31 downto 0) := x"21363670";
    signal dr, sa, sb : std_logic_vector(4 downto 0) := (others => '0');
    signal ta, tb, td : std_logic_vector(3 downto 0) := (others => '0');
    signal rw : std_logic := '0';
begin
    uut : entity work.RF_Test_RegisterFile_32_15_21363670
        port map (A_B_DataIN_Test => mode, D_Test => data,
                  Clock_Test => clk, DR_Test => dr, RW_Test => rw,
                  SA_Test => sa, SB_Test => sb, TA_Test => ta,
                  TB_Test => tb, TD_Test => td);
    process
    begin
        wait for 20 ns;
        rw <= '1';
        for i in 0 to 2 loop
            mode <= "10";
            clk <= '0'; wait for 20 ns;
            clk <= '1'; wait for 20 ns;
            clk <= '0'; wait for 20 ns;
            mode <= "00";
            wait for 20 ns;
            mode <= "01";
            wait for 20 ns;
        end loop;
        report "Register-file adapter test completed" severity note;
        wait;
    end process;
end Test;
