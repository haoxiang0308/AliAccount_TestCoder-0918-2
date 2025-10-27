; x86汇编程序 - 使用寄存器计算和
; 该程序将几个数字相加并将结果保存到内存中

section .data
    result_msg db 'The sum is: ', 0
    result dd 0          ; 存储计算结果

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10         ; 将第一个数字加载到EAX寄存器
    mov ebx, 20         ; 将第二个数字加载到EBX寄存器
    add eax, ebx        ; EAX = EAX + EBX (10 + 20 = 30)
    
    mov ebx, 30         ; 第三个数字
    add eax, ebx        ; EAX = EAX + EBX (30 + 30 = 60)
    
    mov ebx, 40         ; 第四个数字
    add eax, ebx        ; EAX = EAX + EBX (60 + 40 = 100)
    
    ; 将最终结果保存到内存中
    mov [result], eax   ; 将EAX寄存器的值存储到result变量中
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核