----------------------------------------------------------------------------------
-- Company: Trinity College
-- Engineer: Dr. Michael Manzke
-- 
-- Create Date: 19/10/2023 
-- Design Name: 
-- Module Name:    CPU_Mux2_32Bit_21363670 - Behavioral 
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

entity CPU_Mux2_32Bit_21363670 is
    Port ( Sel : in  STD_LOGIC;
           In0 : in  STD_LOGIC_VECTOR (31 downto 0);
           In1 : in  STD_LOGIC_VECTOR (31 downto 0);
           Z : out  STD_LOGIC_VECTOR (31 downto 0)
		   );
end CPU_Mux2_32Bit_21363670;

architecture Behavioral of CPU_Mux2_32Bit_21363670 is
begin
   process (Sel, In0, In1)
		begin
		case Sel is
			when '0' => Z <= In0;
			when '1' => Z <= In1;
			when others => Z <= In0;
		end case;
	end process;
	
end Behavioral;