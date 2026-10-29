LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
--USE ieee.numeric_std.ALL;
 
ENTITY RF_Mux16_32Bit_21363670_TB IS
END RF_Mux16_32Bit_21363670_TB;
 
ARCHITECTURE behavior OF RF_Mux16_32Bit_21363670_TB IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT RF_Mux16_32Bit_21363670
    PORT(
         s : IN  std_logic_vector(3 downto 0);
         in0 : IN  std_logic_vector(31 downto 0);
         in1 : IN  std_logic_vector(31 downto 0);
         in2 : IN  std_logic_vector(31 downto 0);
         in3 : IN  std_logic_vector(31 downto 0);
         in4 : IN  std_logic_vector(31 downto 0);
         in5 : IN  std_logic_vector(31 downto 0);
         in6 : IN  std_logic_vector(31 downto 0);
         in7 : IN  std_logic_vector(31 downto 0);
         in8 : IN  std_logic_vector(31 downto 0);
         in9 : IN  std_logic_vector(31 downto 0);
         in10 : IN  std_logic_vector(31 downto 0);
         in11 : IN  std_logic_vector(31 downto 0);
         in12 : IN  std_logic_vector(31 downto 0);
         in13 : IN  std_logic_vector(31 downto 0);
         in14 : IN  std_logic_vector(31 downto 0);
         in15 : IN  std_logic_vector(31 downto 0);
         z : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal s : std_logic_vector(3 downto 0) := (others => '0');
   signal in0 : std_logic_vector(31 downto 0) := (others => '0');
   signal in1 : std_logic_vector(31 downto 0) := (others => '0');
   signal in2 : std_logic_vector(31 downto 0) := (others => '0');
   signal in3 : std_logic_vector(31 downto 0) := (others => '0');
   signal in4 : std_logic_vector(31 downto 0) := (others => '0');
   signal in5 : std_logic_vector(31 downto 0) := (others => '0');
   signal in6 : std_logic_vector(31 downto 0) := (others => '0');
   signal in7 : std_logic_vector(31 downto 0) := (others => '0');
   signal in8 : std_logic_vector(31 downto 0) := (others => '0');
   signal in9 : std_logic_vector(31 downto 0) := (others => '0');
   signal in10 : std_logic_vector(31 downto 0) := (others => '0');
   signal in11 : std_logic_vector(31 downto 0) := (others => '0');
   signal in12 : std_logic_vector(31 downto 0) := (others => '0');
   signal in13 : std_logic_vector(31 downto 0) := (others => '0');
   signal in14 : std_logic_vector(31 downto 0) := (others => '0');
   signal in15 : std_logic_vector(31 downto 0) := (others => '0');

 	--Outputs
   signal z : std_logic_vector(31 downto 0);
   -- No clocks detected in port list. Replace <clock
   
   > below with 
   -- appropriate port name 
 
--   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: RF_Mux16_32Bit_21363670 PORT MAP (
          s => s,
          in0 => in0,
          in1 => in1,
          in2 => in2,
          in3 => in3,
          in4 => in4,
          in5 => in5,
          in6 => in6,
          in7 => in7,
          in8 => in8,
          in9 => in9,
          in10 => in10,
          in11 => in11,
          in12 => in12,
          in13 => in13,
          in14 => in14,
          in15 => in15,

          z => z
        );

   stim_proc: process
   begin		
      in0 <= "00000000001010001011111101111010110";
		in1 <= "00000000001010001011111101111010111";
		in2 <= "00000000001010001011111101111011000";
		in3 <= "00000000001010001011111101111011010";
        in4 <= "00000000001010001011111101111011011";
        in5 <= "00000000001010001011111101111011100";
        in6 <= "00000000001010001011111101111011101";
        in7 <= "00000000001010001011111101111011110";
        in8 <= "00000000001010001011111101111011111";
        in9 <= "00000000001010001011111101111100000";
        in10 <= "00000000001010001011111101111100001";
        in11<= "00000000001010001011111101111100010";
        in12<= "00000000001010001011111101111100011";
        in13 <= "00000000001010001011111101111100100";
        in14<= "00000000001010001011111101111100101";
        in15<= "00000000001010001011111101111100110";

      wait for 10 ns;	
      s <= "0000";

      wait for 10 ns;	
		s <= "0001";

      wait for 10 ns;	
		s <= "0010";

      wait for 10 ns;	
		s <= "0011";

      wait for 10 ns;	
		s <= "0100";

      wait for 10 ns;	
		s <= "0101";

      wait for 10 ns;	
		s <= "0110";

      wait for 10 ns;	
		s <= "0111";

      wait for 10 ns;	
		s <= "1000";

      wait for 10 ns;	
		s <= "1001";

      wait for 10 ns;	
		s <= "1010";

      wait for 10 ns;	
		s <= "1011";

      wait for 10 ns;	
		s <= "1100";

      wait for 10 ns;	
		s <= "1101";

      wait for 10 ns;	
		s <= "1110";

      wait for 10 ns;	
		s <= "1111";


     
 --     wait;
   end process;

END;