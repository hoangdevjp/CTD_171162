.text
.globl main
main:
    # LOOPS: frame 48 bytes
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    sw zero, 28(s0)
    sw zero, 16(s0)
    lw t0, 28(s0)
    slli t0, t0, 2
    addi t1, s0, 20
    add t0, t1, t0
    li t5, 1
    sw t5, 0(t0)
L0:
    lw t1, 0(t0)
    li t6, 4
    blt t6, t1, L1
    lw t1, 16(s0)
    addi t2, s0, 20
    lw t3, 0(t2)
    add t1, t1, t3
    sw t1, 16(s0)
    lw t1, 0(t0)
    addi t1, t1, 1
    sw t1, 0(t0)
    j L0
L1:
L2:
    lw t0, 16(s0)
    li t6, 7
    bge t6, t0, L3
    lw t0, 16(s0)
    addi t0, t0, -1
    sw t0, 16(s0)
    j L2
L3:
    li t5, 3
    sw t5, 28(s0)
L4:
    lw t0, 28(s0)
    li t6, 1
    blt t6, t0, L5
    sw zero, 16(s0)
    lw t0, 28(s0)
    addi t0, t0, 1
    sw t0, 28(s0)
    j L4
L5:
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
