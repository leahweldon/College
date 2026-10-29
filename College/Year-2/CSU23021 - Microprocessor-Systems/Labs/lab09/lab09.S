#include "hardware/regs/addressmap.h"
#include "hardware/regs/io_bank0.h"
#include "hardware/regs/timer.h"
#include "hardware/regs/m0plus.h"

.syntax unified
.cpu    cortex-m0plus
.thumb
.global main_asm
.align 4

.equ    ALRM_ISR_OFFSET, 0x40           @ ALARM0 is int #0 (vector table entry 16)
.equ    ADC_INPUT, 4                    @ Specify ADC input 
.equ    DFLT_ALARM_TIME, 1000000        @ Specify the default alarm timeout


@ Entry point to the ASM portion of the program
main_asm:
    bl      initialise_ADC              @ Branch to initialise the ADC and temperature sensor
    bl      install_alarm_isr           @ Branch to initalise the alarm ISR
    ldr     r7, =DFLT_ALARM_TIME        @ Moving time delay into R7 
main_loop:
    bl      set_alarm                   @ Branch to set a new alarm
    wfi                                 @ Wait for interrupt
    mov    r0, r8                       @ Move R8 to R0 and store it  (Get the raw ADC value from the shared data segement (r5))
    bl      temp_reading                @ Branch to temp_reading to change the LED colour and create a float number
    b       main_loop                   @ Branch back to main_loop

@ Initialising ADC and temperature sensor
initialise_ADC:
    push    {lr}                        @ Store the link register to the stack
    movs    r0, #ADC_INPUT              @ Move the ADC_INPUT value into R0
    bl      asm_adc_initialise          @ Branch to initialise the ADC and to enable  temp sensor
    bl      asm_adc_input               @ Branch to select the input
    pop     {pc}                        @ Pop the link register from the stack to the program counter


@ Enable alarm timer interrupts and set an alarm
set_alarm:
    movs    r1, #0x1
    ldr     r3, =TIMER_BASE                                @ Load the TIMER_BASE address into r1
    ldr     r4, =TIMER_TIMELR_OFFSET                       @ Load the TIMER_TIMELR_OFFSET address into r2     
    adds     r2, r3, r4                                     @ Add the TIMER_BASE and TIMER_TIMELR_OFFSET into r1
    str     r1, [r2]                                       @ Store new value into r1 
    ldr     r3, =TIMER_BASE                                @ Load the TIMER_BASE address into r1
    ldr     r4, =TIMER_TIMELR_OFFSET                       @ Load the TIMER_TIMELR_OFFSET address into r2     
    adds     r2, r3, r4                                     @ Add the TIMER_BASE and TIMER_TIMELR_OFFSET into r1
    ldr     r5, [r2]                                       @ Load the addition into r5
    movs    r1, r7                                         @ Move the default alarm time into r1
    add     r1, r5                                         @ Add the addition value to the default alarm time
    ldr     r3, =TIMER_BASE                                @ Load the TIMER_BASE into r6
    ldr     r4, =TIMER_ALARM0_OFFSET                       @ Load the TIMER_ALARM0_OFFSET into r7
    adds     r2, r3, r4                                     @ Add TIMER_ALARM0_OFFSET and TIMER_BASE into r6
    str     r1, [r2]                                       @ Store new value into r1 
    bx      lr                                             @ Exit subroutine      


@ Setting up the interrupt service routine (ISR) for ALARM interrupt in the RAM vector table and enables interrupt
install_alarm_isr:
   ldr   r2, =PPB_BASE                          @ Load address of peripheral base (PPB) into r2
   ldr   r3, =M0PLUS_VTOR_OFFSET                @ Load offset of vector table offset register into r3
   add   r2, r3                                 @ Add vector table offset register offset to PPB base
   ldr   r1, [r2]                               @ Load current value of vector table into r1
   ldr   r2, =ALRM_ISR_OFFSET                   @ Load offset of ALARM0 ISR vector into r2
   add   r2, r1                                 @ Add ALARM0 ISR vector offset to vector table base
   ldr   r0, =alarm_isr                         @ Load address of the alrm_isr function into r0
   str   r0, [r2]                               @ Store address of the alrm_isr function in ALARM0 ISR vector

   ldr   r2, =PPB_BASE                          @ Load address of peripheral base (PPB) into r2
   ldr   r3, =M0PLUS_NVIC_ICPR_OFFSET           @ Load offset of interrupt clear-pending register (ICPR) into r3
   add   r2, r3                                 @ Add ICPR offset to PPB base
   ldr   r1, [r2]                               @ Load current value of ICPR into r1
   movs  r3, #0x1                               @ Load value to clear ALARM0 IRQ bit in r3
   orrs  r1, r1, r3                             @ Set the bit for ALARM0 IRQ in the ICPR, this interrupt pending status
   str   r1, [r2]                               @ Store updated value of ICPR back to ICPR register to clear interrupt pending status

   ldr   r2, =PPB_BASE                          @ Load address of peripheral base (PPB) into r2
   ldr   r3, =M0PLUS_NVIC_ISER_OFFSET           @ Load offset of interrupt set-enable register (ISER) into r3
   add   r2, r3                                 @ Add ISER offset to  PPB base
   ldr   r1, [r2]                               @ Load current value of ISER into r1
   movs  r3, #0x1                               @ Load value to enable ALARM0 IRQ bit in r3
   orrs  r1, r1, r3                             @ Set the bit for ALARM0 IRQ in ISER to enable the interrupt
   str   r1, [r2]                               @ Store updated value of tISER back to ISER register to enable the interrupt
   bx    lr                                     @ Return from subroutine

.thumb_func 

alarm_isr:
    push    {lr}                                @ Store the link register to the stack 
    bl      read_temp_sensor                    @ Branch to read ADC value from temp sensor
    mov    r8, r0                              @ Store ADC value from the temperature sensor in r8

 @ Disabling pending interrupt from TIMER 
   ldr     r1, =TIMER_BASE                      @ Load the TIMER_BASE into r1       
   ldr     r2, =TIMER_INTR_OFFSET               @ Load the TIMER_INTR_OFFSET into r2       
   add     r1, r2                               @ Add the TIMER_BASE and TIMER_INTR_OFFSET into r1                        
   ldr     r2, [r1]                             @ Load the addition value of r1 into r2
   ldr     r1, =#0x1                            @ Load the value 0x1 into r1
   str     r1, [r2]                             @ Store r2 into r1
   pop     {pc}                                 @ Pop the link register from the stack to the program counter 

@ Set data alignment
.data
    .align 4