; Hello World in x86 Assembly (NASM syntax, Linux)
; This program prints "Hello" to the console

section .data
    msg db 'Hello', 0xA  ; The string to print, followed by a newline character
    len equ $ - msg      ; Length of the string

section .text
    global _start        ; Entry point for the linker

_start:
    ; Write system call
    mov eax, 4           ; System call number for sys_write
    mov ebx, 1           ; File descriptor 1 (stdout)
    mov ecx, msg         ; Pointer to the message
    mov edx, len         ; Length of the message
    int 0x80             ; Call the kernel

    ; Exit system call
    mov eax, 1           ; System call number for sys_exit
    mov ebx, 0           ; Exit status
    int 0x80             ; Call the kernel