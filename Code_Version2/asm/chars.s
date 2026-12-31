.text
.globl main
main:
    # LETTERS: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 12
    ecall
    sw a0, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    li t5, 33
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
