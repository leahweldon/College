  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb
  .global  Main

Main:
  LDRB R2, [R1], #1           @ ch = Byte[adr] && address++
  MOV R3, #0                  @ value = 0;
  MOV R8, #0                  @ signWasFoundBefore = false;
  MOV R9, #0                  @ pushedOnStack = false;
  MOV R10, #10                @ multiplication value = 10;

whileCheckIfNull:
  CMP R2, #0                  @ while ( ch != 0 )
  BEQ end                     @ {

whileCheckIfNumber:
  CMP R2, #0x30               @ while ( ch >= '0'
  BLO ifOperation             @ &&
  CMP R2, #0x39               @ ch <= '9')
  BHI ifOperation             @ {
  MUL R3, R3, R10             @ value = value * 10;
  SUB R4, R2, #0x30           @ ch = ch - '0';
  ADD R3, R3, R4              @ value = value + ch;
  LDRB R2, [R1], #1           @ ch = Byte[adr] && address++
  B whileCheckIfNumber        @ }

ifOperation:
  CMP R2, #0x20              @if ( R2 == space )
  BEQ spacing                @ {
  CMP R2, #0x2B              @if ( R2 == '+' )
  BEQ addition               @ {
  CMP R2, #0x2D              @if ( R2 == '-' )
  BEQ subtraction            @ {
  CMP R2, #0x2A              @if ( R2 == '*' )
  BEQ multiplication         @ {
  B whileCheckIfNull         @ }

spacing:
  CMP R8, #1                 @ if ( signWasFoundBefore == false )
  BEQ EndCheckSignWasBefore  @ {
  STR R3, [SP,#-4]!          @ push value to stack;
  MOV R9, #1                 @ pushedOnStack = true;
  EndCheckSignWasBefore:     @ }
  LDRB R2, [R1], #1          @ ch = Byte[adr] && address++;
  MOV R8, #0                 @ signWasFoundBefore = false;
  MOV R3, #0                 @ value = 0;
  B whileCheckIfNull         @ }

addition:
  LDR R5, [SP], #4           @ pop value1 from stack;
  LDR R6, [SP], #4           @ pop value2 from stack;
  ADD R7, R6, R5             @ value = value1 + value2 ;
  STR R7, [SP, #-4]!         @ push value to stack;
  LDRB R2, [R1], #1          @ ch = Byte[adr] && address++;
  MOV R8, #1                 @ signWasFoundBefore = true;
  MOV R3, #0                 @ value = 0;
  B whileCheckIfNull         @ }

subtraction:
  LDR R5, [SP], #4           @ pop value1 from stack;
  LDR R6, [SP], #4           @ pop value2 from stack;
  SUB R7, R6, R5             @ value = value2 - value1 ;
  STR R7, [SP, #-4]!         @ push value to stack;
  LDRB R2, [R1], #1          @ ch = Byte[adr] && address++;
  MOV R8, #1                 @ signWasFoundBefore = true;
  MOV R3, #0                 @ value = 0;
  B whileCheckIfNull         @ }

multiplication:
  LDR R5, [SP], #4           @ pop value1 from stack;
  LDR R6, [SP], #4           @ pop value2 from stack;
  MUL R7, R6, R5             @ value = value1 * value2;
  STR R7, [SP, #-4]!         @ push value to stack;
  LDRB R2, [R1], #1          @ ch = Byte[adr] && address++;
  MOV R8, #1                 @ signWasFoundBefore = true;
  MOV R3, #0                 @ value = 0;
  B whileCheckIfNull         @ }

end:
  CMP R9, #1                 @ if ( pushedOnStack == true )
  BNE elseNumberInVariable   @ {
  LDR R0, [SP], #4           @ pop value from stack to result ;
  B endIfStackOrVariable     @ }

elseNumberInVariable:        @ else {
  MOV R0, R3                 @ result = value;

endIfStackOrVariable:        @ }                       
  @
  @ You can use either
  @
  @   The System stack (R13/SP) with PUSH and POP operations
  @
  @   or
  @
  @   A user stack (R12 has been initialised for this purpose)
  @


  @ End of program ... check your result

End_Main:
  BX    lr

