library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DP_ArithmeticLogicUnit_21363670 is
    Port (
        A: in std_logic_vector(31 downto 0);
        B: in std_logic_vector(31 downto 0);
        C_IN: in std_logic;
        S0: in std_logic;
        S1: in std_logic;
        S2: in std_logic;
        C: out std_logic;
        G: out std_logic_vector(31 downto 0);
        V: out std_logic
    );
end DP_ArithmeticLogicUnit_21363670;

architecture Behavioral of DP_ArithmeticLogicUnit_21363670 is
   Component DP_32Bit_B_Logic_21363670
        port(B : in std_logic_vector(31 downto 0);     
             S0 : in std_logic;      -- select line   
             S1 : in std_logic;      -- select line   
             Y : out std_logic_vector(31 downto 0)
         );
     end Component;
        
    Component DP_RippleCarryAdder32Bit_21363670
    Port(
       A : in STD_LOGIC_VECTOR (31 downto 0);
       B : in STD_LOGIC_VECTOR (31 downto 0);
       C_IN : in STD_LOGIC;
       SUM : out STD_LOGIC_VECTOR (31 downto 0);
       C_OUT : out STD_LOGIC;
       V : out STD_LOGIC
      );
      end Component;
      
    Component DP_32Bit_LogicCircuit_21363670
    port(A : in std_logic_vector(31 downto 0);     
         B : in std_logic_vector(31 downto 0);  
         S0 : in std_logic;      -- select line   
         S1 : in std_logic;      -- select line   
         G : out std_logic_vector(31 downto 0)
     );
     end Component;
      
    Component CPU_Mux2_32Bit_21363670
    Port ( Sel : in  STD_LOGIC;
           In0 : in  STD_LOGIC_VECTOR (31 downto 0);
           In1 : in  STD_LOGIC_VECTOR (31 downto 0);
           Z : out  STD_LOGIC_VECTOR (31 downto 0)
	);
	end Component;

signal rcaOut, lcOut, blOut: std_logic_vector(31 downto 0);

begin

BLogic: DP_32Bit_B_Logic_21363670 Port Map(  
    B => B,
    S0 => S0,
    S1 => S1,
    
    Y => blOut  
);

Adder: DP_RippleCarryAdder32Bit_21363670 Port Map(
    A => A,
    B => blOut,
    C_IN => C_IN, 
    C_OUT => C,
    SUM => rcaOut,
    
    V => V
);

LogicCircuit: DP_32Bit_LogicCircuit_21363670 Port Map (
    A => A,
    B => B,
    S0 => S0,
    S1 => S1,
    
    G => lcOut
);

ALUMux: CPU_Mux2_32Bit_21363670 Port Map (
    In0 => rcaOut,
    In1 => lcOut,
    Sel => S2,
    
    Z => G
);
end Behavioral;