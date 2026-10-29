library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity CPU_SMux_21363670_TB is end entity;
architecture test of CPU_SMux_21363670_TB is
    signal C_Flag,N,Not_C_Flag,Not_Z_Flag,One,V_Flag,Z_Flag,Zero,CAR : std_logic := '0'; signal MS : std_logic_vector(2 downto 0);
begin
    dut: entity work.CPU_SMux_21363670 port map(C_Flag=>C_Flag,MS=>MS,N=>N,Not_C_Flag=>Not_C_Flag,Not_Z_Flag=>Not_Z_Flag,One=>One,V_Flag=>V_Flag,Z_Flag=>Z_Flag,Zero=>Zero,CAR=>CAR);
    process
    begin
        wait for 2 ns;
        One <= '1'; MS <= "001"; wait for 2 ns; assert CAR = '1' severity failure; MS <= "000"; wait for 2 ns; assert CAR = '0' severity failure;
        report "CPU_SMux tests completed" severity note;
        wait;
    end process;
end architecture;
