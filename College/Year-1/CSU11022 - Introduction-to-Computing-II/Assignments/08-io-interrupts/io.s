  .syntax unified
  .cpu cortex-m4
  .thumb
  .global Main
  .global SysTick_Handler
  .global EXTI0_IRQHandler

  .include "definitions.s"

  .equ    BLINK_PERIOD, 1000

@ CSU11022 Assignment 8 - I/O and interrupts
@ Completed/reconstructed in 2026 from Leah's surviving 2022 partial solution,
@ the original Trinity starter, and the course I/O/interrupt examples.
@ This is not represented as the exact code submitted in 2022.
@
@ Final combined behaviour:
@   - Configure all four on-board LEDs as GPIO outputs.
@   - Use SysTick interrupts to toggle LD4 (green) once per second.
@   - Use the user-button EXTI0 interrupt to toggle LD3, LD5 and LD6.
@   - LD4 remains independent of the button-driven LEDs.

Main:
  PUSH    {R4-R5, LR}

  @ Enable GPIO port D clock.
  LDR     R4, =RCC_AHB1ENR
  LDR     R5, [R4]
  ORR     R5, R5, RCC_AHB1ENR_GPIODEN
  STR     R5, [R4]

  @ Configure LD3, LD4, LD5 and LD6 as outputs.
  LDR     R4, =GPIOD_MODER
  LDR     R5, [R4]

  BIC     R5, R5, #(0b11 << (LD3_PIN * 2))
  ORR     R5, R5, #(0b01 << (LD3_PIN * 2))
  BIC     R5, R5, #(0b11 << (LD4_PIN * 2))
  ORR     R5, R5, #(0b01 << (LD4_PIN * 2))
  BIC     R5, R5, #(0b11 << (LD5_PIN * 2))
  ORR     R5, R5, #(0b01 << (LD5_PIN * 2))
  BIC     R5, R5, #(0b11 << (LD6_PIN * 2))
  ORR     R5, R5, #(0b01 << (LD6_PIN * 2))

  STR     R5, [R4]

  @ Initialise 1-second countdown.
  LDR     R4, =countdown
  LDR     R5, =BLINK_PERIOD
  STR     R5, [R4]

  @ Configure SysTick for a 1 ms interrupt at a 16 MHz system clock.
  LDR     R4, =SYSTICK_CSR
  MOVS    R5, #0
  STR     R5, [R4]

  LDR     R4, =SYSTICK_LOAD
  LDR     R5, =15999
  STR     R5, [R4]

  LDR     R4, =SYSTICK_VAL
  MOVS    R5, #1
  STR     R5, [R4]

  LDR     R4, =SYSTICK_CSR
  MOVS    R5, #7                  @ CLKSOURCE | TICKINT | ENABLE
  STR     R5, [R4]

  @ Configure EXTI line 0 for a falling-edge button interrupt.
  LDR     R4, =EXTI_IMR
  LDR     R5, [R4]
  ORR     R5, R5, #1
  STR     R5, [R4]

  LDR     R4, =EXTI_FTSR
  LDR     R5, [R4]
  ORR     R5, R5, #1
  STR     R5, [R4]

  @ Ensure rising-edge detection is disabled for line 0.
  LDR     R4, =EXTI_RTSR
  LDR     R5, [R4]
  BIC     R5, R5, #1
  STR     R5, [R4]

  @ Enable NVIC interrupt 6 (EXTI0).
  LDR     R4, =NVIC_ISER
  MOV     R5, #(1 << 6)
  STR     R5, [R4]

.Lidle:
  B       .Lidle

  POP     {R4-R5, PC}


@ SysTick interrupt: toggle LD4 every BLINK_PERIOD milliseconds.
  .type  SysTick_Handler, %function
SysTick_Handler:
  PUSH    {R4-R5, LR}

  LDR     R4, =countdown
  LDR     R5, [R4]
  CMP     R5, #0
  BEQ     .LsystickToggle

  SUB     R5, R5, #1
  STR     R5, [R4]
  B       .LsystickAcknowledge

.LsystickToggle:
  LDR     R4, =GPIOD_ODR
  LDR     R5, [R4]
  EOR     R5, R5, #(1 << LD4_PIN)
  STR     R5, [R4]

  LDR     R4, =countdown
  LDR     R5, =BLINK_PERIOD
  STR     R5, [R4]

.LsystickAcknowledge:
  LDR     R4, =SCB_ICSR
  LDR     R5, =SCB_ICSR_PENDSTCLR
  STR     R5, [R4]

  POP     {R4-R5, PC}


@ Button interrupt: toggle LD3, LD5 and LD6 while LD4 continues blinking
@ independently under SysTick.
  .type  EXTI0_IRQHandler, %function
EXTI0_IRQHandler:
  PUSH    {R4-R5, LR}

  LDR     R4, =GPIOD_ODR
  LDR     R5, [R4]
  EOR     R5, R5, #(1 << LD3_PIN)
  EOR     R5, R5, #(1 << LD5_PIN)
  EOR     R5, R5, #(1 << LD6_PIN)
  STR     R5, [R4]

  @ Clear EXTI line 0 pending flag.
  LDR     R4, =EXTI_PR
  MOVS    R5, #1
  STR     R5, [R4]

  POP     {R4-R5, PC}


  .section .data
countdown:
  .space  4

.end
