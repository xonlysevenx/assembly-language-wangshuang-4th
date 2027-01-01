assume cs:code

code segment
start:
    mov ax,0
    mov cx,123
accumulate:
    add ax,236
    loop accumulate
done:
    mov ax,4c00h
    int 21h
code ends
end start
