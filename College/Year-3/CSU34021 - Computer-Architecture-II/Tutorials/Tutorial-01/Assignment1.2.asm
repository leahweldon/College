.data                                ; Data section
reverseBuffer db 21 dup(0)           ; Buffer for storing reversed string of digits (21 bytes, all initialized to zero)
ten       dq 10                      ; Constant for dividing by 10

.code                                ; Code section        
_start proc                          ; Entry point of program
    mov rax, 456                     ; Number to print (can be any 64-bit value)
    call my_int2str                  ; Print the number

    ; Exit program
    mov rax, 60                      ; SYS_exit (60 is the exit syscall number)        
    xor rdi, rdi                     ; Return 0 -  exit success
    syscall                          ; Exit program
    ret                              ; Should never get here (shoulf have exited already with syscall)
_start endp                          ; End of _start procedure

my_int2str proc                      ; Procedure to print a 64-bit integer
    lea rdi, reverseBuffer[20]       ; Set buffer pointer to end of buffer
    mov byte ptr [rdi], 0            ; Null terminate buffer 

InttoASCII:                          ; Loop to convert integer to ASCII
    dec rdi                          ; Decrement buffer pointer
    xor rdx, rdx                     ; Clear rdx for division
    div ten                          ; Divide rax by 10, remainder in rdx
    add dl, '0'                      ; Convert remainder (which is in dl, the lower 8 bits of rdx) to ASCII
    mov [rdi], dl                    ; Store remainder in buffer
    test rax, rax                    ; Test if rax is zero ( this means all digits are converted)
    jnz InttoASCII                   ; If not, loop again

    ; Print the string
    mov rax, 1                       ; SYS_write
    mov rdi, 1                       ; STDOUT
    mov rsi, offset reverseBuffer    ; Pointer to string to print
    mov rdx, 21                      ; Length of string
    syscall                          ; Call kernel

    ret                              ; Return 
my_int2str endp                      ; End of my_int2str procedure

end                                  ; End of program

