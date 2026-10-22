  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb

  .global quicksort
  .global partition
  .global swap

@ CSU11022 Assignment 5 - Recursion / Quicksort
@ Restored in 2026 from Leah's 2022 implementation and the original
@ assignment pseudocode. The original file contained an unfinished second
@ recursive call and a malformed partition loop.

@ quicksort(array, lo, hi)
@ R0: array base
@ R1: lo
@ R2: hi
quicksort:
  PUSH    {R4-R8, LR}

  MOV     R4, R0                  @ array
  MOV     R5, R1                  @ lo
  MOV     R6, R2                  @ hi

  CMP     R5, R6
  BGE     .LqsDone

  MOV     R0, R4
  MOV     R1, R5
  MOV     R2, R6
  BL      partition
  MOV     R7, R0                  @ pivot index

  @ quicksort(array, lo, pivot - 1)
  MOV     R0, R4
  MOV     R1, R5
  SUB     R2, R7, #1
  BL      quicksort

  @ quicksort(array, pivot + 1, hi)
  MOV     R0, R4
  ADD     R1, R7, #1
  MOV     R2, R6
  BL      quicksort

.LqsDone:
  POP     {R4-R8, PC}


@ Lomuto partition scheme
@ R0: array base
@ R1: lo
@ R2: hi
@ Return R0: pivot index
partition:
  PUSH    {R4-R10, LR}

  MOV     R4, R0                  @ array
  MOV     R5, R1                  @ lo
  MOV     R6, R2                  @ hi
  LDR     R7, [R4, R6, LSL #2]   @ pivot = array[hi]
  MOV     R8, R5                  @ i = lo
  MOV     R9, R5                  @ j = lo

.LpartLoop:
  CMP     R9, R6                  @ for j = lo; j < hi; j++
  BGE     .LpartAfterLoop

  LDR     R10, [R4, R9, LSL #2]
  CMP     R10, R7
  BGE     .LpartNext

  MOV     R0, R4
  MOV     R1, R8
  MOV     R2, R9
  BL      swap
  ADD     R8, R8, #1

.LpartNext:
  ADD     R9, R9, #1
  B       .LpartLoop

.LpartAfterLoop:
  MOV     R0, R4
  MOV     R1, R8
  MOV     R2, R6
  BL      swap

  MOV     R0, R8
  POP     {R4-R10, PC}


@ swap(array, a, b)
@ R0: array base
@ R1: first index
@ R2: second index
swap:
  LDR     R3, [R0, R1, LSL #2]
  LDR     R12, [R0, R2, LSL #2]
  STR     R12, [R0, R1, LSL #2]
  STR     R3, [R0, R2, LSL #2]
  BX      LR

.end
