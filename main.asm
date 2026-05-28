section .data
    msg db "Resultado final: "
    msg_len equ $ - msg
    newline db 10

section .bss
    num_str resb 4

section .text
    global _start

_start:
    mov rax, 0
    mov rcx, 1

.loop_start:
    cmp rcx, 6
    jge .loop_end

    add rax, rcx

    mov rdx, rcx
    test rdx, 1
    jnz .increment

    shl rax, 1

.increment:
    inc rcx
    jmp .loop_start

.loop_end:
    mov rbx, 10
    xor rdx, rdx
    div rbx

    add al, '0'
    add dl, '0'

    mov [num_str], al
    mov [num_str+1], dl

    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, num_str
    mov rdx, 2
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall