  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb

  .global fp_exp
  .global fp_frac
  .global fp_enc

@ CSU11022 Assignment 6 - IEEE-754 decomposition and encoding
@ Restored/corrected in 2026 from Leah's 2022 implementation and the original
@ assignment interface. The representation used by the assignment treats the
@ returned fraction as a signed fixed-point value with the radix point between
@ bits 22 and 23.

@ Obtain the unbiased exponent of a normal IEEE-754 single-precision value.
@ R0: IEEE-754 bit pattern
@ Return R0: signed exponent
fp_exp:
  LSRS    R0, R0, #23
  AND     R0, R0, #0xFF
  SUB     R0, R0, #127
  BX      LR


@ Obtain the signed fraction including the hidden bit.
@ R0: IEEE-754 bit pattern
@ Return R0: signed fixed-point fraction
fp_frac:
  PUSH    {R4, LR}

  MOV     R4, R0
  LDR     R1, =0x007FFFFF
  AND     R0, R0, R1
  ORR     R0, R0, #0x00800000

  TST     R4, #0x80000000
  BEQ     .LfracDone
  NEG     R0, R0

.LfracDone:
  POP     {R4, PC}


@ Encode a signed fixed-point fraction and signed exponent as IEEE-754.
@ Fractions are normalised before encoding.
@ R0: signed fraction
@ R1: signed exponent
@ Return R0: IEEE-754 single-precision bit pattern
fp_enc:
  PUSH    {R4-R8, LR}

  MOV     R4, R0                  @ signed fraction
  MOV     R5, R1                  @ exponent

  CMP     R4, #0
  BNE     .LencNonZero
  MOVS    R0, #0
  B       .LencDone

.LencNonZero:
  MOVS    R6, #0                  @ sign bit
  CMP     R4, #0
  BGE     .LencMagnitudeReady
  LDR     R6, =0x80000000
  NEG     R4, R4                  @ magnitude

.LencMagnitudeReady:
  LDR     R7, =0x00800000         @ hidden-bit position
  LDR     R8, =0x01000000         @ one bit above normalised range

  @ If magnitude is too large, shift right and increase exponent.
.LencShiftRight:
  CMP     R4, R8
  BLO     .LencShiftLeft
  LSR     R4, R4, #1
  ADD     R5, R5, #1
  B       .LencShiftRight

  @ If magnitude is too small, shift left and decrease exponent.
.LencShiftLeft:
  CMP     R4, R7
  BHS     .LencNormalised
  LSL     R4, R4, #1
  SUB     R5, R5, #1
  B       .LencShiftLeft

.LencNormalised:
  @ Remove hidden bit and encode biased exponent.
  LDR     R8, =0x007FFFFF
  AND     R4, R4, R8
  ADD     R5, R5, #127
  LSL     R5, R5, #23
  ORR     R0, R6, R5
  ORR     R0, R0, R4

.LencDone:
  POP     {R4-R8, PC}

.end
