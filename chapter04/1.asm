assume cs:codesg

codesg segment
start:
    mov ax,0123h
    mov bx,0456h
    add ax,bx
    add ax,ax       ; AX = 0AF2h. Inspect before exiting.

    mov ax,4c00h
    int 21h
codesg ends
end start
