assume cs:codesg

codesg segment
start:
    mov ax,2000h
    mov ss,ax
    mov sp,0
    add sp,4        ; Stack top at 2000:0004

    pop ax          ; A = word at 2000:0004
    pop bx          ; B = word at 2000:0006
    push ax
    push bx         ; Stack now holds B then A
    pop ax          ; AX = B
    pop bx          ; BX = A

    mov ax,4c00h
    int 21h
codesg ends
end start
