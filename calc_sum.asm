section .data
    ; 定义一些用于计算的值
    val1 dd 10          ; 第一个数
    val2 dd 20          ; 第二个数
    val3 dd 30          ; 第三个数

section .bss
    result resd 1       ; 用于存储结果的空间

section .text
    global _start

_start:
    ; 使用寄存器计算和
    mov eax, [val1]     ; 将第一个数加载到EAX寄存器
    add eax, [val2]     ; 将第二个数加到EAX
    add eax, [val3]     ; 将第三个数加到EAX
    
    ; 此时EAX包含三个数的和 (10 + 20 + 30 = 60)
    
    ; 将结果存储到内存中
    mov [result], eax
    
    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核