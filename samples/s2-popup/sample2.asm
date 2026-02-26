section .data
    title   db "Sample Popup", 0
    message db "Hello World!", 0

section .text
    global main
    extern MessageBoxA

main:
    sub rsp, 28h

    mov rcx, 0          ; parent window (NULL = no parent)
    lea rdx, [rel message]  ; the message text
    lea r8,  [rel title]    ; the title bar text
    mov r9,  0          ; MB_OK button style

    call MessageBoxA

    xor eax, eax ; return 0
    add rsp, 28h ; clean up stack, windows only
    ret ; return value in eax to OS