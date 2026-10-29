----------------------------------------------------------------------------------
-- Company: Trinity College
-- Engineer: Dr. Michael 
-- 
-- Create Date: 19/10/2023 
-- Design Name: 
-- Module Name:    DP_Mux3_1Bit_21363670 - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all; LAB TIME

entity DP_Mux3_1Bit_21363670 is
    Port ( Bi : in  STD_LOGIC;
           S1 : in  STD_LOGIC;          -- select line
           S2 : in  STD_LOGIC;          -- select line
           slBi : in  STD_LOGIC;
           srBi : in  STD_LOGIC;
           Gi : out  STD_LOGIC
		   );
end DP_Mux3_1Bit_21363670;

architecture Behavioral of DP_Mux3_1Bit_21363670 is
		begin
			Gi <= Bi when S1='0' and S2 = '0' else
			      srBi when S1='1' and S2 = '0' else
                  slBi when S1='0' and S2 = '1' else
                  '0';	
end Behavioral;
