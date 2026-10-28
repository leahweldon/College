library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DP_Datapath_21363670 is
Port ( 

    -- RegisterFile inputs
    SA : in std_logic_vector(4 downto 0);
    SB : in std_logic_vector(4 downto 0);
    DR : in std_logic_vector(4 downto 0);
    RW : in std_logic;
    Clk : in std_logic;
    TA : in std_logic_vector(3 downto 0);
    TB : in std_logic_vector(3 downto 0);
    TD : in std_logic_vector(3 downto 0);


    IR_IN : in std_logic_vector(31 downto 0);
    MB : in std_logic;
    DATA_IN : in std_logic_vector(31 downto 0);
    MD : in std_logic;
    FS: in std_logic_vector(4 downto 0);

    DATA_OUT : out std_logic_vector(31 downto 0);
    C : out std_logic;
    V : out std_logic;
    N : out std_logic;
    Z : out std_logic;
    ADD : out std_logic_vector(31 downto 0)
    );
end DP_Datapath_21363670;

architecture Behavioral of DP_Datapath_21363670 is

COMPONENT RF_RegisterFile_32_15_21363670    
Port (  SA : in std_logic_vector(4 downto 0);
        SB : in std_logic_vector(4 downto 0);
        dr_00 : in std_logic;
        dr_01 : in std_logic;
        dr_02 : in std_logic;
        dr_03 : in std_logic;
        dr_04 : in std_logic;
        RW : in std_logic;
        Clk : in std_logic;
        D : in std_logic_vector(31 downto 0);
        TA : in std_logic_vector(3 downto 0);
        TB : in std_logic_vector(3 downto 0);
        tdr_00 : in std_logic;
        tdr_01 : in std_logic;
        tdr_02 : in std_logic;
        tdr_03 : in std_logic;
        a16out : out std_logic_vector(31 downto 0);
        b16out : out std_logic_vector(31 downto 0)
       );
END COMPONENT;

COMPONENT DP_FunctionalUnit_21363670
Port (  A : in STD_LOGIC_VECTOR (31 downto 0);
        B : in STD_LOGIC_VECTOR (31 downto 0);
        FS : in STD_LOGIC_VECTOR (4 downto 0);
        F : out STD_LOGIC_VECTOR (31 downto 0);
        C : out STD_LOGIC;
        N : out STD_LOGIC;
        Z : out STD_LOGIC;
        V : out STD_LOGIC
    );
END COMPONENT;

COMPONENT CPU_Mux2_32Bit_21363670
Port ( Sel : in  STD_LOGIC;
    In0 : in  STD_LOGIC_VECTOR (31 downto 0);
    In1 : in  STD_LOGIC_VECTOR (31 downto 0);
    Z : out  STD_LOGIC_VECTOR (31 downto 0)
);
END COMPONENT;

    Signal shifterOutC, aluOutC : std_logic;
    Signal A, B, muxBOut, muxDOut, F : std_logic_vector (31 downto 0);

begin

RegFile: RF_RegisterFile_32_15_21363670 PORT MAP (
    SA => SA,
    SB => SB,
    dr_00 => DR(0),
    dr_01 => DR(1),
    dr_02 => DR(2),
    dr_03 => DR(3),
    dr_04 => DR(4),
    RW => RW,
    Clk => Clk,
    D => muxDOut,
    TA => TA,
    TB => TB,
    tdr_00 => TD(0),
    tdr_01 => TD(1),
    tdr_02 => TD(2),
    tdr_03 => TD(3),
    a16out => A,
    b16out => B
);

MUXB: CPU_Mux2_32Bit_21363670 PORT MAP (
    In0 => B,
    In1 => IR_IN,
    Sel => MB,
    Z => muxBOut
);

MuxD: CPU_Mux2_32Bit_21363670 PORT MAP (
    In0 => F,
    In1 => DATA_IN,
    Sel => MD,
    Z => muxDOut
);

FunctionalUnit: DP_FunctionalUnit_21363670 PORT MAP (
    A => A,
    B => MuxBOut,
    F => F,
    FS => FS,
    C => C,
    V => V,
    Z => Z,
    N => N
);

    ADD <= A;
    DATA_OUT <= muxBOut;

end Behavioral;