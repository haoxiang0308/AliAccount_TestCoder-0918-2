section .text
    global _start

_start:
    mov ecx, 10          ; contador de bucle

loop_start:
    ; Aquí iría el cuerpo del bucle
    ; Por ejemplo, una operación simple como:
    ; nop

    dec ecx            ; decrementar contador
    jnz loop_start     ; salta a loop_start si ecx != 0

    ; Salir del programa
    mov eax, 1          ; sys_exit
    int 0x80            ; interrupción del sistema