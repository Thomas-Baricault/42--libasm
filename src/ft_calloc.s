extern __errno_location
extern malloc


section .text
    global ft_calloc


ft_calloc:
    test rdi, rdi
    jz .skip

    mov rax, -1
    xor rdx, rdx
    div rdi

    cmp rsi, rax
    ja .fail

.skip:
    mov rax, rdi
    mul rsi

    mov rdi, rax
    push rdi
    call malloc wrt ..plt
    pop rcx

    test rax, rax
    jz .fail

    mov rdi, rax

.loop:
    test rcx, rcx
    jz .end

    mov byte [rdi], 0

    inc rdi
    dec rcx

    jmp .loop

.fail:
    sub rsp, 8
    call __errno_location wrt ..plt
    add rsp, 8

    mov qword [rax], 12
    xor rax, rax

.end:
    ret
