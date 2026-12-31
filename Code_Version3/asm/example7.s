.text
.globl main
main:
    # EXAMPLE2: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 1
    sw t5, 16(s0)
L0:
    lw t0, 16(s0)
    li t6, 7
    blt t6, t0, L1
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    lw t0, 16(s0)
    addi t0, t0, 1
    sw t0, 16(s0)
    j L0
L1:
    li a7, 10
    ecall
