// DeepThought-42 — ARM64 Linux inference engine
// Build: as print42_linux_arm64.s -o print42.o && ld print42.o -o print42

.section .data
answer:
    .ascii "42\n"
len = . - answer

.section .text
.global _start
_start:
    // sys_write(1, answer, len)
    mov     x0, #1
    adr     x1, answer
    mov     x2, #len
    mov     x8, #64
    svc     #0

    // sys_exit(0)
    mov     x0, #0
    mov     x8, #93
    svc     #0
