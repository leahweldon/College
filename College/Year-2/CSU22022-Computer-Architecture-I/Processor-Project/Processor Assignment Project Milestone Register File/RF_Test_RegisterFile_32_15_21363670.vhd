library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RF_Test_RegisterFile_32_15_21363670 is
    port (
        A_B_DataIN_Test : in std_logic_vector(1 downto 0);
        D_Test : in std_logic_vector(31 downto 0);
        Clock_Test : in std_logic;
        DR_Test : in std_logic_vector(4 downto 0);
        RW_Test : in std_logic;
        SA_Test : in std_logic_vector(4 downto 0);
        SB_Test : in std_logic_vector(4 downto 0);
        TA_Test : in std_logic_vector(3 downto 0);
        TB_Test : in std_logic_vector(3 downto 0);
        TD_Test : in std_logic_vector(3 downto 0)
    );
end RF_Test_RegisterFile_32_15_21363670;

architecture Behavioral of RF_Test_RegisterFile_32_15_21363670 is
    signal a_value, b_value, write_value : std_logic_vector(31 downto 0);
begin
    write_value <= a_value when A_B_DataIN_Test = "00" else
                   b_value when A_B_DataIN_Test = "01" else
                   D_Test;

    register_bank : entity work.RF_RegisterFile_32_15_21363670
        port map (
            SA => SA_Test, SB => SB_Test,
            dr_00 => DR_Test(0), dr_01 => DR_Test(1),
            dr_02 => DR_Test(2), dr_03 => DR_Test(3),
            dr_04 => DR_Test(4),
            RW => RW_Test, Clk => Clock_Test, D => write_value,
            TA => TA_Test, TB => TB_Test,
            tdr_00 => TD_Test(0), tdr_01 => TD_Test(1),
            tdr_02 => TD_Test(2), tdr_03 => TD_Test(3),
            a16out => a_value, b16out => b_value
        );
end Behavioral;
