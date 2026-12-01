extern __errno_location


section .text
    global ft_write


ft_write:
    mov rax, 1
    syscall

    cmp rax, 0
    jge .end

    push rax
    call __errno_location wrt ..plt
    pop rcx

    mov qword [rax], 0
    sub [rax], rcx
    mov rax, -1

.end:
    ret
