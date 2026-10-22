  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

@
@ bubblesort exercise
@ See the Exercises discussion board on Blackboard
@

Main:
MOV   R5, #0

DoWhile:
MOV   R6, #0
MOV   R8, #0

CMP   R5, #1
BEQ   EndDoWhile

ForLoop:
CMP   R6, R2
BEQ   CheckIfOrderComplete

If:
LDR   R0, [R1, R6, LSL #2]

SUB   R7, R6, #1
LDR   R3, [R1, R7, LSL #2]

CMP   R3, R0
BLT   ForLoop1
CMP   R3, #0
BEQ   ForLoop1

MOV   R4, R3
MOV   R3, R0
MOV   R0, R4

STR   R0, [R1,R6,LSL #2]
STR   R3, [R1,R7,LSL #2]

ADD   R6, R6, #1
B     ForLoop

ForLoop1:
ADD   R8, R8, #1
ADD   R6, R6, #1
B     ForLoop

CheckIfOrderComplete:
CMP   R8, R2
BLT   DoWhile

MOV   R5, #1
B     DoWhile

EndDoWhile:

End_Main:
  BX      LR

  .end