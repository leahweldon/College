library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity RF_TempDestReg_Decoder_21363670 is
  Port(A : in std_logic_vector (3 downto 0);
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
     
end RF_TempDestReg_Decoder_21363670;

architecture Behavioral of RF_TempDestReg_Decoder_21363670 is
signal in0, in1, in2, in3, in4: std_logic;
begin
in0 <= A(0);
in1 <= A(1);
in2 <= A(2);
in3 <= A(3);
in4 <= A(4);
begin
Q0<= ((not in0) and (not in1) and (not in2) and (not in3) and (not in4)) after 5 ns; --00000
Q1<= ((    in0) and (not in1) and (not in2) and (not in3) and (not in4)) after 5 ns; --00001
Q2<= ((not in0) and (    in1) and (not in2) and (not in3) and (not in4)) after 5 ns; --00010
Q3<= ((    in0) and (    in1) and (not in2) and (not in3) and (not in4)) after 5 ns; --00011
Q4<= ((not in0) and (not in1) and (    in2) and (not in3) and (not in4)) after 5 ns; --00100
Q5<= ((    in0) and (not in1) and (    in2) and (not in3) and (not in4)) after 5 ns; --00101
Q6<= ((not in0) and (    in1) and (    in2) and (not in3) and (not in4)) after 5 ns; --00110
Q7<= ((    in0) and (    in1) and (    in2) and (not in3) and (not in4)) after 5 ns; --00111
Q8<= ((not in0) and (not in1) and (not in2) and (    in3) and (not in4)) after 5 ns; -- 01000
Q9<= ((    in0) and (not in1) and (not in2) and (    in3) and (not in4)) after 5 ns; --01001
Q10<= ((not in0) and (    in1) and (not in2) and (    in3) and (not in4)) after 5 ns; --01010
Q11<= ((    in0) and (    in1) and (not in2) and (    in3) and (not in4)) after 5 ns; --01011
Q12<= ((not in0) and (not in1) and (    in2) and (    in3) and (not in4)) after 5 ns; --01100
Q13<= ((    in0) and (not in1) and (    in2) and (    in3) and (not in4)) after 5 ns; --01101
Q14<= ((not in0) and (    in1) and (    in2) and (    in3) and (not in4)) after 5 ns; --01110
Q15<= ((    in0) and (    in1) and (    in2) and (    in3) and (not in4)) after 5 ns; --01111

end Behavioral;

