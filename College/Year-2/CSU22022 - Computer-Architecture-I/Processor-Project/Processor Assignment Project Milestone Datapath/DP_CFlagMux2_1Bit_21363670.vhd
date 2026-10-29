library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all; LAB TIME

entity DP_CFlagMux2_1Bit_21363670 is
    Port ( FS4 : in  STD_LOGIC;          -- select line
           C_ALU : in  STD_LOGIC;
           C_Shift : in  STD_LOGIC;
           C : out  STD_LOGIC
		   );
end DP_CFlagMux2_1Bit_21363670;

architecture Behavioral of DP_CFlagMux2_1Bit_21363670 is
		begin
			C <= C_Shift when FS4='1' else
                 C_ALU when FS4='0' else
                  '0';	
end Behavioral;