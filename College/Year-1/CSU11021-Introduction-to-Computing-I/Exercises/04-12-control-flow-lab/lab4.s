  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ 
  @ If x is a value in R1, translate the following pseudocode
  @   into ARM Assembly Langauge
  @
  @ if (x >= 5) {
  @   x = 0;
  @ }
  @

   CMP   R1, #5
   BLO   EndIf1

   MOV   R1, #0
   
EndIf1:

  @ 
  @ If y is a value in R2, translate the following pseudocode
  @   into ARM Assembly Langauge
  @
  @ if (y != 0) {
  @   y = y * 2;
  @ }
  @ else {
  @   y = 1;
  @ }
  @

  CMP   R2, #0
  BEQ   Else2

  MOV   R11, #2
  MUL   R2, R2, R11
  
  B    EndIf2

Else2:

  MOV   R11, #1

Endif2:

  @ 
  @ If z is a value in R3, translate the following pseudocode
  @   into ARM Assembly Langauge
  @
  @ if (z >= 13 && z <= 23) {
  @   z = z - 12;
  @ else if (z == 0) {
  @   z = 12;
  @ }
  @


  CMP   R3, #13
  BLO   Else3
  CMP   R3, #23
  BHI   Else3
  SUB   R3, R3, #12
  B     EndIf3

Else3:
  CMP   R3, #0
  BNE   EndIf3
  MOV   R3, #12
EndIf3:  

  @ 
  @ If a and b are values in R4 and R5, translate the following
  @   pseudocode into ARM Assembly Langauge
  @
  @ while (a >= 5) {
  @   b = b + (2 * a);
  @   a = a - 5;
  @ }
  @

End_Main:
  BX    lr

.end