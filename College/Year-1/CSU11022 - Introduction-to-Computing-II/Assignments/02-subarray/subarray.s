  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb
  .global  Main

Main:
SUB    R4, R1, R3            @ ArrayLimit = size of ArrayA - size of ArrayB;
MOV    R5, #0                @ isSubArray = FALSE;
MOV    R6, #0                @ ra = 0;

while1:
CMP    R5, #0                 @ while (isSubArray == FALSE
BNE    Result                 @                 && 
CMP    R6, R4                 @             ra <= ArrayLimit)
BGT    Result                 @ {
MOV    R7, #0                 @ ca = 0;

while2:
CMP    R5, #0                 @ while (isSubArray == FALSE
BNE    endWhile1              @                 && 
CMP    R7, R4                 @             ca <= ArrayLimit)
BGT    endWhile1              @ {
MOV    R5, #1                 @ isSubArray = TRUE;
MOV    R8, #0                 @ rb = 0;

while3:
CMP    R5, #1                 @ while (isSubArray == TRUE
BNE    endWhile2              @                 && 
CMP    R8, R3                 @                 rb < NB)
BGE    endWhile2              @ {
MOV    R9, #0                 @ cb = 0;

while4:
CMP    R5, #1                 @ while (isSubArray == TRUE
BNE    endWhile3              @                 && 
CMP    R9, R3                 @                  cb < NB)
BGE    endWhile3              @ {
  
ADD    R10, R6, R8             @ [ra + rb];
MUL    R10, R10, R1            @ index = row * row_size;
ADD    R12, R7, R9             @ [ca + cb];
ADD    R10, R10, R12           @ index = index + column;
LDR    R10, [R0, R10, LSL #2]  @ elemA = arrayA[ra+rb][ca+cb];

MUL    R11, R8, R3             @ index = row * row_size;
ADD    R11, R11, R9             @ index = index + column;
LDR    R11, [R2, R11, LSL #2]  @ elemB = arrayB[rb][cb];

CMP    R10, R11               @ if (elemA != elemB)
BEQ    endWhile4              @ {
MOV    R5, #0                 @ isSubArray = FALSE;


endWhile4:
ADD    R9, R9, #1             @ cb++
B      while4                 @ {

endWhile3:
ADD    R8, R8, #1             @ rb++;
B      while3                 @ {

endWhile2:
ADD    R7, R7, #1             @ ca++;
B      while2                 @ {

endWhile1:
ADD    R6, R6, #1             @ ra++;
B      while1                 @ }

Result:
MOV    R0, R5                 @ result = isSubArray;

  @ End of program ... check your result

End_Main:
  BX    lr

