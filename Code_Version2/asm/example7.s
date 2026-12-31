.text
.globl main
main:
    # EXAMPLE2: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 1
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
L0:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 7
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L2
    j L1
L2:
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 1
    ecall
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 1
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    j L0
L1:
    li a7, 10
    ecall
