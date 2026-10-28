library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity RF_Mux3_32Bit_21363670 is
    Port ( s : in  STD_LOGIC_VECTOR (1 downto 0);
         in0 : in  STD_LOGIC_VECTOR (31 downto 0);
         in1 : in  STD_LOGIC_VECTOR (31 downto 0);
         in2 : in  STD_LOGIC_VECTOR (31 downto 0);
           z : out  STD_LOGIC_VECTOR (31 downto 0));
end RF_Mux3_32Bit_21363670;

architecture Behavioral of RF_Mux3_32Bit_21363670 is    
begin

    process ( s,in0,in1,in2)

    begin
    case  s is
      when "00" => z <= in0;
      when "01" => z <= in1;
      when "10" => z <= in2;
      when others => z <= in0;
    end case;
  end process;
  
end Behavioral;