  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Write a program to compute 4x^2+3x

  MUL   R0, R1, R1    @ result = x * x
  MOV   R2, #4
  MUL   R0, R0, R2    @ result = result * 4

  MOV   R2, #3
  MUL   R2, R1, R2    @tmp = x * 3

  ADD   R0, R0, R2    @ result = result + tmp
     
  @ End of program ... check your result

End_Main:
  BX    lr
