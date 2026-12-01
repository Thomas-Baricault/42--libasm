section .text
    global ft_strcmp


ft_strcmp:
.loop:
    movzx eax, byte [rdi]
    movzx ecx, byte [rsi]

    sub eax, ecx
    jnz .end

    cmp byte [rdi], 0
    je .end

    cmp byte [rsi], 0
    je .end

    inc rdi
    inc rsi

    jmp .loop

.end:
    ret
