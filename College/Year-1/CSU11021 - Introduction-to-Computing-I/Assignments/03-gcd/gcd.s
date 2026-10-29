  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Follow the instructions in the handout for Assignment 3
While:
  CMP   R2, R3               
  BEQ   EndWh               @ while (a! = b){
  BGT   Greater             @ if (a > b)
  B     Less                @ if (a < b)

  Greater:
  SUB   R2, R2, R3          @ a = a - b
  B     While               @ }

  Less:
  SUB   R3, R3, R2          @ b = b - a
  B     While               @ }

EndWh:
MOV   R0, R2                @ result = value
B     End                   

End:                        @ Citation: Euclid's Algorithm
  

  @ End of program ... check your result

End_Main:
  BX    lr
