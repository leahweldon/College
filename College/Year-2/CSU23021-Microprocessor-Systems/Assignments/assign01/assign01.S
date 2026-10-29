#include "hardware/regs/addressmap.h"
#include "hardware/regs/io_bank0.h"
#include "hardware/regs/timer.h"
#include "hardware/regs/m0plus.h"


.syntax unified
.cpu    cortex-m0plus
.thumb
.global main_asm
.align  4


.equ    DFLT_STATE_STRT, 1            @ Specify the value to start flashing
.equ    DFLT_STATE_STOP, 0            @ Specify the value to stop flashing
.equ    DFLT_ALARM_TIME, 1000000      @ Specify the default alarm timeout


.equ    GPIO_BTN_DN_MSK, 0x00040000   @ Bit-18 for falling-edge event on GP20
.equ    GPIO_BTN_EN_MSK, 0x00400000   @ Bit-22 for falling-edge event on GP21
.equ    GPIO_BTN_UP_MSK, 0x04000000   @ Bit-26 for falling-edge event on GP22


.equ    GPIO_BTN_DN,  20              @ Specify pin for the "down" button
.equ    GPIO_BTN_EN,  21              @ Specify pin for the "enter" button
.equ    GPIO_BTN_UP,  22              @ Specify pin for the "up" button
.equ    GPIO_LED_PIN, 25              @ Specify pin for the built-in LED
.equ    GPIO_DIR_IN,   0              @ Specify input direction for a GPIO pin
.equ    GPIO_DIR_OUT,  1              @ Specify output direction for a GPIO pin


.equ    LED_VAL_ON,    1              @ Specify value that turns the LED "on"
.equ    LED_VAL_OFF,   0              @ Specify value that turns the LED "off"


.equ    GPIO_ISR_OFFSET, 0x74         @ GPIO is int #13 (vector table entry 29)
.equ    ALRM_ISR_OFFSET, 0x40         @ ALARM0 is int #0 (vector table entry 16)


.equ    GPIO_IRQ_BIT, 0x2000   


@ Entry point to the ASM portion of the program
main_asm:
   ldr     r4, =#DFLT_ALARM_TIME       @ Load DFLT_ALARM_TIME value into r4
   ldr     r5, =#LED_VAL_ON            @ Load LED_VAL_ON value into r5 (used for comparisons)
   bl      initalise_buttons           @ Branch to initalise the 3 buttons
   bl      initialise_LEDs             @ Branch to initalise the LEDs
   bl      install_alarm0_isr          @ Branch to install Alarm0
   bl      install_gpio_isr            @ Branch to install GPIO
main_loop:
   bl     set_timer_alarm              @ Branch to set a timer alarm
   wfi                                 @ Wait for interrupt
   b      main_loop                    @ Branch back to main_loop

@ Initalising the 3 buttons
initalise_buttons:
   push    {lr}                        @ Store the link register to the stack  
@ Initalising the "down" button
   movs    r0, #GPIO_BTN_DN            @ Set r0 to the pin number for "down" button
   bl      asm_gpio_init               @ Call function to initialize the pin as a GPIO pin
   movs    r0, #GPIO_BTN_DN            @ Set r0 to the pin number for "down" button
   movs    r1, #GPIO_DIR_IN            @ Set r1 to GPIO_DIR_IN, indicating it is the input pin
   bl      asm_gpio_set_dir            @ Call function to set the direction of pin as input
   movs    r0, #GPIO_BTN_DN            @ Set r0 to the pin number for "down" button
   bl      asm_gpio_set_irq            @ Call function to enable an interrupt on pin
@ Initalising the "enter" button
   movs    r0, #GPIO_BTN_EN            @ Set r0 to the pin number for "enter" button
   bl      asm_gpio_init               @ Call function to initialize the pin as a GPIO pin
   movs    r0, #GPIO_BTN_EN            @ Set r0 to the pin number for "enter" button
   movs    r1, #GPIO_DIR_IN            @ Set r1 to GPIO_DIR_IN, indicating it is the input pin
   bl      asm_gpio_set_dir            @ Call function to set the direction of pin as input
   movs    r0, #GPIO_BTN_EN            @ Set r0 to the pin number for "enter" button
   bl      asm_gpio_set_irq            @ Call function to enable an interrupt on pin
@ Initalising the "up" button
   movs    r0, #GPIO_BTN_UP            @ Set r0 to the pin number for "up" button
   bl      asm_gpio_init               @ Call function to initialize the pin as a GPIO pin
   movs    r0, #GPIO_BTN_UP            @ Set r0 to the pin number for "up" button
   movs    r1, #GPIO_DIR_IN            @ Set r1 to GPIO_DIR_IN, indicating it is the input pin
   bl      asm_gpio_set_dir            @ Call function to set the direction of pin as input
   movs    r0, #GPIO_BTN_UP            @ Set r0 to the pin number for "up" button
   bl      asm_gpio_set_irq            @ Call function to enable an interrupt on the pin      
   pop     {pc}                        @ Pop the link register from the stack to the program counter


@ Initalising the led
initialise_LEDs:                       @ Code taken from previous labs with variable changes to suit constants names above
   push    {lr}                        @ Store the link register to the stack
   movs    r0, #GPIO_LED_PIN           @ This value is the GPIO LED pin on the PI PICO board
   bl      asm_gpio_init               @ Call the subroutine to initialise the GPIO pin specified by r0
   movs    r0, #GPIO_LED_PIN           @ This value is the GPIO LED pin on the PI PICO board
   movs    r1, #GPIO_DIR_OUT           @ We want this GPIO pin to be setup as an output pin
   bl      asm_gpio_set_dir            @ Call the subroutine to set the GPIO pin specified by r0 to state specified by r1
  # movs    r0, #BUTTON_GPIO_PIN       @ This value is the GPIO button pin on the PI PICO board
  # bl      asm_gpio_init              @ Call the subroutine to initialise the GPIO pin specified by r0
   pop     {pc}                        @ Pop the link register from the stack to the program counter


@ Setting an alarm timer
set_timer_alarm:                                         @ Code used from lab05.S (install_svc_isr)
    push  {lr}                                           @ Store the link register to the stack
    ldr   r1, =TIMER_BASE                                @ Load the TIMER_BASE address into r1
    ldr   r2, =TIMER_TIMELR_OFFSET                       @ Load the TIMER_TIMELR_OFFSET address into r2     
    add   r1, r1, r2                                     @ Add the TIMER_BASE and TIMER_TIMELR_OFFSET into r1
    ldr   r2, [r1]                                       @ Load the current value of the timer load register into r2       
    movs  r1, r4                                         @ Move timer value in r4 into r1
    add   r1, r1, r2                                     @ Add r1 and r2       
    ldr   r6, =TIMER_BASE                                @ Load the TIMER_BASE into r6
    ldr   r7, =TIMER_ALARM0_OFFSET                       @ Load the TIMER_ALARM0_OFFSET into r7
    add   r6, r6, r7                                     @ Add TIMER_ALARM0_OFFSET and TIMER_BASE into r6
    str   r1, [r6]                                       @ Store new value into r1       
    ldr   r1, =TIMER_BASE                                @ Load the TIMER_BASE address into r1 
    ldr   r2, =TIMER_INTE_OFFSET                         @ Load the TIMER_TIMELR_OFFSET address into r2 
    # ldr   r2, =TIMER_TIMELR_OFFSET     
    add   r1, r1, r2                                     @ Add the TIMER_BASE and TIMER_TIMELR_OFFSET into r1
    ldr   r2, [r1]                                       @ Load addition value into r2
    ldr   r1, =0x1                                       @ Load the value 0x1 into r1
    orrs  r2, r2, r1                                     @ Set least significant bit of interrupt enable register to 1 
    ldr   r1, =(TIMER_BASE + TIMER_INTE_OFFSET)          @ Load addresses of TIMER_BASE and TIMER_INTE_OFFSET into r1
    str   r2, [r1]                                       @ Store new value into r2
    pop   {pc}                                           @ Pop the link register from the stack to the program counter



@ Setting up the interrupt service routine (ISR) for ALARM0 interrupt in the RAM vector table and enables interrupt
install_alarm0_isr:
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

@ The ISR for the timer interrupt
alarm_isr:                                      @ Using sub_toggle subroutine from previous labs
   push    {lr}                                 @ Store the link register to the stack
   movs    r0, #GPIO_LED_PIN                    @ Set the LED GPIO pin number to r0 for use by asm_gpio_get
   bl      asm_gpio_get                         @ Get current the value of the LED GPIO pin (returns to r0)
   cmp     r0, #LED_VAL_OFF                     @ Check if the LED GPIO pin value is "off"
   beq     led_set_on                           @ If it is "off" then then jump code to to turn it on
led_set_off:
   movs    r1, #LED_VAL_OFF                     @ The LED is currently "on" so we want to turn it "off"
   b       led_set_state                        @ Jump to portion of code where we set the state of the LED
led_set_on:
   movs    r1, r5                               @ The LED is currently "off" so we want to turn it "on"
led_set_state:
   movs    r0, #GPIO_LED_PIN                    @ Set the LED GPIO pin number to r0 for use by asm_gpio_put
   bl      asm_gpio_put                         @ Update the the value of the LED GPIO pin (based on value in r1)
   b       disable_interrupt                    @ Branch to disable the interupt
disable_interrupt:
   ldr     r1, =TIMER_BASE                      @ Load the TIMER_BASE into r1       
   ldr     r2, =TIMER_INTR_OFFSET               @ Load the TIMER_INTR_OFFSET into r2       
   add     r1, r2                               @ Add the TIMER_BASE and TIMER_INTR_OFFSET into r1                        
   ldr     r2, [r1]                             @ Load the addition value of r1 into r2
   ldr     r1, =#0x1                            @ Load the value 0x1 into r1
   orrs    r2, r2, r1                           @ Set the least significant bit of r2 to 1
   # ldr   r1, =TIMER_BASE 
   # ldr   r2, =TIMER_TIMELR_OFFSET      
   # add   r1, r1, r2 
   # str   r2, [r1]
   ldr     r1, =(TIMER_BASE + TIMER_INTR_OFFSET)@ Load the addition of TIMER_BASE and TIMER_INTR_OFFSET into r1
   str     r2, [r1]                             @ Store the value of r1 into r2
   pop     {pc}                                 @ Pop the link register from the stack to the program counter


@ Installing the interrupt service routine for the GPIO interrupt in the vector table and enabling the GPIO interrupt
install_gpio_isr:                                      
   ldr     r2, =(PPB_BASE + M0PLUS_VTOR_OFFSET)        @ Load the addition of PPB_BASE and M0PLUS_VTOR_OFFSET into r2
   ldr     r1, [r2]                                    @ Store the value of r2 into r1
   movs    r2, #GPIO_ISR_OFFSET                        @ Load the GPIO_ISR_OFFSET value into r2 to calculate the offset for the GPIO ISR
   adds    r2, r1                                      @ Add r1 and r2 to get the address for the GPIO ISR in the vector table
   ldr     r0, =gpio_isr                               @ Load the address of the gpio_isr function into r0
   str     r0, [r2]                                    @ Store the value of r2 in r0
disable_gpio:
   ldr     r2, =(PPB_BASE + M0PLUS_NVIC_ICPR_OFFSET)   @ Disable the GPIO IRQ by writing the correct value to (PPB_BASE + M0PLUS_NVIC_ICPR_OFFSET)                                   
   ldr     r1, =GPIO_IRQ_BIT                           @ Load the GPIO_IRQ_BIT value into r1
   str     r1,  [r2]                                   @ Store the value of r2 in r1
enable_gpio:      
   ldr     r2, =(PPB_BASE + M0PLUS_NVIC_ISER_OFFSET)   @ Enable the GPIO IRQ by writing the correct value to (PPB_BASE + M0PLUS_NVIC_ISER_OFFSET)
   ldr     r1, =GPIO_IRQ_BIT                           @ Load the GPIO_IRQ_BIT value into r1
   str     r1, [r2]                                    @ Store the value of r2 in r1
   bx      lr                                          @ Return from subroutine

.thumb_func


gpio_isr:
    push    {lr}                                       @ Store the link register to the stack
    ldr     r0, =GPIO_IRQ_BIT                          @ Load the GPIO_IRQ_BIT constant into r0
    ldr     r1, =IO_BANK0_BASE                         @ Load the IO_BANK0_BASE constant into r1                 
    ldr     r2, =IO_BANK0_PROC0_INTS2_OFFSET           @ Load the IO_BANK0_PROC0_INTS2_OFFSET constant into r2
    add     r2, r2, r1                                 @ Add the value of r1 to r2 and store the result in r2
    ldr     r1, [r2]                                   @ Load the value at the address stored in r2 into r1      
    str     r0, [r2]                                   @ Store the value in r0 at the address stored in r2
    ldr     r2, =TIMER_BASE                            @ Load the TIMER_BASE constant into r2
    ldr     r3, =TIMER_INTE_OFFSET                     @ Load the TIMER_INTE_OFFSET constant into r3
    add     r2, r2, r3                                 @ Add the value of r3 to r2 and store the result in r2
    ldr     r0, [r2]                                   @ Load value at address stored in r2 into r0
    ldr     r2, =GPIO_BTN_DN_MSK                       @ Load the GPIO_BTN_DN_MSK constant into r2
@ Check if interrupt was triggered by DOWN button
check_down_button:
    cmp     r2, r1                                     @ Compare the value of r2 with the value of r1
    beq     down_button                                @ If they are equal, branch to down_button
    ldr     r2, =GPIO_BTN_UP_MSK                       @ Load the GPIO_BTN_UP_MSK constant into r2
@ Check if interrupt was triggered by UP button
check_up_button:
    cmp     r2, r1                                     @ Compare the value of r2 with the value of r1
    beq     up_button                                  @ If they are equal branch to up_button
    ldr     r2, =GPIO_BTN_EN_MSK                       @ Load the GPIO_BTN_EN_MSK constant into r2
@ Check if interrupt was triggered by ENTER button
check_enter_button:
    cmp     r2, r1                                     @ Compare the value of r2 with the value of r1
    bne     exit_isr                                   @ If they are not equal branch to exit_isr
    ldr     r2, =IO_BANK0_BASE                         @ Load the IO_BANK0_BASE constant into r2           
    ldr     r3, =IO_BANK0_INTR2_OFFSET                 @ Load the IO_BANK0_INTR2_OFFSET constant into r3
    add     r2, r2, r3                                 @ Add the value of r3 to r2 and store the result in r2
    ldr     r1,=GPIO_BTN_EN_MSK                        @ Load the GPIO_BTN_EN_MSK constant into r1                  
    str     r1,[r2]                                    @ Store the value in r2 at the address stored in r1
enter_button:
    cmp     r5, #1                                     @ Compare the value of r5 with the value 1
    beq     toggle_state_0                             @ It they are not equal branch to toggle_state_0
    bne     toggle_state_1                             @ If they are equal branch to toggle_state_1
toggle_state_0:
    movs     r5, #0                                    @ Set r5 to 0 to indicate LED is off
    ldr      r0, =led_stop_flashing_msg                @ Load memory address of message string into r0
    bl       printf                                    @ Print message
    bl       exit_isr                                  @ Branch to exit_isr    
toggle_state_1:
    movs     r5, #1                                    @  Set r5 to 1 to indicate LED is on
    ldr      r0, =led_flashing_msg                     @ Load memory address of message string into r0 
    bl       printf                                    @ Print message
    bl       exit_isr                                  @ Branch to exit_isr

down_button:
    ldr     r1, =GPIO_BTN_DN_MSK                       @ Load the GPIO_BTN_DN_MSK constant into r1           
    ldr     r2, =IO_BANK0_BASE                         @ Load the IO_BANK0_BASE constant into r2            
    ldr     r3, =IO_BANK0_INTR2_OFFSET                 @ Load the IO_BANK0_INTR2_OFFSET constant into r3  
    add     r2, r2, r3                                 @ Add the value of r3 to r2 and store the result in r2
    str     r1, [r2]                                   @ Store the value in r2 at the address stored in r1
    ldr     r2, =DFLT_STATE_STOP                       @ Load the DFLT_STATE_STOP constant into r2
    cmp     r5, #0                                     @ Compare r5 with the value 0
    bne     half_flashing_interval                     @ If r5 is not 0 branch to half_flashing_interval
    ldr     r0, =reset_msg                             @ Load memory address of message string into r0    
    bl      printf                                     @ Print message
    ldr     r4, =DFLT_ALARM_TIME                       @ Load the DFLT_ALARM_TIME constant into r4
    bl      exit_isr                                   @ Branch to exit_isr
half_flashing_interval:
    lsls    r4, r4, #2                                 @ Shift the value in r4 left by 2 bits 
    ldr     r0, =flashing_slower_msg                   @ Load memory address of message string into r0
    bl      printf                                     @ Print message
    bl      exit_isr                                   @ Branch to exit_isr


up_button:
    ldr     r1, =GPIO_BTN_UP_MSK                       @ Load the GPIO_BTN_UP_MSK constant into r1                  
    ldr     r2, =IO_BANK0_BASE                         @ Load the IO_BANK0_BASE constant into r2        
    ldr     r3,  =IO_BANK0_INTR2_OFFSET                @ Load the IO_BANK0_INTR2_OFFSET constant into r3
    add     r2, r2, r3                                 @ Add the value of r3 to r2 and store the result in r2
    str     r1, [r2]                                   @ Store the value in r2 at the address stored in r1
    ldr     r2, =DFLT_STATE_STOP                       @ Load the DFLT_STATE_STOP constant into r2
    cmp     r5, #0                                     @ Compare r5 with the value 0
    bne     double_flashing_interval                   @ If r5 is not 0 branch to double_flashing_interval
    ldr     r0, =reset_msg                             @ Load memory address of message string into r0
    bl      printf                                     @ Print message
    ldr     r4, =DFLT_ALARM_TIME                       @ Load the DFLT_ALARM_TIME constant into r4
    bl      exit_isr                                   @ Branch to exit_isr
double_flashing_interval:   
    lsrs    r4, r4, #2                                 @ Shift the value in r4 right by 2 bits 
    ldr     r0, =flashing_quicker_msg                  @ Load memory address of message string into r0 
    bl      printf                                     @ Print message
    bl      exit_isr                                   @ Branch to exit_isr

    
exit_isr:
    bl      set_timer_alarm                            @ Branch to set a timer alarm
    pop     {pc}                                       @ Pop the link register from the stack to the program counter

.align 4
led_flashing_msg:         .asciz "LED starts flashing.\n"
led_stop_flashing_msg:    .asciz "LED stops flashing.\n"
flashing_quicker_msg:     .asciz "LED flashing quicker.\n"
flashing_slower_msg:      .asciz "LED flashing slower.\n"
reset_msg:                .asciz "Time is now reset to default time.\n"

.data
lstate: .word   DFLT_STATE_STRT 
ltimer: .word   DFLT_ALARM_TIME
