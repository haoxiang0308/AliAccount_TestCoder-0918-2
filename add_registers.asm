; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（可选）

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10      ; 将第一个数10放入EAX寄存器
    mov ebx, 20      ; 将第二个数20放入EBX寄存器
    mov ecx, 30      ; 将第三个数30放入ECX寄存器
    mov edx, 40      ; 将第四个数40放入EDX寄存器

    ; 执行加法运算
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100

    ; 结果现在在EAX寄存器中 (EAX = 100)

    ; 程序退出
    mov eax, 1       ; sys_exit系统调用号
    int 0x80         ; 调用内核