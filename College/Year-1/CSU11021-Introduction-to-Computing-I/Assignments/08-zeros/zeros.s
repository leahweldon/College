  .syntax unified
  .cpu cortex-m4
  .thumb
  .global  Main

Main:
  
  @ Follow the instructions in the handout for Assignment 8

  MOV    R0, #0                        
  MOV    R2, #0                       
  MOV    R3, #0                        

  whileLessThan32Bits:                 
  CMP    R2, #32                       
  BGE    endwhileLessThan32Bits       
  MOVS   R1, R1, LSL#1                
  BCS    ifCarrySet                    
  ADD    R3, R3, #1                    
  CMP    R3, R0                        
  BLT    endifCarrySet                 
  MOV    R0, R3                        
  B      endifCarrySet                 
  ifCarrySet:                          
  MOV    R3, #0                        
  endifCarrySet:                       
  ADD    R2, #1                        
  B      whileLessThan32Bits           
  endwhileLessThan32Bits:                
  
  @ End of program ... check your result

End_Main:
  BX    lr
