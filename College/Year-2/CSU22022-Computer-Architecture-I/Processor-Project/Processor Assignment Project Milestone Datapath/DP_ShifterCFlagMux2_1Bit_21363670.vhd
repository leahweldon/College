
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all; LAB TIME

entity DP_ShifterCFlagMux2_1Bit_21363670 is
    Port ( S1 : in  STD_LOGIC;          -- select line
           S2 : in  STD_LOGIC;          -- select line
           LSB : in  STD_LOGIC;
           MSB : in  STD_LOGIC;
           C : out  STD_LOGIC
		   );
end DP_ShifterCFlagMux2_1Bit_21363670;

architecture Behavioral of DP_ShifterCFlagMux2_1Bit_21363670 is
		begin
			C <= MSB when S1='1' and S2 = '0' else
                 LSB when S1='0' and S2 = '1' else
                  '0';	
end Behavioral;
