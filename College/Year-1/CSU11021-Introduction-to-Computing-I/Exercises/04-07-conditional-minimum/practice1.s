  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ if (a < b)
  @ {
  @   r = a;
  @ }
  @ else {
  @   r = b;
  @ }  

  CMP   R1, R2
  BHI   Else
  MOV   R0, R1
  B     End
Else:
  MOV   R0, R2
  B     End
End:

  @ End of program ... check your result

End_Main:
  BX    lr

.end