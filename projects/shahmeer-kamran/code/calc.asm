org 100h
section .data
    msg_menu  db '=== ASSEMBLY CALCULATOR ===', 13, 10
              db '1. Addition  (+)', 13, 10
              db '2. Subtract  (-)', 13, 10
              db '3. Multiply  (*)', 13, 10
              db '4. Divide    (/)', 13, 10
              db '5. Exit', 13, 10
              db 'Enter choice: $'
    msg_num1  db 'Enter first number: $'
    msg_num2  db 'Enter second number: $'
    msg_res   db 'Result = $'
    msg_nl    db 13, 10, '$'
    msg_err   db 'Division by zero!', 13, 10, '$'
    msg_bye   db 'Goodbye!$'
    num1      dw 0
    num2      dw 0
    result    dw 0
section .text
MAIN:
    mov ax, cs
    mov ds, ax
MENU_LOOP:
    lea dx, [msg_menu]
    mov ah, 09h
    int 21h
    mov ah, 01h
    int 21h
    sub al, '0'
    cmp al, 1
    je  DO_ADD
    cmp al, 2
    je  DO_SUB
    cmp al, 3
    je  DO_MUL
    cmp al, 4
    je  DO_DIV
    cmp al, 5
    je  EXIT_PROG
    jmp MENU_LOOP
GET_NUMS:
    lea dx, [msg_nl]
    mov ah, 09h
    int 21h
    lea dx, [msg_num1]
    mov ah, 09h
    int 21h
    call READ_NUM
    mov [num1], ax
    lea dx, [msg_num2]
    mov ah, 09h
    int 21h
    call READ_NUM
    mov [num2], ax
    ret
DO_ADD:
    call GET_NUMS
    mov ax, [num1]
    add ax, [num2]
    mov [result], ax
    call PRINT_RESULT
    jmp MENU_LOOP
DO_SUB:
    call GET_NUMS
    mov ax, [num1]
    sub ax, [num2]
    mov [result], ax
    call PRINT_RESULT
    jmp MENU_LOOP
DO_MUL:
    call GET_NUMS
    mov ax, [num1]
    mov bx, [num2]
    mul bx
    mov [result], ax
    call PRINT_RESULT
    jmp MENU_LOOP
DO_DIV:
    call GET_NUMS
    mov bx, [num2]
    cmp bx, 0
    je  DIV_ZERO
    mov ax, [num1]
    xor dx, dx
    div bx
    mov [result], ax
    call PRINT_RESULT
    jmp MENU_LOOP
DIV_ZERO:
    lea dx, [msg_err]
    mov ah, 09h
    int 21h
    jmp MENU_LOOP
READ_NUM:
    xor bx, bx
.READ_LOOP:
    mov ah, 01h
    int 21h
    cmp al, 13
    je  .READ_DONE
    sub al, '0'
    cbw
    push ax
    mov ax, bx
    mov cx, 10
    mul cx
    pop bx
    add ax, bx
    mov bx, ax
    jmp .READ_LOOP
.READ_DONE:
    mov ax, bx
    ret
PRINT_RESULT:
    lea dx, [msg_res]
    mov ah, 09h
    int 21h
    mov ax, [result]
    call PRINT_NUM
    lea dx, [msg_nl]
    mov ah, 09h
    int 21h
    ret
PRINT_NUM:
    xor cx, cx
    mov bx, 10
.PUSH_LOOP:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne .PUSH_LOOP
.POP_LOOP:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop .POP_LOOP
    ret
EXIT_PROG:
    lea dx, [msg_bye]
    mov ah, 09h
    int 21h
    mov ah, 4ch
    int 21h