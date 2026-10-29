  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb

  .global  get9x9
  .global  set9x9
  .global  average9x9
  .global  blur9x9

@ CSU11022 Assignment 4 - Subroutines
@ Reconstructed in 2026 from the original Trinity starter file and test harness.
@ This is not represented as the exact code submitted in 2022.

@ get9x9
@ Return array[r][c] for a 9x9 row-major array of 32-bit words.
@ Invalid indices return 0.
@
@ R0: array base address
@ R1: row (0..8)
@ R2: column (0..8)
@ Return R0: element value (or 0 for invalid indices)
get9x9:
  PUSH    {R4-R5, LR}

  CMP     R1, #0
  BLT     .LgetInvalid
  CMP     R1, #8
  BGT     .LgetInvalid
  CMP     R2, #0
  BLT     .LgetInvalid
  CMP     R2, #8
  BGT     .LgetInvalid

  @ index = (row * 9) + column
  ADD     R4, R1, R1, LSL #3
  ADD     R4, R4, R2
  LDR     R0, [R0, R4, LSL #2]
  B       .LgetDone

.LgetInvalid:
  MOVS    R0, #0

.LgetDone:
  POP     {R4-R5, PC}


@ set9x9
@ Set array[r][c] = value for a 9x9 row-major array of 32-bit words.
@ Invalid indices are ignored.
@
@ R0: array base address
@ R1: row (0..8)
@ R2: column (0..8)
@ R3: value
set9x9:
  PUSH    {R4-R5, LR}

  CMP     R1, #0
  BLT     .LsetDone
  CMP     R1, #8
  BGT     .LsetDone
  CMP     R2, #0
  BLT     .LsetDone
  CMP     R2, #8
  BGT     .LsetDone

  @ index = (row * 9) + column
  ADD     R4, R1, R1, LSL #3
  ADD     R4, R4, R2
  STR     R3, [R0, R4, LSL #2]

.LsetDone:
  POP     {R4-R5, PC}


@ average9x9
@ Calculate the integer average of all elements within radius n of array[r][c],
@ clipped to the bounds of the 9x9 array. The centre element is included.
@
@ R0: array base address
@ R1: row
@ R2: column
@ R3: radius (>= 0)
@ Return R0: integer average, or 0 for invalid centre/radius
average9x9:
  PUSH    {R4-R11, LR}
  SUB     SP, SP, #4              @ maintain 8-byte stack alignment before BL

  @ Validate centre and radius.
  CMP     R1, #0
  BLT     .LavgInvalid
  CMP     R1, #8
  BGT     .LavgInvalid
  CMP     R2, #0
  BLT     .LavgInvalid
  CMP     R2, #8
  BGT     .LavgInvalid
  CMP     R3, #0
  BLT     .LavgInvalid

  MOV     R4, R0                  @ array base

  @ rowStart = max(0, row - radius)
  SUBS    R5, R1, R3
  BPL     .LrowStartReady
  MOVS    R5, #0
.LrowStartReady:

  @ rowEnd = min(8, row + radius)
  ADDS    R6, R1, R3
  CMP     R6, #8
  BLE     .LrowEndReady
  MOVS    R6, #8
.LrowEndReady:

  @ colStart = max(0, col - radius)
  SUBS    R7, R2, R3
  BPL     .LcolStartReady
  MOVS    R7, #0
.LcolStartReady:
  MOV     R11, R7                 @ preserve initial column

  @ colEnd = min(8, col + radius)
  ADDS    R8, R2, R3
  CMP     R8, #8
  BLE     .LcolEndReady
  MOVS    R8, #8
.LcolEndReady:

  MOVS    R9, #0                  @ sum
  MOVS    R10, #0                 @ count

.LavgRowLoop:
  CMP     R5, R6
  BGT     .LavgFinished
  MOV     R7, R11

.LavgColLoop:
  CMP     R7, R8
  BGT     .LavgNextRow

  MOV     R0, R4
  MOV     R1, R5
  MOV     R2, R7
  BL      get9x9
  ADD     R9, R9, R0
  ADD     R10, R10, #1
  ADD     R7, R7, #1
  B       .LavgColLoop

.LavgNextRow:
  ADD     R5, R5, #1
  B       .LavgRowLoop

.LavgFinished:
  UDIV    R0, R9, R10
  B       .LavgDone

.LavgInvalid:
  MOVS    R0, #0

.LavgDone:
  ADD     SP, SP, #4
  POP     {R4-R11, PC}


@ blur9x9
@ Fill a second 9x9 array with neighbourhood averages calculated from the
@ original array using average9x9 and the supplied radius.
@
@ R0: original array base address
@ R1: output array base address
@ R2: radius
blur9x9:
  PUSH    {R4-R8, LR}

  MOV     R4, R0                  @ original array
  MOV     R5, R1                  @ output array
  MOV     R6, R2                  @ radius
  MOVS    R7, #0                  @ row

.LblurRowLoop:
  CMP     R7, #8
  BGT     .LblurDone
  MOVS    R8, #0                  @ column

.LblurColLoop:
  CMP     R8, #8
  BGT     .LblurNextRow

  MOV     R0, R4
  MOV     R1, R7
  MOV     R2, R8
  MOV     R3, R6
  BL      average9x9

  MOV     R3, R0                  @ averaged value
  MOV     R0, R5
  MOV     R1, R7
  MOV     R2, R8
  BL      set9x9

  ADD     R8, R8, #1
  B       .LblurColLoop

.LblurNextRow:
  ADD     R7, R7, #1
  B       .LblurRowLoop

.LblurDone:
  POP     {R4-R8, PC}

.end
