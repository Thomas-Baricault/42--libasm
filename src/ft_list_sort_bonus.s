%include 'include/s_list.inc'


section .text
    global ft_list_sort


ft_list_sort:
    cmp qword [rdi], 0
    je .end

    push rbx
    push r12
    push r13
    push r14
    push r15

    mov rbx, [rdi]
    mov r12, rdi
    mov r13, rsi
    lea r14, [rbx + s_list.next]

    mov rdi, r14
    call ft_list_sort

.loop:
    cmp qword [r14], 0
    je .continue

    mov r15, [r14]

    mov rdi, [rbx + s_list.data]
    mov rsi, [r15 + s_list.data]
    call r13

    cmp eax, 0
    jle .continue

    lea r14, [r15 + s_list.next]

    jmp .loop

.continue:
    mov rcx, [rbx + s_list.next]

    cmp rcx, [r14]
    je .clean

    mov [r12], rcx

    mov rcx, [r14]
    mov [rbx + s_list.next], rcx

    mov [r14], rbx

.clean:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx

.end:
    ret
