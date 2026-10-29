Library IEEE;
use IEEE.std_logic_1164.all;
use ieee.numeric_std.all;

entity DP_SingleBit_LogicCircuit_21363670 is
    port(A : in std_logic;     
         B : in std_logic; 
         S0 : in std_logic;      -- select line   
         S1 : in std_logic;      -- select line   
         G : out std_logic       -- output
        );
end DP_SingleBit_LogicCircuit_21363670;

architecture Behavioral of DP_SingleBit_LogicCircuit_21363670 is
 begin
     
    G <= 
    (A AND B) when S0='0' and S1='0'else
    
    (A OR B) when S0='1' and S1='0'else
    
    (A XOR B) when S0='0' and S1='1' else
    
    (NOT A) when S0='1' and S1='1';


end Behavioral;