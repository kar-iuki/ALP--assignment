section .data
    sum dd 0              ; 32-bit sum initialized to 0

section .text
    global _start         ; Entry point for Linux

_start:
    mov ecx, 15           ; Start = 15
    mov ebx, 25           ; End = 25
    mov eax, 0            ; Sum accumulator

loop_start:
    add eax, ecx          ; Add current number to sum
    inc ecx               ; Increment counter
    cmp ecx, ebx
    jle loop_start        ; Continue loop while ecx <= 25

    ; Store result in memory (optional)
    mov [sum], eax

    ; Exit the program (Linux syscall)
    mov eax, 1            ; syscall: sys_exit
    xor ebx, ebx          ; exit code 0
    int 0x80
