assume cs:code

code segment
start:
    mov ax,0ffffh
    mov ds,ax
    mov bx,0
    mov dx,0
    mov cx,12
sum_byte:
    mov al,[bx]
    mov ah,0        ; Zero-extend the byte before adding to DX.
    add dx,ax
    inc bx
    loop sum_byte
done:
    mov ax,4c00h
    int 21h
code ends
end start
