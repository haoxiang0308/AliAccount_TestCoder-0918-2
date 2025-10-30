; x86汇编程序：使用寄存器计算和
section .data
    num1 dd 10          ; 定义第一个数字
    num2 dd 20          ; 定义第二个数字
    result dd 0         ; 存储结果的位置

section .text
    global _start

_start:
    ; 将数字加载到寄存器中
    mov eax, [num1]     ; 将num1的值加载到EAX寄存器
    mov ebx, [num2]     ; 将num2的值加载到EBX寄存器
    
    ; 执行加法运算
    add eax, ebx        ; EAX = EAX + EBX
    
    ; 将结果保存到内存中
    mov [result], eax   ; 将EAX寄存器的值存储到result位置
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核