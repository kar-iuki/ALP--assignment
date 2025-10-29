section .data
    sum dd 0              ; 32-bit variable to store sum

section .text
    global _start         ; Linux entry point

_start:
    mov ecx, 25           ; Start = 25
    mov ebx, 15           ; End = 15
    mov eax, 0            ; Accumulator for sum

loop_start:
    add eax, ecx          ; Add current number to sum
    dec ecx               ; Decrement number
    cmp ecx, ebx
    jge loop_start        ; Continue while ecx >= 15

    mov [sum], eax        ; Store final sum in memory (optional)

    ; Exit program
    mov eax, 1            ; sys_exit
    xor ebx, ebx          ; exit code 0
    int 0x80
