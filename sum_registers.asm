section .text
    global _start

_start:
    ; 将一些值加载到寄存器中
    mov eax, 10      ; 将10加载到EAX
    mov ebx, 20      ; 将20加载到EBX
    mov ecx, 30      ; 将30加载到ECX
    mov edx, 40      ; 将40加载到EDX

    ; 计算寄存器的和
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100

    ; 将结果保存到内存位置（这里使用栈）
    push eax         ; 将结果压入栈中

    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核