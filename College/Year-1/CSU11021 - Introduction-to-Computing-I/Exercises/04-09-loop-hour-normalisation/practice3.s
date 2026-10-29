  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:

  @ while (h >= 13) {
  @ 	h = h - 12;
  @ }

While:
  CMP   R0, #13
  BLT   EndWh
  SUB   R0, R0, #12
  B     While
EndWh:


  @ End of program ... check your result

End_Main:
  BX    lr

.end