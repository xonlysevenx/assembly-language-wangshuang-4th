assume cs:code

code segment
start:
    mov ax,cs
    mov ds,ax
    mov ax,0020h
    mov es,ax
    mov bx,0
    mov cx,17h      ; 23 bytes from start up to, excluding, done.
copy_byte:
    mov al,[bx]
    mov es:[bx],al
    inc bx
    loop copy_byte
done:
    mov ax,4c00h
    int 21h
code ends
end start
