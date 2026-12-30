// DeepThought-42 — ARM64 Darwin inference engine
// Build: as -arch arm64 print42_darwin_arm64.s -o print42.o &&
//        ld print42.o -o print42 -lSystem -syslibroot "$(xcrun --sdk macosx --show-sdk-path)" -e _main -arch arm64

.section __DATA,__data
answer:
    .ascii "42\n"
len = . - answer

.section __TEXT,__text
.globl _main
.p2align 2
_main:
    // write(1, answer, len)
    mov     x0, #1
    adrp    x1, answer@PAGE
    add     x1, x1, answer@PAGEOFF
    mov     x2, #len
    mov     x16, #4
    svc     #0x80

    // exit(0)
    mov     x0, #0
    mov     x16, #1
    svc     #0x80
