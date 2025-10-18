; x86汇编程序：使用寄存器计算和
; 将几个数字相加并保存结果

section .data
    result_msg db "The sum is: ", 0
    newline db 10, 0

section .bss
    result resb 4

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10      ; 将第一个数字(10)放入eax寄存器
    mov ebx, 20      ; 将第二个数字(20)放入ebx寄存器
    mov ecx, 30      ; 将第三个数字(30)放入ecx寄存器
    mov edx, 40      ; 将第四个数字(40)放入edx寄存器
    
    ; 计算和
    add eax, ebx     ; eax = eax + ebx = 10 + 20 = 30
    add eax, ecx     ; eax = eax + ecx = 30 + 30 = 60
    add eax, edx     ; eax = eax + edx = 60 + 40 = 100
    
    ; 将结果保存到内存
    mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核