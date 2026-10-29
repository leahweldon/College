.syntax unified
.cpu cortex-m4
.thumb
.global Main

Main:
@ Follow the instructions in the handout for Assignment 6

@
@ TIP: To view the contents of setC while debugging, you can add
@ the following watch expression, remembering that the first value
@ listed should be the size of setC and the remaining values shown
@ should be the values in the set in memory.
@
@ (int [64])setC
@

@ Copy every element from A into C

LDR R3, [R1]            @ sizeA = word[adrA]
ADD R1, R1, #4          @ adrA += 4
ADD R7, R0, #4          @ tmpAdrC = adrC + 4 // leave space for size
MOV R4, #0              @ sizeC = 0
MOV R5, #0              @ count = 0

WhCpyA:
CMP R5, R3              @ while (count < sizeA)
BHS EndWhCpyA           @ {
LDR R6, [R1]            @ elem = word[adrA]

STR R6, [R7]            @ word[adrC] = elem
ADD R7, R7, #4          @ adrC += 4
ADD R4, R4, #1          @ sizeC++

ADD R1, R1, #4          @ adrA += 4
ADD R5, R5, #1          @ count++
B WhCpyA                @ }

EndWhCpyA:

@ For every element in B that is not already
@ in C, copy it into C

LDR R9, [R2]            @ sizeB = word[adrB]
ADD R2, R2, #4          @ adrB += 4
MOV R8, R4              @ start=sizeC
MOV R10, #4
MUL R8, R8, R10         @ startPosition = startPosition*4
MOV R5, #1              @ countB = 1

WhCpyB:
CMP R5, R9             @ while (countB<=sizeB)
BGT EndWhCpyB          @ {
LDR R11, [R2]          @ b = word[adrB]
ADD R2, R2, #4         @ adrB += 4 
MOV R6, #1             @ countA = 1
MOV R10, #0            @ found = 0
SUB R1, R1, R8         @ adrA = adrA - startPosition
WhLookInB:
CMP R6, R3             @ while (countA <= sizeA)
BGT EndWhLookInB       @ {
LDR R12, [R1]          @ a = word[adrA]
CMP R12, R11           @ if (a == b)
BNE EndIfFound
MOV R10, #1            @ found = 1
EndIfFound:
ADD R1, R1, #4         @ adrA += 4
ADD R6, R6, #1         @ count ++
B WhLookInB            @ }
EndWhLookInB:
CMP R10, #0            @ while ( found = 0)
BNE EndIfAlreadyFound  @ {
STR R11, [R7]          @ word[adrC] = elem
ADD R7, R7, #4         @ tmpAdrC += 4
ADD R4, R4, #1         @ sizeC++
EndIfAlreadyFound:
ADD R5, R5, #1         @ adrA += 4
B WhCpyB               @ }
EndWhCpyB:

@ Store the final size of C in memory
STR R4, [R0]           @ word[adrC] = sizeC
@ End of program ... check your result


End_Main:
BX lr
