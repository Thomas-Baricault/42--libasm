section .text
    global ft_simd_memchr


ft_simd_memchr:
    movd xmm1, esi
    punpcklbw xmm1, xmm1
    punpcklwd xmm1, xmm1
    pshufd xmm1, xmm1, 0

.loop:
    cmp rdx, 16
    jb .remaining

    movdqu xmm0, [rdi]
    pcmpeqb xmm0, xmm1
    pmovmskb eax, xmm0

    test eax, eax
    jnz .found

    add rdi, 16
    sub rdx, 16

    jmp .loop

.found:
    bsf eax, eax
    add rax, rdi

    ret

.remaining:
    test rdx, rdx
    jz .fail

    cmp byte [rdi], sil
    je .end

    inc rdi
    dec rdx

    jmp .remaining

.fail:
    xor rax, rax

    ret

.end:
    mov rax, rdi

    ret
