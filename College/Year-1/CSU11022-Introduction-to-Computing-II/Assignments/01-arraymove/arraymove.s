  .syntax unified
  .cpu cortex-m4
  .fpu softvfp
  .thumb
  .global  Main

Main:

  MOV   R4, #0                        // counter = 0 
  MOV   R11, #4                       
  MOV   R3, #1   
  compareIf:
  CMP   R2, R1                        // if (destination index > old index) 
  BLO   ifIndexLessThan                // {
  SUB   R9, R2, R1                    //distance = new index - old index
  Load:
  LDR   R5, [R0, R1, LSL #2]          // elem1 = word[arr + ( old index * 4)]
  DoWhileIndexGreaterThan:              
  ADD   R7, R1, R3                    //old index + 1
  CMP   R9, R4                        //if (distance != 0)
  BEQ   endDoWhileIndexGreaterThan      //{
  LDR   R6, [R0, R7, LSL #2]          //elem2 = word[arr + ( current index * 4)]
  SUB   R7, R7, R3                    //start array + old index
  MUL   R7, R7, R11                   //old index * 4 
  ADD   R7, R7, R0                   //old index - 1                   
  STR   R6, [R7]                      //arr[destination index] = elem2
  ADD   R1, R1, R3                    //old index = old index - 1      
  SUB   R9, R9, R3                    //index = distance - 1      
  B     DoWhileIndexGreaterThan         //} 
  endDoWhileIndexGreaterThan:
  MUL R2, R2, R11                      // destination index * 4
  ADD R2, R2, R0                       //start of array + destination index
  STR R5, [R2]     
  B End_Main                   // 
ifIndexLessThan:
  SUB   R9, R1, R2                    //new index - old index  
  LDR   R5, [R0, R1, LSL #2]         //elem1 = word[arr + ( old index * 4)]
DoWhileIndexLessThan:
  SUB   R7, R1, R3                    // old index - 1
  CMP   R9, R4                        // if (distance != 0)
  BEQ   endDoWhileIndexLessThan         // {
  LDR   R6, [R0, R7, LSL #2]          //elem2 = word[arr + ( current index * 4)]
  ADD   R7, R7, R3                    //start array + old index
  MUL   R7, R7, R11                   //old index * 4 
  ADD   R7, R7, R0                    //old index + 1 
  STR   R6, [R7]                      //arr[destination index] = elem2
  ADD   R9, R9, R3                    //index = distance + 1   
  SUB   R1, R1, R3                    //old index = old index - 1         
  B     DoWhileIndexLessThan            //} 
endDoWhileIndexLessThan:
  MUL R2, R2, R11                      // destination index * 4
  ADD R2, R2, R0                       //start of array + destination index
  STR R5, [R2]                        //  
  // End of program ... check your result
End_Main:
  BX    lr

