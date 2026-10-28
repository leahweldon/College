library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_ZeroDetection_21363670_TB is end entity;
architecture test of DP_ZeroDetection_21363670_TB is
  signal data: std_logic_vector(31 downto 0) := (others=>'0');
  signal z: std_logic;
begin
  uut: entity work.DP_ZeroDetection_21363670 port map (MUXF_to_F=>data,Z=>z);
  process
  begin
    data <= (others=>'0'); wait for 1 ns; assert z='1' severity failure;
    for bit_index in 0 to 31 loop
      data <= std_logic_vector(shift_left(to_unsigned(1,32), bit_index));
      wait for 1 ns; assert z='0' severity failure;
    end loop;
    data <= (others=>'1'); wait for 1 ns; assert z='0' severity failure;
    data <= (others=>'0'); wait for 1 ns; assert z='1' severity failure;
    report "DP_ZeroDetection_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
