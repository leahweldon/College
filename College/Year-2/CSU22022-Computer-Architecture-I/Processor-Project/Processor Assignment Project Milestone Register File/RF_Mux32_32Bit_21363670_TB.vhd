LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
--USE ieee.numeric_std.ALL;
 
ENTITY RF_Mux32_32Bit_21363670_TB IS
END RF_Mux32_32Bit_21363670_TB;
 
ARCHITECTURE behavior OF RF_Mux32_32Bit_21363670_TB IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT RF_Mux32_32Bit_21363670
    PORT(
         s : IN  std_logic_vector(7 downto 0);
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
         in16 : IN  std_logic_vector(31 downto 0);
         in17 : IN  std_logic_vector(31 downto 0);
         in18 : IN  std_logic_vector(31 downto 0);
         in19 : IN  std_logic_vector(31 downto 0);
         in20 : IN  std_logic_vector(31 downto 0);
         in21 : IN  std_logic_vector(31 downto 0);
         in22 : IN  std_logic_vector(31 downto 0);
         in23 : IN  std_logic_vector(31 downto 0);
         in24 : IN  std_logic_vector(31 downto 0);
         in25 : IN  std_logic_vector(31 downto 0);
         in26 : IN  std_logic_vector(31 downto 0);
         in27 : IN  std_logic_vector(31 downto 0);
         in28 : IN  std_logic_vector(31 downto 0);
         in29 : IN  std_logic_vector(31 downto 0);
         in30 : IN  std_logic_vector(31 downto 0);
         in31 : IN  std_logic_vector(31 downto 0);

         z : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal s : std_logic_vector(7 downto 0) := (others => '0');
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
   signal in16 : std_logic_vector(31 downto 0) := (others => '0');
   signal in17 : std_logic_vector(31 downto 0) := (others => '0');
   signal in18 : std_logic_vector(31 downto 0) := (others => '0');
   signal in19 : std_logic_vector(31 downto 0) := (others => '0');
   signal in20 : std_logic_vector(31 downto 0) := (others => '0');
   signal in21 : std_logic_vector(31 downto 0) := (others => '0');
   signal in22 : std_logic_vector(31 downto 0) := (others => '0');
   signal in23 : std_logic_vector(31 downto 0) := (others => '0');
   signal in24 : std_logic_vector(31 downto 0) := (others => '0');
   signal in25 : std_logic_vector(31 downto 0) := (others => '0');
   signal in26 : std_logic_vector(31 downto 0) := (others => '0');
   signal in27 : std_logic_vector(31 downto 0) := (others => '0');
   signal in28 : std_logic_vector(31 downto 0) := (others => '0');
   signal in29 : std_logic_vector(31 downto 0) := (others => '0');
   signal in30 : std_logic_vector(31 downto 0) := (others => '0');
   signal in31 : std_logic_vector(31 downto 0) := (others => '0');

 	--Outputs
   signal z : std_logic_vector(31 downto 0);
   -- No clocks detected in port list. Replace <clock
   
   > below with 
   -- appropriate port name 
 
--   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: RF_Mux32_32Bit_21363670 PORT MAP (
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
          in16 => in16,
          in17 => in17,
          in18 => in18,
          in19 => in19,
          in20 => in20,
          in21 => in21,
          in22 => in22,
          in23 => in23,
          in24 => in24,
          in25 => in25,
          in26 => in26,
          in27 => in27,
          in28 => in28,
          in29 => in29,
          in30 => in30,
          in31 => in31,

          z => z
        );

   stim_proc: process
   begin		
      in0 <= "00000000001010001011111101111010110";
		in1 <= "00000000001010001011111101111010111";
		in2 <= "00000000001010001011111101111011000";
		in3 <= "00000000001010001011111101111011001";
        in4 <= "00000000001010001011111101111011010";
        in5 <= "00000000001010001011111101111011011";
        in6 <= "00000000001010001011111101111011100";
        in7 <= "00000000001010001011111101111011101";
        in8 <= "00000000001010001011111101111011110";
        in9 <= "00000000001010001011111101111011111";
        in10 <= "00000000001010001011111101111100000";
        in11<= "00000000001010001011111101111100001";
        in12<= "00000000001010001011111101111100010";
        in13 <= "00000000001010001011111101111100011";
        in14<= "00000000001010001011111101111100100";
        in15<= "00000000001010001011111101111100101";
        in16<= "00000000001010001011111101111100110";
        in17<= "00000000001010001011111101111100111";
        in18<= "00000000001010001011111101111101000";
        in19<= "00000000001010001011111101111101001";
        in20<= "00000000001010001011111101111101010";
        in21<= "00000000001010001011111101111101011";
        in22<= "00000000001010001011111101111101100";
        in23<= "00000000001010001011111101111101101";
        in24<= "00000000001010001011111101111101110";
        in25<= "00000000001010001011111101111101111";
        in26<= "00000000001010001011111101111110000";
        in27<= "00000000001010001011111101111110001";
        in28<= "00000000001010001011111101111110010";
        in29<= "00000000001010001011111101111110011";
        in30<= "00000000001010001011111101111110100";
        in31<= "00000000001010001011111101111110101";
     

      wait for 10 ns;	
      s <= "00000";

      wait for 10 ns;	
		s <= "00001";

      wait for 10 ns;	
		s <= "00010";

      wait for 10 ns;	
		s <= "00011";

      wait for 10 ns;	
		s <= "00100";

      wait for 10 ns;	
		s <= "00101";

      wait for 10 ns;	
		s <= "00110";

      wait for 10 ns;	
		s <= "00111";

      wait for 10 ns;	
		s <= "01000";

      wait for 10 ns;	
		s <= "01001";

      wait for 10 ns;	
		s <= "01010";

      wait for 10 ns;	
		s <= "01011";

      wait for 10 ns;	
		s <= "01100";

      wait for 10 ns;	
		s <= "01101";

      wait for 10 ns;	
		s <= "01110";

      wait for 10 ns;	
		s <= "01111";

      wait for 10 ns;	
		s <= "10000";

      wait for 10 ns;	
		s <= "10001";

      wait for 10 ns;	
		s <= "10010";

      wait for 10 ns;	
		s <= "10011";

      wait for 10 ns;	
		s <= "10100";

      wait for 10 ns;	
		s <= "10101";

      wait for 10 ns;	
		s <= "10110";

      wait for 10 ns;	
		s <= "10111";

      wait for 10 ns;	
		s <= "11000";

      wait for 10 ns;	
		s <= "11001";

      wait for 10 ns;	
		s <= "11010";

      wait for 10 ns;	
		s <= "11011";

      wait for 10 ns;	
		s <= "11100";

      wait for 10 ns;	
		s <= "11101";

      wait for 10 ns;	
		s <= "11110";

      wait for 10 ns;	
		s <= "11111";

     
 --     wait;
   end process;

END;