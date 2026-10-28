library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity DP_32Bit_B_Logic_21363670_TB is end entity;
architecture test of DP_32Bit_B_Logic_21363670_TB is
  signal b,y: std_logic_vector(31 downto 0) := (others=>'0');
  signal s0,s1: std_logic := '0';
begin
  uut: entity work.DP_32Bit_B_Logic_21363670 port map (B=>b,S0=>s0,S1=>s1,Y=>y);
  process
  begin
    for x in 0 to 3 loop
      if (x mod 2)=1 then s0<='1'; else s0<='0'; end if;
      if ((x/2) mod 2)=1 then s1<='1'; else s1<='0'; end if;
      b <= x"A55AC33C"; wait for 10 ns;
      case x is
        when 0 => assert y=x"00000000" severity failure;
        when 1 => assert y=b severity failure;
        when 2 => assert y=not b severity failure;
        when others => assert y=x"FFFFFFFF" severity failure;
      end case;
    end loop;
    report "DP_32Bit_B_Logic_21363670_TB passed" severity note;
    wait;
  end process;
end architecture;
