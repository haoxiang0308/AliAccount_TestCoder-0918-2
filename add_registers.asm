section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; Load two numbers into registers
    mov eax, 15      ; First number in EAX
    mov ebx, 25      ; Second number in EBX
    
    ; Add the two numbers
    add eax, ebx     ; EAX = EAX + EBX
    
    ; Store the result
    mov [result], eax
    
    ; Print the message
    mov ecx, result_msg
    mov ebx, 1        ; file descriptor (stdout)
    mov eax, 4        ; sys_write system call
    mov edx, 12       ; message length
    int 0x80          ; call kernel
    
    ; Convert result to string and print
    mov eax, [result] ; Load result
    call print_number
    
    ; Print newline
    mov ecx, newline
    mov ebx, 1        ; file descriptor (stdout)
    mov eax, 4        ; sys_write system call
    mov edx, 1        ; message length
    int 0x80          ; call kernel
    
    ; Exit program
    mov eax, 1        ; sys_exit system call
    xor ebx, ebx      ; exit status
    int 0x80          ; call kernel

; Function to print a number
print_number:
    push eax
    push ebx
    push ecx
    push edx
    
    mov ebx, 10       ; divisor
    mov ecx, 0        ; digit counter
    
convert_loop:
    xor edx, edx      ; clear remainder
    div ebx           ; divide by 10
    add dl, '0'       ; convert to ASCII
    push dx           ; save digit on stack
    inc ecx           ; increment digit counter
    test eax, eax     ; check if quotient is 0
    jnz convert_loop  ; repeat if not zero
    
print_digits:
    pop dx            ; get digit from stack
    mov [result], dl  ; store in result buffer temporarily
    mov ecx, result   ; point to digit
    mov eax, 4        ; sys_write system call
    mov ebx, 1        ; file descriptor (stdout)
    mov edx, 1        ; number of bytes to write
    int 0x80          ; call kernel
    loop print_digits ; repeat for all digits
    
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret