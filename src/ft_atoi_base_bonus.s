extern ft_strlen


section .data
    whitespaces db ' ', 9, 10, 11, 12, 13, 0


section .text
    global ft_atoi_base


ft_strchar:
    xor rax, rax

.loop:
    cmp byte [rdi], 0
    je .end

    cmp byte [rdi], sil
    je .found

    inc rdi
    inc rax

    jmp .loop

.end:
    mov rax, -1

.found:
    ret


ft_atoi_base:
    push r12
    push r13
    push r14
    push r15

    mov r12, rdi
    mov r13, rsi

    mov rdi, rsi

    sub rsp, 8
    call ft_strlen
    add rsp, 8

    cmp rax, 2
    jb .fail

    mov r14, rax
    mov r15, r13

.loop:
    cmp byte [r15], 0
    je .loop2

    cmp byte [r15], 43
    je .fail

    cmp byte [r15], 45
    je .fail

    lea rdi, [rel whitespaces]
    mov rsi, [r15]

    sub rsp, 8
    call ft_strchar
    add rsp, 8

    cmp rax, -1
    jne .fail

    mov rsi, [r15]
    inc r15
    mov rdi, r15

    sub rsp, 8
    call ft_strchar
    add rsp, 8

    cmp rax, -1
    jne .fail

    jmp .loop

.loop2:
    cmp byte [r12], 0
    je .fail

    lea rdi, [rel whitespaces]
    mov rsi, [r12]

    sub rsp, 8
    call ft_strchar
    add rsp, 8

    inc r12

    cmp rax, -1
    jne .loop2

    dec r12

    mov r15, 1

    cmp byte [r12], 43
    je .sign

    cmp byte [r12], 45
    jne .continue

    mov r15, -1

.sign:
    inc r12

.continue:
    xor rax, rax

.loop3:
    cmp byte [r12], 0
    je .success

    push rax

    mov rdi, r13
    mov rsi, [r12]

    call ft_strchar

    mov rcx, rax

    pop rax

    cmp rcx, -1
    je .success

    imul r14

    test rdx, rdx
    jnz .overflow

    add rax, rcx

    cmp rax, 0
    jl .overflow

    inc r12

    jmp .loop3

.success:
    imul r15
    jmp .end

.fail:
    xor rax, rax
    jmp .end

.overflow:
    xor rax, rax

    cmp r15, -1
    je .end

    mov rax, -1

.end:
    pop r15
    pop r14
    pop r13
    pop r12
    ret
