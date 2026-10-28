library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity RF_Register32Bit_21363670_TB is
end RF_Register32Bit_21363670_TB;
 
architecture Sim of RF_Register32Bit_21363670_TB is 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    component RF_Register32Bit_21363670
   port ( 
    D : in STD_LOGIC_VECTOR (31 downto 0);
    CLK : in STD_LOGIC;
    Load : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR (31 downto 0)
      );
end component;
    

   --Inputs
    signal D_TB : std_logic_vector(31 downto 0):= (others => '0');
    signal CLK_TB : std_logic:= '0';
    signal Load_TB : std_logic:= '0';
            

 	--Outputs
    signal Q_TB : std_logic_vector(31 downto 0):= (others => '0');
    
    constant PERIOD : time := 10ns;
begin
 	-- Instantiate the Unit Under Test (UUT)
	
   uut: RF_Register32Bit_21363670 port map (
          D => D_TB,
          CLK => CLK_TB,
          Load => Load_TB,
          Q => Q_TB
        );
        
   CLK_TB <= not CLK_TB after PERIOD/2;
   
   stim_proc: process

   begin
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111010110";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';
   
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111010111";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011000";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011001";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011010";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011011";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011100";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011101";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011110";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111011111";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100000";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100001";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100010";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100011";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100100";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100101";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100110";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111100111";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101000";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101001";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101010";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101011";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101100";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101101";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101110";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111101111";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111110000";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111110001";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111110010";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111110011";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111110100";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '0';
      D_TB <= "00000001010001011111101111110101";
      
      wait until CLK_TB'event and CLK_TB='1';
      Load_TB <= '1';

    
   end process;
        

end Sim;
