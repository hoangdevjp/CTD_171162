.text
.globl main
main:
    # EXAMPLE1: frame 16 bytes
    andi sp, sp, -16
    addi sp, sp, -16
    mv s0, sp
    li a7, 10
    ecall
