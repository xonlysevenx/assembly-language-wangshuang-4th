assume cs:code

code segment
start:
    mov ax,0ffffh
    mov ds,ax
    mov bx,6
    mov al,[bx]
    mov ah,0
    mov dx,0
    mov cx,3
accumulate:
    add dx,ax
    loop accumulate
done:
    mov ax,4c00h
    int 21h
code ends
end start
