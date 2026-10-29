include \masm32\include\masm32rt.inc
.data
.code

; my_sum3 function : Recursively sum values a, b, c until a <= 0
; Parameters: 
;  a - 1st integer 
;  b - 2nd integer
;  c - 3rd integer
my_sum3 PROC
    ; Stack frame setup 
    push    ebp                        ; Save old stack frame
    mov     ebp, esp                   ; Set up stack frame
    sub     esp, 12                    ; Space reserved for a, b, c (3 local variables)

    ; Saving registers to be used
    push    ebx                        ; EBX will be used as temporary variable
    push    ecx                        ; ECX will be used as temporary variable
    push    edi                        ; EDI will be used as result

    ; Initialising 
    xor     edi, edi                   ; Clear EDI (result) to make sure it's 0
    mov     ebx, [ebp+8]               ; Load 'a' into EBX
    cmp     ebx, 0                     ; Check if 'a' <= 0
    jle     prepare_return             ; If 'a' <= 0, jump to prepare_return

    add     edi, ebx                   ; Add 'a' to result      

    ; Load 'b' and check sign, add to result if non-negative
    mov     ecx, [ebp+12]              ; Load 'b' into ECX
    test    ecx, ecx                   ; Check if 'b' <= 0
    jnge    skip_b                     ; If 'b' <= 0, jump to skip_b
    add     edi, ecx                   ; Add 'b' to result
skip_b:

    ; Load 'c' and check sign, add to result if non-negative
    mov     ecx, [ebp+16]              ; Load 'c' into ECX
    test    ecx, ecx                   ; Check if 'c' <= 0
    jnge    skip_c                     ; If 'c' <= 0, jump to skip_c
    add     edi, ecx                   ; Add 'c' to result
skip_c:

    ; Decrement a, b, c
    dec     ebx                        ; Decrement 'a'
    mov     [ebp-4], ebx               ; Store updated 'a'
    mov     ecx, [ebp+12]              ; Load 'b' into ECX 
    dec     ecx                        ; Decrement 'b'
    mov     [ebp-8], ecx               ; Store updated 'b'
    mov     ecx, [ebp+16]              ; Load 'c' into ECX
    dec     ecx                        ; Decrement 'c'
    mov     [ebp-12], ecx              ; Store updated 'c'

    ; Recursive call with decremented values
    push    [ebp-12]                   ; Push updated 'c'
    push    [ebp-8]                    ; Push updated 'b'
    push    [ebp-4]                    ; Push updated 'a'
    call    my_sum3                    ; Call my_sum3
    add     esp, 12                    ; Adjust stack after returning from recursive call
    add     edi, eax                   ; Add returned value to result    

prepare_return:
    mov     eax, edi                  ; Move result into EAX  

    ; Restoring saved registers
    pop     edi                       ; Restore EDI
    pop     ecx                       ; Restore ECX
    pop     ebx                       ; Restore EBX

    ; Restoring stack frame and returning
    mov     esp, ebp                  ; Restore stack pointer
    pop     ebp                       ; Restore stack frame
    ret                               ; Return

my_sum3 ENDP

; my_sum3_wrapper function: sets up parameters for my_sum3
; Parameters:  N - integer to be passed to my_sum3
my_sum3_wrapper PROC
    ; Stack frame setup
    push    ebp
    mov     ebp, esp

    ; Push parameters for my_sum3
    mov     eax, [ebp+8]             ; Load N into EAX
    sub     eax, 2                   ; Subtract 2 from N (finding N-2)
    push    eax                      ; Push N-2 onto stack
    mov     eax, [ebp+8]             ; Load N into EAX
    dec     eax                      ; Decrement N
    push    eax                      ; Push N-1 onto stack
    push    [ebp+8]                  ; Push N onto stack

    call    my_sum3                  ; Call my_sum3
    add     esp, 12                  ; Adjust stack

    pop     ebp                      ; Restore stack frame
    ret                              ; Return

my_sum3_wrapper ENDP

; Main function: Calls my_sum3_wrapper with an argument of 6 and result gets printed
main:
    push    6                        ; Push  given number as argument to my_sum3_wrapper
    call    my_sum3_wrapper
    add     esp, 4                   ; Adjust stack after returning from my_sum3_wrapper

    print   str$(eax), 0             ; Print the result
    ret                              ; Return

end main
