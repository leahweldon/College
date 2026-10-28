----------------------------------------------------------------------------------
-- Company: Trinity College Dublin
-- Engineer: Prof. Michael Manzke
-- 
-- Create Date: 29.10.2022 22:07:05
-- Design Name: 
-- Module Name: DP_FunctionalUnit_21363670 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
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
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DP_FunctionalUnit_21363670 is
Port ( A : in STD_LOGIC_VECTOR (31 downto 0);
       B : in STD_LOGIC_VECTOR (31 downto 0);
       FS : in STD_LOGIC_VECTOR (4 downto 0);
       F : out STD_LOGIC_VECTOR (31 downto 0);
       C: out STD_LOGIC;
       Z : out STD_LOGIC;
       N : out STD_LOGIC;
       V : out STD_LOGIC
       );
end DP_FunctionalUnit_21363670;

architecture Behavioral of DP_FunctionalUnit_21363670 is

COMPONENT DP_Shifter_21363670    
Port ( B : in STD_LOGIC_VECTOR (31 downto 0);
       S1 : in STD_LOGIC;
       S2 : in STD_LOGIC;
       G : out STD_LOGIC_VECTOR (31 downto 0);
       C : out STD_LOGIC
       );
END COMPONENT;

COMPONENT DP_ArithmeticLogicUnit_21363670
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
END COMPONENT;

COMPONENT CPU_MUX2_32Bit_21363670
Port ( Sel : in  STD_LOGIC;
    In0 : in  STD_LOGIC_VECTOR (31 downto 0);
    In1 : in  STD_LOGIC_VECTOR (31 downto 0);
    Z : out  STD_LOGIC_VECTOR (31 downto 0)
);
END COMPONENT;
    
COMPONENT DP_CFlagMUX2_1Bit_21363670
    Port ( FS4 : in  STD_LOGIC;          -- select line
           C_ALU : in  STD_LOGIC;
           C_Shift : in  STD_LOGIC;
           C : out  STD_LOGIC
		   );
END COMPONENT;

COMPONENT DP_ZeroDetection_21363670
Port ( MUXF_to_F : in  STD_LOGIC_VECTOR(31 downto 0);     -- select line
    Z : out  STD_LOGIC
);
END COMPONENT;

    Signal shifterOutC, aluOutC : std_logic;
    Signal shifterOutG, aluOutG, cpuOutF : std_logic_vector (31 downto 0);
    
begin

Shifter: DP_Shifter_21363670 PORT MAP (
    B => B,
    S1 => FS(2),
    S2 => FS(3),
    C => shifterOutC,
    G => shifterOutG
);

ALU: DP_ArithmeticLogicUnit_21363670 PORT MAP (
    A => A,
    B => B,
    C_IN => FS(0),
    S0 => FS(1),
    S1 => FS(2),
    S2 => FS(3),
    C => aluOutC,
    G => aluOutG,
    V => V
);

MuxF: CPU_Mux2_32Bit_21363670 PORT MAP (
    In0 => aluOutG,
    In1 => shifterOutG,
    Sel => FS(4),
    Z => cpuOutF
);

C_Flag: DP_CFlagMUX2_1Bit_21363670 PORT MAP (
    C_ALU => aluOutC,
    C_Shift => shifterOutC,
    FS4 => FS(4),
    C => C
);

Z_Flag: DP_ZeroDetection_21363670 PORT MAP (
    MUXF_to_F => cpuOutF,
    Z => Z
);

    F <= cpuOutF;
    N <= cpuOutF(31);
end Behavioral;