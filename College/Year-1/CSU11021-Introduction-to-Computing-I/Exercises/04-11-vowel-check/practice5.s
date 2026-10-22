  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ if (ch=='a' || ch=='e' || ch=='i' || ch=='o' || ch=='u')
  @ {
  @ 	v = 1;
  @ }
  @ else
  @ {
  @ 	v = 0;
  @ }

  CMP   R1, #'a'
  BEQ   Then
  CMP   R1, #'e'
  BEQ   Then
  CMP   R1, #'i'
  BEQ   Then
  CMP   R1, #'o'
  BEQ   Then
  CMP   R1, #'u'
  BEQ   Then
  MOV   R0, #0
  B     End
Then:
  MOV   R0, #1
  B     End
End:

  @ End of program ... check your result

End_Main:
  BX    lr

.end