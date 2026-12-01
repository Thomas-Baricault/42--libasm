%include 'include/s_list.inc'


extern free


section .text
    global ft_list_remove_if


ft_list_remove_if:
    cmp qword [rdi], 0
    je .end

    push rbx
    push r12
    push r13
    push r14
    push r15

    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx

    mov rbx, [rdi]

    lea rdi, [rbx + s_list.next]
    call ft_list_remove_if

    mov rdi, [rbx + s_list.data]
    mov rsi, r13
    call r14

    test rax, rax
    jnz .clean

    mov rdi, [rbx + s_list.data]
    call r15

    mov rcx, [rbx + s_list.next]
    mov [r12], rcx

    mov qword [rbx + s_list.next], 0

    mov rdi, rbx
    call free wrt ..plt

.clean:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx

.end:
    ret
