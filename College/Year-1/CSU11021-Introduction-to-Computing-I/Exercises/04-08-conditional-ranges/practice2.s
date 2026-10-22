  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ if (v < 10) {
  @ 	a = 1;
  @ }
  @ else if (v < 100) {
  @ 	a = 10;
  @ }
  @ else if (v < 1000) {
  @ 	a = 100;
  @ }
  @ else {
  @ 	a = 0;
  @ }  
   
  CMP   R1, #10
  BHS   ElseIf1
  MOV   R0, #1
  B     End
ElseIf1:
  CMP   R1, #100
  BGT   ElseIf2
  MOV   R0, #10
  B     End
ElseIf2:
  CMP   R1, #1000
  BGT   Else
  MOV   R0, #100
  B     End
Else:
  MOV   R0, #0
  B     End
End:

  @ End of program ... check your result

End_Main:
  BX    lr

.end