Library IEEE;
use IEEE.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_SingleBit_B_Logic_21363670 is

    port(B : in std_logic;     
         S0 : in std_logic;      -- select line   
         S1 : in std_logic;      -- select line   
         Y : out std_logic
        );

end DP_SingleBit_B_Logic_21363670;

architecture Behavioral of DP_SingleBit_B_Logic_21363670 is
 begin

    Y <= (not B) when S0='0' and S1='1' else
    B when S0='1' and S1='0' else
    '0' when S0='0' and S1='0' else
    '1' when S0='1' and S1='1';

end Behavioral;