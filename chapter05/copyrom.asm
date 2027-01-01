assume cs:code

code segment
start:
    mov ax,0ffffh
    mov ds,ax
    mov ax,0020h
    mov es,ax
    mov bx,0
    mov cx,12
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
