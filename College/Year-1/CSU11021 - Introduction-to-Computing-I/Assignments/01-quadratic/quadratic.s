  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Write an ARM Assembly Language program to evaluate
  @   ax^2 + bx + c for given values of a, b, c and x

  MUL   R0, R1, R1    @ result = x * x
  MUL   R0, R0, R2    @ result = result * a
  MUL   R5, R1, R3    @ result = b * x
  ADD   R0, R5, R0    @ result = ax^2 + bx
  ADD   R0, R0, R4    @ result = ax^2 + bx + c 


  @ End of program ... check your result

End_Main:
  BX    lr
