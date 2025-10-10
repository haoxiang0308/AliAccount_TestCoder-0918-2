section .text
    global _start

; Функция для сложения двух чисел
; Принимает два аргумента: num1 и num2
; Возвращает результат в EAX
add_numbers:
    push ebp
    mov ebp, esp
    mov eax, [ebp + 8]   ; num1
    add eax, [ebp + 12]  ; num2
    pop ebp
    ret

_start:
    ; Пример вызова функции с num1 = 5, num2 = 10
    push 10              ; num2
    push 5               ; num1
    call add_numbers
    add esp, 8           ; Очистка стека после вызова

    ; Результат теперь в EAX (ожидаем 15)

    ; Выход из программы
    mov ebx, 0          ; Код возврата
    mov eax, 1          ; Системный вызов exit
    int 0x80