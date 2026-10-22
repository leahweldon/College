  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Follow the instructions in the handout for Assignment 5

  @
  @ TIP: To view memory when debugging your program you can ...
  @
  @   Add the watch expression to see individual characters: (char[64])strA
  @
  @   OR
  @
  @   Add the watch expression to see the string: (char*)&strA
  @
  @   OR
  @
  @   Open a 'Memory View' specifying the address &strA and length at
  @   least 11. You can open a Memory View with ctrl-shift-p type
  @   'View Memory' (cmd-shift-p on a Mac).
  @
MOV   R2, #0x2D          @ chN = '-'
MOV   R3, #0x2B          @ chP = '+'


CMP   R1, #0             @ if Number = 0
BEQ   StoreZero          @ go to line 35
CMP   R1, #0             @ if Number < 0
BLT   Negative           @ go to line 40
BGT   Positive           @ otherwise go to line 46

StoreZero:
 MOV    R4, #'0'         @ ch = '0'
 STRB   R4, [R0]         @ byte [address] = ch
 B      EndContinue      

Negative:
 STRB   R2, [R0]         @ byte [address] = chN
 LDR    R4, =-1          
 MUL    R1, R1, R4       @ Number = Number * -1
 B      Continue         

Positive:
 STRB   R3, [R0]         @ byte [address] = chP
 B      Continue         

Continue:
MOV   R5, R1             @  Copy = Number
MOV   R6, #10            
MOV   R7, #1             @ Power of Ten = 1
WhileFindPower:
CMP   R5, #9             @ while (Copy > 9) 
BLE   EndWhileFindPower  @ {
UDIV  R5, R5, R6         @ Copy = copy / 10
MUL   R7, R7, R6         @ Power of ten = power of ten * 10
B     WhileFindPower     @ }  

EndWhileFindPower:
MOV   R5, R1             @ Copy = Number
MOV   R8, #0             @ Count of zeros = 0
Do:                      @ Do {
UDIV  R2, R5, R6         @ First Digits = Copy / 10
MUL   R3, R2, R6         
SUB   R3, R5, R3         @ Last Digit = Copy - First Digits * 10
CMP   R3, #0             @ if Last Digit = 0 {
BNE   EndIfIsZero
ADD   R8, R8, #1         @ Count of Zeros ++

EndIfIsZero:             @ }
UDIV  R5, R5, R6         @ Copy = Copy / 10
CMP   R3, #0             @ } while ( Last Digit == 0)
BEQ   Do                  
MOV   R5, R1             @ Copy = Number
WhileAddDigits:
CMP   R5, #0             @ while (Copy != 0) {
BEQ   EndWhileAddDigits
UDIV  R2, R5, R7         @ First Digit = Copy / Power of ten
MUL   R9, R2, R7        
SUB   R3, R5, R9         @ Last Digits = Copy - First Digit * Power of Ten
MOV   R5, R3             @ Copy = Last Digits
ADD   R4, R2, #'0'       @ Ch = First Digit + '0'
ADD   R0, R0, #1         @ Address++
STRB  R4, [R0]           @ byte [address] = ch
UDIV  R7, R7, R6         @ Power of Ten = Power of Ten / 10
B     WhileAddDigits     @ }

EndWhileAddDigits:
MOV   R4, #'0'           @ ch = '0'
MOV   R10, #1            @ Count = 1
WhileAddZeros:
CMP   R10, R8            @ while ( Count <= Count of Zeros) {
BGT   EndWhileAddZeros
ADD   R0, R0, #1         @ Address ++
STRB  R4, [R0]           @ byte [address] = ch
ADD   R10, R10, #1       @ Count ++
B     WhileAddZeros      @ }

EndWhileAddZeros:

EndContinue:
ADD   R0, R0, #1         @ Address ++
MOV   R4, #0             @ ch = null
STRB  R4, [R0]           @ byte [address] = ch


  @ End of program ... check your result


End_Main:
  BX    lr
