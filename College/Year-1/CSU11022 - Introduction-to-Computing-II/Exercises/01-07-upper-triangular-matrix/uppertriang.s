  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ An upper triangular matrix is a square matrix in which all
  @  entries below the main diagonal (top-left to bottom right)
  @  are zero

@ result = TRUE;
  @ for (r = 1; r < N; r++)
  @ {
  @   for (c = 0; c < r; c++)
  @   {
  @     elem = matrix[r][c];
  @     if (elem != 0)
  @     {
  @       result = FALSE;
  @     }
  @   }
  @ }

  MOV     R0, #1          
  MOV     R4, #1
  MOV     R5, #0

  whileR:
  CMP     R4, R2
  BHS     endWhileR

  whileC:
  CMP     R5, R4
  BHS     endWhileC

  MUL     R6, R4, R2
  ADD     R7, R6, R5
  LDR     R8, [R1, R7, LSL #2]

  CMP     R8, #0
  BEQ     endIfStatement
  MOV     R0, #0

  endIfStatement:
  ADD     R5, R5, #1
  B       whileC

  endWhileC:
  ADD     R4, R4, #1   
  B       whileR     

  endWhileR:



End_Main:
  BX      LR

  .end