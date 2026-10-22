  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb

  .global fp_add

@ CSU11022 Assignment 7 - Software floating-point addition
@ Restored/corrected in 2026 from Leah's 2022 implementation. The algorithm
@ decomposes both IEEE-754 values, aligns their signed fractions, adds them,
@ then normalises and re-encodes the result.

@ R0: first IEEE-754 value
@ R1: second IEEE-754 value
@ Return R0: IEEE-754 bit pattern for a + b
fp_add:
  PUSH    {R4-R11, LR}
  SUB     SP, SP, #4              @ maintain 8-byte alignment before BL

  MOV     R4, R0                  @ a
  MOV     R5, R1                  @ b

  MOV     R0, R4
  BL      fp_exp
  MOV     R6, R0                  @ expA

  MOV     R0, R5
  BL      fp_exp
  MOV     R7, R0                  @ expB

  MOV     R0, R4
  BL      fp_frac
  MOV     R8, R0                  @ fracA

  MOV     R0, R5
  BL      fp_frac
  MOV     R9, R0                  @ fracB

  @ Align fractions to the larger exponent.
  CMP     R6, R7
  BEQ     .LaddAligned
  BGT     .LaddAHasLargerExponent

  @ expB > expA: shift A right by expB-expA.
  SUB     R10, R7, R6
  ASR     R8, R8, R10
  MOV     R11, R7
  B       .LaddFractions

.LaddAHasLargerExponent:
  SUB     R10, R6, R7
  ASR     R9, R9, R10
  MOV     R11, R6
  B       .LaddFractions

.LaddAligned:
  MOV     R11, R6

.LaddFractions:
  ADD     R0, R8, R9
  CMP     R0, #0
  BNE     .LaddEncode
  MOVS    R0, #0
  B       .LaddDone

.LaddEncode:
  MOV     R1, R11
  BL      fp_enc

.LaddDone:
  ADD     SP, SP, #4
  POP     {R4-R11, PC}


@ Helper: unbiased exponent
fp_exp:
  LSRS    R0, R0, #23
  AND     R0, R0, #0xFF
  SUB     R0, R0, #127
  BX      LR


@ Helper: signed fraction including hidden bit
fp_frac:
  PUSH    {R4, LR}
  MOV     R4, R0
  LDR     R1, =0x007FFFFF
  AND     R0, R0, R1
  ORR     R0, R0, #0x00800000
  TST     R4, #0x80000000
  BEQ     .LaddFracDone
  NEG     R0, R0
.LaddFracDone:
  POP     {R4, PC}


@ Helper: normalise and encode signed fixed-point fraction
fp_enc:
  PUSH    {R4-R8, LR}

  MOV     R4, R0
  MOV     R5, R1

  CMP     R4, #0
  BNE     .LaddEncNonZero
  MOVS    R0, #0
  B       .LaddEncDone

.LaddEncNonZero:
  MOVS    R6, #0
  CMP     R4, #0
  BGE     .LaddEncMagnitudeReady
  LDR     R6, =0x80000000
  NEG     R4, R4

.LaddEncMagnitudeReady:
  LDR     R7, =0x00800000
  LDR     R8, =0x01000000

.LaddEncShiftRight:
  CMP     R4, R8
  BLO     .LaddEncShiftLeft
  LSR     R4, R4, #1
  ADD     R5, R5, #1
  B       .LaddEncShiftRight

.LaddEncShiftLeft:
  CMP     R4, R7
  BHS     .LaddEncNormalised
  LSL     R4, R4, #1
  SUB     R5, R5, #1
  B       .LaddEncShiftLeft

.LaddEncNormalised:
  LDR     R8, =0x007FFFFF
  AND     R4, R4, R8
  ADD     R5, R5, #127
  LSL     R5, R5, #23
  ORR     R0, R6, R5
  ORR     R0, R0, R4

.LaddEncDone:
  POP     {R4-R8, PC}

.end
