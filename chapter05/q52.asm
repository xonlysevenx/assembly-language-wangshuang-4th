assume cs:code

code segment
start:
    mov ax,0
    mov cx,236
accumulate:
    add ax,123
    loop accumulate
done:
    mov ax,4c00h
    int 21h
code ends
end start
