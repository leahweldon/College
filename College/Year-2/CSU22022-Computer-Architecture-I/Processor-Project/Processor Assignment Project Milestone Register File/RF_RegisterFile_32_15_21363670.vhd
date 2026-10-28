library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity RF_RegisterFile_32_15_21363670 is
Port ( 

    -- The select signal for A MUX32
    SA : in std_logic_vector(4 downto 0); 
    -- The select signal for B MUX32
    SB : in std_logic_vector(4 downto 0);

    -- DestRegister input
    dr_00 : in std_logic;
    dr_01 : in std_logic;
    dr_02 : in std_logic;
    dr_03 : in std_logic;
    dr_04 : in std_logic;

    -- feeds into first AND gates
    RW : in std_logic;
    
    -- both clock and D feed into registers
    Clk : in std_logic;
    D : in std_logic_vector(31 downto 0);

    -- The select signal for A MUX16
    TA : in std_logic_vector(3 downto 0);

    -- The select signal for B MUX16
    TB : in std_logic_vector(3 downto 0);

    -- TempDestReg input
    tdr_00 : in std_logic;
    tdr_01 : in std_logic;
    tdr_02 : in std_logic;
    tdr_03 : in std_logic;

    -- Outputs
    a16out : out std_logic_vector(31 downto 0);
    b16out : out std_logic_vector(31 downto 0)
    );

end RF_RegisterFile_32_15_21363670;

architecture Behavioral of RF_RegisterFile_32_15_21363670 is

    COMPONENT RF_Register32Bit_21363670
    PORT( 
        D : IN std_logic_vector(31 downto 0);
        load : IN std_logic;
        Clk : IN std_logic;
        Q : OUT std_logic_vector(31 downto 0)
    );
    END COMPONENT;

    COMPONENT RF_MUX3_32Bit_21363670
    PORT( 
            S : in  STD_LOGIC_VECTOR (1 downto 0);
           In0 : in  STD_LOGIC_VECTOR (31 downto 0);
           In1 : in  STD_LOGIC_VECTOR (31 downto 0);
           In2 : in  STD_LOGIC_VECTOR (31 downto 0);
           Z : out  STD_LOGIC_VECTOR (31 downto 0)
    );
    END COMPONENT; 

    COMPONENT RF_MUX16_32Bit_21363670
    PORT(
            S : in  STD_LOGIC_VECTOR (3 downto 0);           
           In0 : in  STD_LOGIC_VECTOR (31 downto 0);
           In1 : in  STD_LOGIC_VECTOR (31 downto 0);
           In2 : in  STD_LOGIC_VECTOR (31 downto 0);
           In3 : in  STD_LOGIC_VECTOR (31 downto 0);
           In4 : in  STD_LOGIC_VECTOR (31 downto 0);
           In5 : in  STD_LOGIC_VECTOR (31 downto 0);
           In6 : in  STD_LOGIC_VECTOR (31 downto 0);
           In7 : in  STD_LOGIC_VECTOR (31 downto 0);
           In8 : in  STD_LOGIC_VECTOR (31 downto 0);
           In9 : in  STD_LOGIC_VECTOR (31 downto 0);
           In10 : in  STD_LOGIC_VECTOR (31 downto 0);
           In11 : in  STD_LOGIC_VECTOR (31 downto 0);
           In12 : in  STD_LOGIC_VECTOR (31 downto 0);
           In13 : in  STD_LOGIC_VECTOR (31 downto 0);
           In14 : in  STD_LOGIC_VECTOR (31 downto 0);
           In15 : in  STD_LOGIC_VECTOR (31 downto 0);
           Z : out  STD_LOGIC_VECTOR (31 downto 0)
        );
    END COMPONENT;  

    COMPONENT RF_MUX32_32Bit_21363670
    PORT(
           In0 : in  STD_LOGIC_VECTOR (31 downto 0);
           In1 : in  STD_LOGIC_VECTOR (31 downto 0);
           In2 : in  STD_LOGIC_VECTOR (31 downto 0);
           In3 : in  STD_LOGIC_VECTOR (31 downto 0);
           In4 : in  STD_LOGIC_VECTOR (31 downto 0);
           In5 : in  STD_LOGIC_VECTOR (31 downto 0);
           In6 : in  STD_LOGIC_VECTOR (31 downto 0);
           In7 : in  STD_LOGIC_VECTOR (31 downto 0);
           In8 : in  STD_LOGIC_VECTOR (31 downto 0);
           In9 : in  STD_LOGIC_VECTOR (31 downto 0);
           In10 : in  STD_LOGIC_VECTOR (31 downto 0);
           In11 : in  STD_LOGIC_VECTOR (31 downto 0);
           In12 : in  STD_LOGIC_VECTOR (31 downto 0);
           In13 : in  STD_LOGIC_VECTOR (31 downto 0);
           In14 : in  STD_LOGIC_VECTOR (31 downto 0);
           In15 : in  STD_LOGIC_VECTOR (31 downto 0);
           In16 : in  STD_LOGIC_VECTOR (31 downto 0);
           In17 : in  STD_LOGIC_VECTOR (31 downto 0);
           In18 : in  STD_LOGIC_VECTOR (31 downto 0);
           In19 : in  STD_LOGIC_VECTOR (31 downto 0);
           In20 : in  STD_LOGIC_VECTOR (31 downto 0);
           In21 : in  STD_LOGIC_VECTOR (31 downto 0);
           In22 : in  STD_LOGIC_VECTOR (31 downto 0);
           In23 : in  STD_LOGIC_VECTOR (31 downto 0);
           In24 : in  STD_LOGIC_VECTOR (31 downto 0);
           In25 : in  STD_LOGIC_VECTOR (31 downto 0);
           In26 : in  STD_LOGIC_VECTOR (31 downto 0);
           In27 : in  STD_LOGIC_VECTOR (31 downto 0);
           In28 : in  STD_LOGIC_VECTOR (31 downto 0);
           In29 : in  STD_LOGIC_VECTOR (31 downto 0);
           In30 : in  STD_LOGIC_VECTOR (31 downto 0);
           In31 : in  STD_LOGIC_VECTOR (31 downto 0);
           S : in  STD_LOGIC_VECTOR (4 downto 0);
           Z : out  STD_LOGIC_VECTOR (31 downto 0)
        );
    END COMPONENT;

    COMPONENT RF_DestReg_Decoder_21363670
    PORT(       
            A : in std_logic_vector (4 downto 0);
            
            Q0 : out std_logic;
            Q1 : out std_logic;
            Q2 : out std_logic;
            Q3 : out std_logic;
            Q4 : out std_logic;
            Q5 : out std_logic;
            Q6 : out std_logic;
            Q7 : out std_logic;
            Q8 : out std_logic;
            Q9 : out std_logic;
            Q10 : out std_logic;
            Q11 : out std_logic;
            Q12 : out std_logic;
            Q13 : out std_logic;
            Q14 : out std_logic;
            Q15 : out std_logic;
            Q16 : out std_logic;
            Q17 : out std_logic;
            Q18 : out std_logic;
            Q19 : out std_logic;
            Q20 : out std_logic;
            Q21 : out std_logic;
            Q22 : out std_logic;
            Q23 : out std_logic;
            Q24 : out std_logic;
            Q25 : out std_logic;
            Q26 : out std_logic;
            Q27 : out std_logic;
            Q28 : out std_logic;
            Q29 : out std_logic;
            Q30 : out std_logic;
            Q31 : out std_logic
    );
    END COMPONENT;

    COMPONENT RF_TempDestReg_Decoder_21363670
    PORT(  
            A : in std_logic_vector (3 downto 0);	
            
            Q0 : out std_logic;
            Q1 : out std_logic;
            Q2 : out std_logic;
            Q3 : out std_logic;
            Q4 : out std_logic;
            Q5 : out std_logic;
            Q6 : out std_logic;
            Q7 : out std_logic;
            Q8 : out std_logic;
            Q9 : out std_logic;
            Q10 : out std_logic;
            Q11 : out std_logic;
            Q12 : out std_logic;
            Q13 : out std_logic;
            Q14 : out std_logic;
            Q15 : out std_logic
    );
    END COMPONENT;

signal drout_00, drout_01, drout_02, drout_03, drout_04, drout_05, drout_06, drout_07, drout_08, drout_09, drout_10, drout_11, drout_12, drout_13, drout_14, drout_15, drout_16, drout_17, drout_18, drout_19, drout_20, drout_21, drout_22, drout_23, drout_24, drout_25, drout_26, drout_27, drout_28, drout_29, drout_30, drout_31: std_logic;
signal tdrout_00, tdrout_01, tdrout_02, tdrout_03, tdrout_04, tdrout_05, tdrout_06, tdrout_07, tdrout_08, tdrout_09, tdrout_10, tdrout_11, tdrout_12, tdrout_13, tdrout_14, tdrout_15, tdrout_16, tdrout_17, tdrout_18, tdrout_19, tdrout_20, tdrout_21, tdrout_22, tdrout_23, tdrout_24, tdrout_25, tdrout_26, tdrout_27, tdrout_28, tdrout_29, tdrout_30, tdrout_31: std_logic;
signal sandout_00, sandout_01, sandout_02, sandout_03, sandout_04, sandout_05, sandout_06, sandout_07, sandout_08, sandout_09, sandout_10, sandout_11, sandout_12, sandout_13, sandout_14, sandout_15, sandout_16, sandout_17, sandout_18, sandout_19, sandout_20, sandout_21, sandout_22, sandout_23, sandout_24, sandout_25, sandout_26, sandout_27, sandout_28, sandout_29, sandout_30, sandout_31: std_logic;
signal regout_00, regout_01, regout_02, regout_03, regout_04, regout_05, regout_06, regout_07, regout_08, regout_09, regout_10, regout_11, regout_12, regout_13, regout_14, regout_15, regout_16, regout_17, regout_18, regout_19, regout_20, regout_21, regout_22, regout_23, regout_24, regout_25, regout_26, regout_27, regout_28, regout_29, regout_30, regout_31: std_logic_vector(31 downto 0);
signal tandout_00, tandout_01, tandout_02, tandout_03, tandout_04, tandout_05, tandout_06, tandout_07, tandout_08, tandout_09, tandout_10, tandout_11, tandout_12, tandout_13, tandout_14: std_logic;
signal sregout_00, sregout_01, sregout_02, sregout_03, sregout_04, sregout_05, sregout_06, sregout_07, sregout_08, sregout_09, sregout_10, sregout_11, sregout_12, sregout_13, sregout_14: std_logic_vector(31 downto 0);
signal a32out, b32out: std_logic_vector(31 downto 0);

begin
    
DestDecoder: RF_DestReg_Decoder_21363670 PORT MAP (

    A(0) => dr_00,
    A(1) => dr_01,
    A(2) => dr_02,
    A(3) => dr_03,
    A(4) => dr_04,
   
    Q0 => drout_00,
    Q1 => drout_01,
    Q2 => drout_02,
    Q3 => drout_03,
    Q4 => drout_04,
    Q5 => drout_05,
    Q6 => drout_06,
    Q7 => drout_07,
    Q8 => drout_08,
    Q9 => drout_09,
    Q10 => drout_10,
    Q11 => drout_11,
    Q12 => drout_12,
    Q13 => drout_13,
    Q14 => drout_14,
    Q15 => drout_15,
    Q16 => drout_16,
    Q17 => drout_17,
    Q18 => drout_18,
    Q19 => drout_19,
    Q20 => drout_20,
    Q21 => drout_21,
    Q22 => drout_22,
    Q23 => drout_23,
    Q24 => drout_24,
    Q25 => drout_25,
    Q26 => drout_26,
    Q27 => drout_27,
    Q28 => drout_28,
    Q29 => drout_29,
    Q30 => drout_30,
    Q31 => drout_31
);

TempDestDecoder: RF_TempDestReg_Decoder_21363670 PORT MAP (

    A(0) => tdr_00,
    A(1) => tdr_01,
    A(2) => tdr_02,
    A(3) => tdr_03,

    Q0 => tdrout_00,
    Q1 => tdrout_01,
    Q2 => tdrout_02,
    Q3 => tdrout_03,
    Q4 => tdrout_04,
    Q5 => tdrout_05,
    Q6 => tdrout_06,
    Q7 => tdrout_07,
    Q8 => tdrout_08,
    Q9 => tdrout_09,
    Q10 => tdrout_10,
    Q11 => tdrout_11,
    Q12 => tdrout_12,
    Q13 => tdrout_13,
    Q14 => tdrout_14,
    Q15 => tdrout_15
);  

-- AND gates

    -- top AND gates
     sandout_00 <= ((drout_00 AND RW) AND tdrout_00);
     sandout_01 <= ((drout_01 AND RW) AND tdrout_00);
     sandout_02 <= ((drout_02 AND RW) AND tdrout_00);
     sandout_03 <= ((drout_03 AND RW) AND tdrout_00);
     sandout_04 <= ((drout_04 AND RW) AND tdrout_00);
     sandout_05 <= ((drout_05 AND RW) AND tdrout_00);
     sandout_06 <= ((drout_06 AND RW) AND tdrout_00);
     sandout_07 <= ((drout_07 AND RW) AND tdrout_00);
     sandout_08 <= ((drout_08 AND RW) AND tdrout_00);
     sandout_09 <= ((drout_09 AND RW) AND tdrout_00);
     sandout_10 <= ((drout_10 AND RW) AND tdrout_00);
     sandout_11 <= ((drout_11 AND RW) AND tdrout_00);
     sandout_12 <= ((drout_12 AND RW) AND tdrout_00);
     sandout_13 <= ((drout_13 AND RW) AND tdrout_00);
     sandout_14 <= ((drout_14 AND RW) AND tdrout_00);
     sandout_15 <= ((drout_15 AND RW) AND tdrout_00);
     sandout_16 <= ((drout_16 AND RW) AND tdrout_00);
     sandout_17 <= ((drout_17 AND RW) AND tdrout_00);
     sandout_18 <= ((drout_18 AND RW) AND tdrout_00);
     sandout_19 <= ((drout_19 AND RW) AND tdrout_00);
     sandout_20 <= ((drout_20 AND RW) AND tdrout_00);
     sandout_21 <= ((drout_21 AND RW) AND tdrout_00);
     sandout_22 <= ((drout_22 AND RW) AND tdrout_00);
     sandout_23 <= ((drout_23 AND RW) AND tdrout_00);
     sandout_24 <= ((drout_24 AND RW) AND tdrout_00);
     sandout_25 <= ((drout_25 AND RW) AND tdrout_00);
     sandout_26 <= ((drout_26 AND RW) AND tdrout_00);
     sandout_27 <= ((drout_27 AND RW) AND tdrout_00);
     sandout_28 <= ((drout_28 AND RW) AND tdrout_00);
     sandout_29 <= ((drout_29 AND RW) AND tdrout_00);
     sandout_30 <= ((drout_30 AND RW) AND tdrout_00);
     sandout_31 <= ((drout_31 AND RW) AND tdrout_00);
    
     -- bottom AND gates
     tandout_00 <= (RW AND tdrout_01);
     tandout_01 <= (RW AND tdrout_02);
     tandout_02 <= (RW AND tdrout_03);
     tandout_03 <= (RW AND tdrout_04);
     tandout_04 <= (RW AND tdrout_05);
     tandout_05 <= (RW AND tdrout_06);
     tandout_06 <= (RW AND tdrout_07);
     tandout_07 <= (RW AND tdrout_08);
     tandout_08 <= (RW AND tdrout_09);
     tandout_09 <= (RW AND tdrout_10);
     tandout_10 <= (RW AND tdrout_11);
     tandout_11 <= (RW AND tdrout_12);
     tandout_12 <= (RW AND tdrout_13);
     tandout_13 <= (RW AND tdrout_14);
     tandout_14 <= (RW AND tdrout_15);   


Register00: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_00,
    Clk => Clk,
    Q => regout_00
);
Register01: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_01,
    Clk => Clk,
    Q => regout_01
);
Register02: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_02,
    Clk => Clk,
    Q => regout_02
);
Register03: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_03,
    Clk => Clk,
    Q => regout_03
);
Register04: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_04,
    Clk => Clk,
    Q => regout_04
);
Register05: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_05,
    Clk => Clk,
    Q => regout_05
);
Register06: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_06,
    Clk => Clk,
    Q => regout_06
);
Register07: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_07,
    Clk => Clk,
    Q => regout_07
);
Register08: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_08,
    Clk => Clk,
    Q => regout_08
);
Register09: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_09,
    Clk => Clk,
    Q => regout_09
);
Register10: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_10,
    Clk => Clk,
    Q => regout_10
);
Register11: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_11,
    Clk => Clk,
    Q => regout_11
);
Register12: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_12,
    Clk => Clk,
    Q => regout_12
);
Register13: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_13,
    Clk => Clk,
    Q => regout_13
);
Register14: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_14,
    Clk => Clk,
    Q => regout_14
);
Register15: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_15,
    Clk => Clk,
    Q => regout_15
);
Register16: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_16,
    Clk => Clk,
    Q => regout_16
);
Register17: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_17,
    Clk => Clk,
    Q => regout_17
);
Register18: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_18,
    Clk => Clk,
    Q => regout_18
);
Register19: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_19,
    Clk => Clk,
    Q => regout_19
);
Register20: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_20,
    Clk => Clk,
    Q => regout_20
);
Register21: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_21,
    Clk => Clk,
    Q => regout_21
);
Register22: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_22,
    Clk => Clk,
    Q => regout_22
);
Register23: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_23,
    Clk => Clk,
    Q => regout_23
);
Register24: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_24,
    Clk => Clk,
    Q => regout_24
);
Register25: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_25,
    Clk => Clk,
    Q => regout_25
);
Register26: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_26,
    Clk => Clk,
    Q => regout_26
);
Register27: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_27,
    Clk => Clk,
    Q => regout_27
);
Register28: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_28,
    Clk => Clk,
    Q => regout_28
);
Register29: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_29,
    Clk => Clk,
    Q => regout_29
);
Register30: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_30,
    Clk => Clk,
    Q => regout_30
);
Register31: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => sandout_31,
    Clk => Clk,
    Q => regout_31
);

TempRegister00: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_00,
    Clk => Clk,
    Q => sregout_00
);
TempRegister01: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_01,
    Clk => Clk,
    Q => sregout_01
);
TempRegister02: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_02,
    Clk => Clk,
    Q => sregout_02
);
TempRegister03: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_03,
    Clk => Clk,
    Q => sregout_03
);
TempRegister04: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_04,
    Clk => Clk,
    Q => sregout_04
);
TempRegister05: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_05,
    Clk => Clk,
    Q => sregout_05
);
TempRegister06: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_06,
    Clk => Clk,
    Q => sregout_06
);
TempRegister07: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_07,
    Clk => Clk,
    Q => sregout_07
);
TempRegister08: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_08,
    Clk => Clk,
    Q => sregout_08
);
TempRegister09: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_09,
    Clk => Clk,
    Q => sregout_09
);
TempRegister10: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_10,
    Clk => Clk,
    Q => sregout_10
);
TempRegister11: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_11,
    Clk => Clk,
    Q => sregout_11
);
TempRegister12: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_12,
    Clk => Clk,
    Q => sregout_12
);
TempRegister13: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_13,
    Clk => Clk,
    Q => sregout_13
);
TempRegister14: RF_Register32Bit_21363670 PORT MAP (
    D => D,
    load => tandout_14,
    Clk => Clk,
    Q => sregout_14
);

MUX32_A: RF_MUX32_32Bit_21363670 PORT MAP (

    S => SA,
    In0 => regout_00,
    In1 => regout_01,
    In2 => regout_02,
    In3 => regout_03,
    In4 => regout_04,
    In5 => regout_05,
    In6 => regout_06,
    In7 => regout_07,
    In8 => regout_08,
    In9 => regout_09,
    In10 => regout_10,
    In11 => regout_11,
    In12 => regout_12,
    In13 => regout_13,
    In14 => regout_14,
    In15 => regout_15,
    In16 => regout_16,
    In17 => regout_17,
    In18 => regout_18,
    In19 => regout_19,
    In20 => regout_20,
    In21 => regout_21,
    In22 => regout_22,
    In23 => regout_23,
    In24 => regout_24,
    In25 => regout_25,
    In26 => regout_26,
    In27 => regout_27,
    In28 => regout_28,
    In29 => regout_29,
    In30 => regout_30,
    In31 => regout_31,
    Z => a32out   
);

MUX32_B: RF_MUX32_32Bit_21363670 PORT MAP (

    S => SB,
    In0 => regout_00,
    In1 => regout_01,
    In2 => regout_02,
    In3 => regout_03,
    In4 => regout_04,
    In5 => regout_05,
    In6 => regout_06,
    In7 => regout_07,
    In8 => regout_08,
    In9 => regout_09,
    In10 => regout_10,
    In11 => regout_11,
    In12 => regout_12,
    In13 => regout_13,
    In14 => regout_14,
    In15 => regout_15,
    In16 => regout_16,
    In17 => regout_17,
    In18 => regout_18,
    In19 => regout_19,
    In20 => regout_20,
    In21 => regout_21,
    In22 => regout_22,
    In23 => regout_23,
    In24 => regout_24,
    In25 => regout_25,
    In26 => regout_26,
    In27 => regout_27,
    In28 => regout_28,
    In29 => regout_29,
    In30 => regout_30,
    In31 => regout_31,
    Z => b32out
);

MUX16_B: RF_MUX16_32Bit_21363670 PORT MAP (

    S => TB,
    In0 => b32out,
    In1 => sregout_00,
    In2 => sregout_01,
    In3 => sregout_02,
    In4 => sregout_03,
    In5 => sregout_04,
    In6 => sregout_05,
    In7 => sregout_06,
    In8 => sregout_07,
    In9 => sregout_08,
    In10 => sregout_09,
    In11 => sregout_10,
    In12 => sregout_11,
    In13 => sregout_12,
    In14 => sregout_13,
    In15 => sregout_14,
    Z => b16out
);

MUX16_A: RF_MUX16_32Bit_21363670 PORT MAP (

    S => TA,
    In0 => a32out,
    In1 => sregout_00,
    In2 => sregout_01,
    In3 => sregout_02,
    In4 => sregout_03,
    In5 => sregout_04,
    In6 => sregout_05,
    In7 => sregout_06,
    In8 => sregout_07,
    In9 => sregout_08,
    In10 => sregout_09,
    In11 => sregout_10,
    In12 => sregout_11,
    In13 => sregout_12,
    In14 => sregout_13,
    In15 => sregout_14,
    Z => a16out
);
end Behavioral;