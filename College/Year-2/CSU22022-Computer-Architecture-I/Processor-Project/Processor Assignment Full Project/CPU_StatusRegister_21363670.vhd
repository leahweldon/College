library ieee;
use ieee.std_logic_1164.all;
entity CPU_StatusRegister_21363670 is
    port (Clock : in std_logic; C_Flag : in std_logic; Reset_C : in std_logic;
          N_Flag : in std_logic; LoadFlags : in std_logic; Reset_N : in std_logic;
          V_Flag : in std_logic; Reset_V : in std_logic; Z_Flag : in std_logic;
          Reset_Z : in std_logic; StatusVector : out std_logic_vector(3 downto 0));
end entity;
architecture rtl of CPU_StatusRegister_21363670 is
    signal flags : std_logic_vector(3 downto 0) := (others => '0');
begin
    StatusVector <= flags;
    process(Clock)
    begin
        if rising_edge(Clock) then
            if Reset_C = '1' then flags(3) <= '0';
            elsif LoadFlags = '1' then flags(3) <= C_Flag; end if;
            if Reset_V = '1' then flags(2) <= '0';
            elsif LoadFlags = '1' then flags(2) <= V_Flag; end if;
            if Reset_N = '1' then flags(1) <= '0';
            elsif LoadFlags = '1' then flags(1) <= N_Flag; end if;
            if Reset_Z = '1' then flags(0) <= '0';
            elsif LoadFlags = '1' then flags(0) <= Z_Flag; end if;
        end if;
    end process;
end architecture;
