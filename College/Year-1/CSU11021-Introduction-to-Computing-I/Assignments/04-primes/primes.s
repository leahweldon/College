  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Follow the instructions in the handout for Assignment 4
   MOV    R5, #2            @ i = 2
   MOV    R0, #0            @ number of prime numbers = 0
   CMP    R1, #2            @ while (N > 2)
   BLT    Endlessthantwo    @ {

While1:
   CMP    R5, R1            @ while (i! = 2)
   BEQ    EndWhile1         @ {
   MOV    R2, #1            @ remainder = 1
   MOV    R3, #2            @ divisor = 2      

While2:
  CMP     R3, R5            @ while (i! = divisor)
  BEQ     EndWhile2         @ {
  CMP     R2, #0            @ while (remainder! = 0)
  BEQ     EndWhile2
  UDIV    R6, R5, R3        @ quotient = i / divisor  
  MUL     R7, R6, R3        @ result = quotient ∗ divisor
  SUB     R2, R5, R7        @ remainder = i − ( quotient ∗ divisor)
  ADD     R3, R3, #1        @ divisor = divisor + 1
  B       While2            @ }

EndWhile2:
  CMP     R2, #0            @ while (remainder! = 0)
  BEQ     End               @ {
  ADD     R0, R0, #1        @ result = number of prime numbers + 1


End:
ADD       R5, R5, #1       @ result = i + 1
B         While1           @ }

EndWhile1:
Endlessthantwo:

  @ End of program ... check your result

End_Main:
  BX    lr
