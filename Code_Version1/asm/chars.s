# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # LETTERS: frame 32 bytes, 5 KPL words
    addi sp, sp, -32
    mv s0, sp
    addi t5, s0, 16
    sw t5, 20(s0)
    li a7, 12
    ecall
    sw a0, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    li t5, 33
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
