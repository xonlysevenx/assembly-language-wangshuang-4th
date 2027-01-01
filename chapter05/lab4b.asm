assume cs:code

code segment
start:
    mov ax,0020h
    mov ds,ax
    mov bx,0
    mov cx,64
fill_byte:
    mov [bx],bl     ; BL is both the value and the low byte of BX.
    inc bx
    loop fill_byte
done:
    mov ax,4c00h
    int 21h
code ends
end start
