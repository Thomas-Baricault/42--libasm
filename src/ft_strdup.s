extern malloc

extern ft_strcpy
extern ft_strlen


section .text
    global ft_strdup


ft_strdup:
    push rdi

    call ft_strlen wrt ..plt
    mov rdi, rax
    inc rdi

    call malloc wrt ..plt

    pop rsi

    test rax, rax
    jz .end

    mov rdi, rax

    sub rsp, 8
    call ft_strcpy wrt ..plt
    add rsp, 8

.end:
    ret
