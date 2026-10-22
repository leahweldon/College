  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Follow the instructions in the handout for Assignment 2

  CMP   R5, #10                   
  BEQ   Decimal            @if R5 = #10 skip to "Decimal"

  CMP   R5, #2
  BEQ   Binary             @if R5 = #2 skip to "Binary"

  CMP   R5, #8
  BEQ   Octal              @if R5 = #8 skip to "Octal"

  CMP   R5, #16
  BEQ   Hexadecimal        @if R5 = #16 skip to "Hexadecimal"



  Decimal:
  MOV   R0, #0x30          @ tmp = #0x30
  SUB   R4, R4, R0         @ result = 1st - tmp
  SUB   R3, R3, R0         @ result = 2nd - tmp 
  SUB   R2, R2, R0         @ result = 3rd - tmp
  SUB   R1, R1, R0         @ result = 4th - tmp 

  MOV   R0, #1000          @ tmp = #1000
  MUL   R4, R4, R0         @ result = 1st * tmp
  MOV   R0, #100           @ tmp = #100
  MUL   R3, R3, R0         @ result = 2nd * tmp
  MOV   R0, #10            @ tmp = #10
  MUL   R2, R2, R0         @ result = 3rd * tmp

  ADD   R0, R4, R3         @ result = 1st + 2nd
  ADD   R0, R0, R2         @ result = result + 3rd
  ADD   R0, R0, R1         @ final result = result + 4th
  B     End                @ skip to end

  Binary:
  MOV   R0, #0x30          @ tmp = #0x30
  SUB   R4, R4, R0         @ result = 1st - tmp 
  SUB   R3, R3, R0         @ result = 2nd - tmp
  SUB   R2, R2, R0         @ result = 3rd - tmp
  SUB   R1, R1, R0         @ result = 4th - tmp

  CMP   R4, #0             @ compare if 1st = 0 
  BEQ   three              @ if 1st = 0 then skip to next place value
  MOV   R4, #8             @ if 1st = 1 then new value = 8
  three:
  CMP   R3, #0             @ compare if 2nd = 0 
  BEQ   two                @ if 2nd = 0 then skip to next place value
  MOV   R3, #4             @ if 2nd = 1 then new value = 4
  two:
  CMP   R2, #0             @ compare if 3rd = 0 
  BEQ   one                @ if 3rd = 0 then skip to next place value
  MOV   R2, #2             @ if 3rd = 1 then new value = 2
  one:
  CMP   R1, #0             @ compare if 4th = 0 
  BEQ   addition           @ if 4th = 0 then skip to addition
  MOV   R1, #1             @ if 1st = 1 then new value = 1
  addition:
  ADD   R4, R4, R3         @ result = 1st + 2nd
  ADD   R0, R4, R2         @ result = result + 3rd 
  ADD   R0, R0, R1         @ result = result + 4th
  B     End                @ skip to end

  Octal:
  MOV   R0, #0x30          @ tmp = #0x30
  SUB   R4, R4, R0         @ result = 1st - tmp
  SUB   R3, R3, R0         @ result = 2nd - tmp
  SUB   R2, R2, R0         @ result = 3rd - tmp
  SUB   R1, R1, R0         @ result = 4th - tmp

  MOV   R0, #512           @ tmp = #512  
  MUL   R4, R4, R0         @ result = 1st * tmp
  MOV   R0, #64            @ tmp = #64
  MUL   R3, R3, R0         @ result = 2nd * tmp
  MOV   R0, #8             @ tmp = #8
  MUL   R2, R2, R0         @ result = 3rd * tmp
  MOV   R0, #1             @ tmp = #1
  MUL   R1, R1, R0         @ result = 4th * tmp

  ADD   R0, R4, R3         @ result = 1st + 2nd
  ADD   R0, R0, R2         @ result = result + 3rd
  ADD   R0, R0, R1         @ result = result + 4th
  B     End                @ skip to end

  Hexadecimal:
  MOV  R5, #0x39           @ tmp = #0x39
  MOV  R8, #0x30           @ tmp = #0x30

  CMP  R4, R5              @ compare 1st with #0x30
  BLE  Number4             @ if less than or equal to tmp then skip to Number4

  MOV  R0, #0x40           @ tmp = #0x40
  SUB  R4, R4, R0          @ result = 1st - tmp
  MOV  R6, #9              @ tmp = #9
  ADD  R4, R4, R6          @ result = 1st + tmp
  MOV  R7, #4096           @ tmp = #4096
  MUL  R4, R4, R7          @ result = 1st * tmp
  B    Section3            @ skip to Section3
  Number4:
  SUB  R4, R4, R8          @ result = 1st - tmp
  MOV  R0, #4096           @ tmp = #4096
  MUL  R4, R4, R0          @ result = 1st * tmp

  Section3:
  CMP  R3, R5              @ compare 2nd with #0x30
  BLE  Number3             @ if less than or equal to tmp then skip to Number3

  MOV  R0, #0x40           @ tmp = #0x40
  SUB  R3, R3, R0          @ result = 2nd - tmp
  MOV  R6, #9              @ tmp = #9
  ADD  R3, R3, R6          @ result = 2nd + tmp
  MOV  R7, #256            @ tmp = #256
  MUL  R3, R3, R7          @ result = 2nd * tmp
  B    Section2            @ skip to Section2
  Number3:
  SUB  R3, R3, R8          @ result = 2nd - tmp
  MOV  R0, #256            @ tmp = #256
  MUL  R3, R3, R0          @ result = 2nd * tmp
  
  Section2:
  CMP  R2, R5              @ compare 3rd with #0x30 
  BLE  Number2             @ if less than or equal to tmp then skip to Number2

  MOV  R0, #0x40           @ tmp = #0x40
  SUB  R2, R2, R0          @ result = 3rd - tmp
  MOV  R6, #9              @ tmp = #9
  ADD  R2, R2, R6          @ result = 3rd + tmp
  MOV  R7, #16             @ tmp = #16
  MUL  R2, R2, R7          @ result = 3rd * tmp
  B    Section1            @ skip to Section1
  Number2:
  SUB R2, R2, R8           @ result = 3rd - tmp
  MOV  R0, #16             @ tmp = #16
  MUL  R2, R2, R0          @ result = 3rd * tmp

  Section1:
  CMP  R1, R5              @ compare 4th with #0x30
  BLE  Number1             @ if less than or equal to tmp then skip to Number1

  MOV  R0, #0x40           @ tmp = #0x40
  SUB  R1, R1, R0          @ result = 4th - tmp
  MOV  R6, #9              @ tmp = #9
  ADD  R1, R1, R6          @ result = 4th + tmp
  MOV  R7, #1              @ tmp = #1
  MUL  R1, R1, R7          @ result = 4th * tmp
  B    Addition            @ skip to Additon
  Number1:
  SUB  R1, R1, R8          @ result = 4th - tmp
  MOV  R0, #1              @ tmp = #1
  MUL  R1, R1, R0          @ result = 4th * tmp

  Addition:
  ADD  R0, R4, R3          @ result = 1st + 2nd
  ADD  R0, R0, R2          @ result = result + 3rd
  ADD  R0, R0, R1          @ result = result + 4th
  B    End                 @ skip to end
 
 End:

  @ End of program ... check your result

End_Main:
  BX    lr
