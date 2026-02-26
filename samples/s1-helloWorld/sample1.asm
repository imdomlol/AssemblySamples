section .data
    msg db "Hello, World!", 0

section .text
    global main
    extern puts ; C standard library function to print a string, comes with gcc

main:
    sub rsp, 28h ; shadow space, windows only, requires 32 bytes of space for function calls

    lea rcx, [rel msg] ; "rel" = "relative address" prefix
    call puts ; prints address in rcx by default

    xor eax, eax ; return 0

    add rsp, 28h ; clean up stack, windows only
    ret ; return value in eax to OS