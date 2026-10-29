  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Write a program to compute x^3−4x^2+3x+8 where x is a value in R1

 MUL   R4, R1, R1    @ x^2
 MUL   R0, R4, R1    @ x^3

 LDR   R5, =-4
 MUL   R5, R4, R5    @ -4x^2
 ADD   R0, R0, R5    @ x^3 - 4x^2

 LDR   R4, =3
 MUL   R4, R1, R4    @ 3x
 ADD   R0, R0, R4    @ x^3 -4x^2 = 3x

 ADD   R0, R0, #8    @ x^3 -4x^2 + 3x + 8

  @ End of program ... check your result

End_Main:
  BX    lr
