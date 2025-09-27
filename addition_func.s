; Функция сложения двух 32-битных целых чисел на x86 (атт_syntax)
; Принимает два аргумента: %edi и %esi
; Возвращает результат в %eax

.globl add_func
.type add_func, @function

add_func:
    movl %edi, %eax  ; Копируем первый аргумент в %eax
    addl %esi, %eax  ; Прибавляем второй аргумент
    ret              ; Возвращаем результат из %eax

.size add_func, .-add_func