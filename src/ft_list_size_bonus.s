%include 'include/s_list.inc'


section .text
    global ft_list_size


ft_list_size:
    xor rax, rax

.loop:
    test rdi, rdi
    jz .end

    inc rax

    mov rdi, [rdi + s_list.next]

    jmp .loop

.end:
    ret
