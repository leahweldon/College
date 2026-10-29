library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DP_Datapath_21363670_TB is
end DP_Datapath_21363670_TB;

architecture Test of DP_Datapath_21363670_TB is
    signal clk : std_logic := '0';
    signal sa, sb, dr : std_logic_vector(4 downto 0) := (others => '0');
    signal ta, tb, td : std_logic_vector(3 downto 0) := (others => '0');
    signal rw, mb, md : std_logic := '0';
    signal fs : std_logic_vector(4 downto 0) := (others => '0');
    signal ir_in, data_in : std_logic_vector(31 downto 0) := (others => '0');
    signal data_out, add : std_logic_vector(31 downto 0);
    signal c, v, n, z : std_logic;
begin
    uut : entity work.DP_Datapath_21363670
        port map (SA => sa, SB => sb, DR => dr, RW => rw, Clk => clk,
                  TA => ta, TB => tb, TD => td, IR_IN => ir_in,
                  MB => mb, DATA_IN => data_in, MD => md, FS => fs,
                  DATA_OUT => data_out, C => c, V => v, N => n,
                  Z => z, ADD => add);
    process
    begin
        ir_in <= x"1234ABCD";
        mb <= '1';
        wait for 100 ns;
        assert data_out = x"1234ABCD"
            report "Immediate operand bypass failed" severity failure;
        ir_in <= x"00000000";
        wait for 100 ns;
        assert data_out = x"00000000"
            report "Zero immediate bypass failed" severity failure;
        ir_in <= x"FFFFFFFF";
        wait for 100 ns;
        assert data_out = x"FFFFFFFF"
            report "All-ones immediate bypass failed" severity failure;
        report "DP_Datapath_21363670_TB completed" severity note;
        wait;
    end process;
end Test;
