  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ if (ch >= 'A' && ch <= 'Z') {
  @ 	ch = ch + 0x20;
  @ }

  CMP   R0, #'A'
  BLO   EndIf
  CMP   R0, #'Z'
  BHI   EndIf
  ADD   R0, R0, #0x20
EndIf:

  @ End of program ... check your result

End_Main:
  BX    lr

.end