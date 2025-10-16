section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 15      ; 将第一个数(15)加载到EAX寄存器
    mov ebx, 25      ; 将第二个数(25)加载到EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (EAX现在包含结果40)
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态码
    int 0x80         ; 调用内核