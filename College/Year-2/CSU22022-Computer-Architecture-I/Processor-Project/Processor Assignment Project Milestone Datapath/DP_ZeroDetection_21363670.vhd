library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all; LAB TIME

entity DP_ZeroDetection_21363670 is
    Port ( MUXF_to_F : in  STD_LOGIC_VECTOR(31 downto 0);          -- select line
           Z : out  STD_LOGIC
		   );
end DP_ZeroDetection_21363670;

architecture Behavioral of DP_ZeroDetection_21363670 is
		begin
			Z <= '1' when MUXF_to_F = "00000000000000000000000000000000" else
                '0';
end Behavioral;