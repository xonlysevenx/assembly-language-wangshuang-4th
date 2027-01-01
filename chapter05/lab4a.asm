assume cs:code

code segment
start:
    mov ax,0
    mov ds,ax
    mov bx,0200h
    mov al,0
    mov cx,64
fill_byte:
    mov [bx],al
    inc al
    inc bx
    loop fill_byte
done:
    mov ax,4c00h
    int 21h
code ends
end start
