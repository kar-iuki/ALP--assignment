; factorial.asm
; Calculates factorial of number in AL
; Returns result in AX (16-bit)
; Called from C program

SECTION .text
GLOBAL factorial   ; Make function visible to C

factorial:
    MOV CX, AX     ; CX = n
    MOV AX, 1      ; result = 1

factorial_loop:
    MUL CX         ; AX = AX * CX
    LOOP factorial_loop  ; CX = CX - 1, repeat while CX != 0
    RET
