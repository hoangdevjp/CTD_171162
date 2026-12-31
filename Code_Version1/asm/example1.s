# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE1: frame 16 bytes, 4 KPL words
    addi sp, sp, -16
    mv s0, sp
    li a7, 10
    ecall
