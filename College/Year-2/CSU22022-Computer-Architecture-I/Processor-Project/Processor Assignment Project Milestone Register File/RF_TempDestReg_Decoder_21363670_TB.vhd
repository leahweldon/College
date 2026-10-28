library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY RF_TempDestReg_Decoder_21363670_TB IS
END RF_TempDestReg_Decoder_21363670_TB;
 
ARCHITECTURE behavior OF RF_TempDestReg_Decoder_21363670_TB IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT RF_TempDestReg_Decoder_21363670
    PORT(
         A:in std_logic_vector(3 downto 0);
         Q0:out std_logic;
         Q1:out std_logic;
         Q2:out std_logic;
         Q3:out std_logic;
         Q4:out std_logic;
         Q5:out std_logic;
         Q6:out std_logic;
         Q7:out std_logic;
         Q8:out std_logic;
         Q9:out std_logic;
         Q10:out std_logic;
         Q11:out std_logic;
         Q12:out std_logic;
         Q13:out std_logic;
         Q14:out std_logic;
         Q15:out std_logic;
        );
    END COMPONENT;
    

   --Inputs
   signal A : std_logic_vector(3 downto 0):="00000";

   --Outputs
   signal Q0 : std_logic:='0';
   signal Q1 : std_logic:='0';
   signal Q2 : std_logic:='0';
   signal Q3 : std_logic:='0';
   signal Q4 : std_logic:='0';
   signal Q5 : std_logic:='0';
   signal Q6 : std_logic:='0';
   signal Q7 : std_logic:='0';
   signal Q8 : std_logic:='0';
   signal Q9 : std_logic:='0';
   signal Q10 : std_logic:='0';
   signal Q11 : std_logic:='0';
   signal Q12 : std_logic:='0';
   signal Q13 : std_logic:='0';
   signal Q14 : std_logic:='0';
   signal Q15 : std_logic:='0';

   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
--   constant Clk_period : time := 10 ns;
 
BEGIN
 
   -- Instantiate the Unit Under Test (UUT)
   uut: RF_TempDestReg_Decoder_21363670 PORT MAP (
          A => A,
          Q0 => Q0,
          Q1 => Q1,
          Q2 => Q2,
          Q3 => Q3,
          Q4 => Q4,
          Q5 => Q5,
          Q6 => Q6,
          Q7 => Q7,
          Q8 => Q8,
          Q9 => Q9,
          Q10 => Q10,
          Q11 => Q11,
          Q12 => Q12,
          Q13 => Q13,
          Q14 => Q14,
          Q15 => Q15,
          
        );

   stim_proc: process
   begin		
         A <= "0000";
      
      wait for 10 ns;
      A <= "1000";
      
      wait for 10 ns;
      A <= "0100";
      
      wait for 10 ns;
      A <= "1100";
      
      wait for 10 ns;
      A <= "0010";
      
      wait for 10 ns;
      A <= "1010";
      
      wait for 10 ns;
      A <= "0110";
      
      wait for 10 ns;
      A <= "1110";
      
      wait for 10 ns;
      A <= "0001";
      
      wait for 10 ns;
      A <= "1001";
      
      wait for 10 ns;
      A <= "0101";
      
      wait for 10 ns;
      A <= "1101";
      
      wait for 10 ns;
      A <= "0011";
      
      wait for 10 ns;
      A <= "1011";
      
      wait for 10 ns;
      A <= "0111";
      
      wait for 10 ns;
      A <= "1111";
      wait;
   end process;

END;