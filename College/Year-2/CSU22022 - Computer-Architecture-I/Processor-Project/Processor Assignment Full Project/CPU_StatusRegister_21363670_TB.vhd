library ieee;
use ieee.std_logic_1164.all;
entity CPU_StatusRegister_21363670_TB is end entity;
architecture test of CPU_StatusRegister_21363670_TB is
    signal Clock,C_Flag,Reset_C,N_Flag,LoadFlags,Reset_N,V_Flag,Reset_V,Z_Flag,Reset_Z : std_logic := '0';
    signal StatusVector : std_logic_vector(3 downto 0);
begin
    dut: entity work.CPU_StatusRegister_21363670 port map (
        Clock=>Clock,C_Flag=>C_Flag,Reset_C=>Reset_C,N_Flag=>N_Flag,
        LoadFlags=>LoadFlags,Reset_N=>Reset_N,V_Flag=>V_Flag,Reset_V=>Reset_V,
        Z_Flag=>Z_Flag,Reset_Z=>Reset_Z,StatusVector=>StatusVector);
    process
    begin
        wait for 1 ns; assert StatusVector="0000" severity failure;
        C_Flag <= '1'; N_Flag <= '1'; V_Flag <= '1'; Z_Flag <= '1';
        LoadFlags <= '1'; Clock <= '1'; wait for 1 ns;
        assert StatusVector="1111" report "Flag load mismatch" severity failure;
        Clock <= '0'; LoadFlags <= '0'; C_Flag <= '0'; N_Flag <= '0'; V_Flag <= '0'; Z_Flag <= '0';
        wait for 1 ns; Clock <= '1'; wait for 1 ns;
        assert StatusVector="1111" report "Flag hold mismatch" severity failure;
        Clock <= '0'; Reset_C <= '1'; Reset_N <= '1'; wait for 1 ns; Clock <= '1'; wait for 1 ns;
        assert StatusVector="0101" report "Individual reset mismatch" severity failure;
        Clock <= '0'; Reset_C <= '0'; Reset_N <= '0'; Reset_V <= '1'; Reset_Z <= '1';
        wait for 1 ns; Clock <= '1'; wait for 1 ns;
        assert StatusVector="0000" report "Flag clear mismatch" severity failure;
        report "CPU_StatusRegister tests completed" severity note;
        wait;
    end process;
end architecture;
