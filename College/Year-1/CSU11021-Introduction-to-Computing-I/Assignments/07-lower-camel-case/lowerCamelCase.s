.syntax unified
.cpu cortex-m4
.thumb
.global Main

Main:
@ Follow the instructions in the handout for Assignment 7

@
@ TIP: To view memory when debugging your program you can ...
@
@ Add the watch expression to see individual characters: (char[64])newString
@
@ OR
@
@ Add the watch expression to see the string: (char*)&newString
@
@ OR
@
@ Open a 'Memory View' specifying the address &newString and length at
@ least 128. You can open a Memory View with ctrl-shift-p type
@ 'View Memory' (cmd-shift-p on a Mac).
@

  MOV R3, #0                             @ int first letter = 0
  WhileSearchFirstLetter:
  CMP R3, #0                             @ while (first letter = 0)
  BNE EndWhileSearchFirstLetter          @ {
  LDRB R2, [R1]                          @ ch = byte[adr1]
  CMP R2, #0x41                          @ if ( ch >= 'A' && ch <= 'Z')
  BLT EndIfCapital                       @ {
  CMP R2, #0x5A
  BGT EndIfCapital
  MOV R3, #1                             @ first letter = 1
  EndIfCapital:                          @ }

  CMP R2, #0x61                          @ if (ch >= 'a' && ch <='z')
  BLT EndIfNormal                        @ {
  CMP R2, #0x7A
  BGT EndIfNormal
  MOV R3, #1                             @ first letter = 1
  EndIfNormal:                           @ }

  CMP R3, #1                             @ if (first letter = 1)
  BEQ EndIfNonLetter                     @ {
  ADD R1, R1, #1                         @ address1++
  EndIfNonLetter:                        @ }

  B WhileSearchFirstLetter               @ }

  EndWhileSearchFirstLetter:             
  MOV R4, #0                             @ int space = 1
  WhileNotNull:
  CMP R2, #0                             @ while ( ch != null)
  BEQ EndWhileNotNull                    @ {
  CMP R2, #0x41                          @ while ( ch >= 'A' && ch <= 'Z')
  BLT Else                               @ {
  CMP R2, #0x5A                          
  BGT Else                               
  CMP R4, #0                             @ if ( space == 0)
  BNE EndIfSpace                         @ {
  ADD R2, R2, #32                        @ ch = ch + 32
  EndIfSpace:                            @ }
  STRB R2, [R0]                          @ byte[address0] = ch
  ADD R0, R0, #1                         @ address0++

  B EndIfElse                            @ }
  Else:                                  
  CMP R2, #0x61                          @ else if ( ch >= 'a' && ch <= 'z' )
  BLT EndIfElse                          @ {
  CMP R2, #0x7A                          
  BGT EndIfElse                          
  CMP R4, #1                             @ if ( space == 1)
  BNE EndIfNotSpace                      @ {
  SUB R2, R2, #32                        @ ch = ch - 32
  EndIfNotSpace:                         @ }
  STRB R2, [R0]                          @ byte [address0] = ch
  ADD R0, R0, #1                         @ address0++
  EndIfElse:                             
  CMP R2, #0x41                          @ if ( ch >= 'A' && ch <= 'Z' )
  BLT ElseLetter1                        @ {
  CMP R2, #0x5A                          
  BGT ElseLetter1                        
  MOV R4, #0                             @ space = 0
  B EndIfElseLetter                      @ }
  ElseLetter1:                           
  CMP R2, #0x61                          @ else if ( ch >= 'A' && ch <= 'Z' )
  BLT ElseLetter2                        @ {
  CMP R2, #0x7A                          
  BGT ElseLetter2                        
  MOV R4, #0                             @ space = 0
  B EndIfElseLetter                      @ }
  ElseLetter2:                           @ else 
  MOV R4, #1                             @ space = 1
  EndIfElseLetter:                       
  ADD R1, R1, #1                         @ address1++
  LDRB R2, [R1]                          @ ch = byte[address1]

  B WhileNotNull                         @ }

  EndWhileNotNull:                       

  MOV R4, #0                             @ space = 0
  STRB R4, [R0]                          @ byte[address0] = space

@ End of program ... check your result


End_Main:
BX lr


