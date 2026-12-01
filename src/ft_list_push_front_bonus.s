%include 'include/s_list.inc'


extern __errno_location
extern malloc


section .text
    global ft_list_push_front


ft_list_push_front:
    push rdi
    push rsi

    mov rdi, s_list_size

    sub rsp, 8
    call malloc wrt ..plt
    add rsp, 8

    pop rsi
    pop rdi

    test rax, rax
    jz .fail

    mov rcx, [rdi]

    mov [rax + s_list.data], rsi
    mov [rax + s_list.next], rcx
    mov [rdi], rax

    ret

.fail:
    sub rsp, 8
    call __errno_location wrt ..plt
    add rsp, 8

    mov qword [rax], 12

    ret
