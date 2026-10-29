LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY RF_Mux3_32Bit_21363670_TB IS
END RF_Mux3_32Bit_21363670_TB;
 
ARCHITECTURE behavior OF RF_Mux3_32Bit_21363670_TB IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT RF_Mux3_32Bit_21363670
    PORT(
         s : IN  std_logic_vector(1 downto 0);
         in0 : IN  std_logic_vector(31 downto 0);
         in1 : IN  std_logic_vector(31 downto 0);
         in2 : IN  std_logic_vector(31 downto 0);
         z : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal s_TB : std_logic_vector(1 downto 0) := (others => '0');
   signal in0 : std_logic_vector(31 downto 0) := (others => '0');
   signal in1 : std_logic_vector(31 downto 0) := (others => '0');
   signal in2 : std_logic_vector(31 downto 0) := (others => '0');

 	--Outputs
   signal z : std_logic_vector(31 downto 0);
   -- No clocks detected in port list. Replace <clock
   
   > below with 
   -- appropriate port name 
 
--   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: RF_Mux3_32Bit_21363670 PORT MAP (
          s => s,
          in0 => in0,
          in1 => in1,
          in2 => in2,
          z => z
        );

   stim_proc: process
   begin		
      in0 <= "00000000001010001011111101111010110";
		in1 <= "00000000001010001011111101111010111";
		in2 <= "00000000001010001011111101111011000";
      wait for 10 ns;	
      s_TB <= "00";

      wait for 10 ns;	
		s <= "01";

      wait for 10 ns;	
		s <= "10";
     
 --     wait;
   end process;

END;
