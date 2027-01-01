assume cs:code

code segment
start:
    mov ax,2
    mov cx,11
double_it:
    add ax,ax
    loop double_it
done:
    mov ax,4c00h
    int 21h
code ends
end start
