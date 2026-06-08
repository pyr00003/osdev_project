org 0x7C00
bits 16

%define ENDL 0x0D, 0x0A

start:
    jmp main

; printing string
puts:
    push si
    push ax

.loop
    lodsb
    or al, al
    jz .done ; hiiii

    mov ah, 0x0e ; display character interupt
    int 0x10

    jmp .loop


.done
    pop ax ; load previous ax
    pop si ; load previous si
    ret


main:
    ; setup data segment
    mov ax, 0
    mov ds, ax
    mov es, ax

    ; stack
    mov ss, ax
    mov sp, 0x7C00

    mov si, msg_hello ; copy string address to si register
    call puts

    hlt

.halt:
    jmp .halt


msh_hello: db 'hello wordle!', ENDL, 0

times 510-($-$$) db 0
dw 0AA55h