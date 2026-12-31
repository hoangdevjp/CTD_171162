.text
.globl main
    j main

P1_SQUARE:
    # SQUARE: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t0, 16(s0)
    lw t1, 16(s0)
    mul t0, t0, t1
    sw t0, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # SQUARES: frame 48 bytes
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    sw zero, 24(s0)
    li t5, 1
    sw t5, 20(s0)
L0:
    lw t0, 20(s0)
    lw t1, 16(s0)
    blt t1, t0, L1
    lw t0, 20(s0)
    li t6, 2
    bge t6, t0, L2
    lw t0, 24(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 28(s0)
    mv t5, s0
    jal ra, P1_SQUARE
    lw t0, 28(s0)
    mv t1, a0
    add t0, t0, t1
    sw t0, 24(s0)
L2:
    lw t0, 20(s0)
    addi t0, t0, 1
    sw t0, 20(s0)
    j L0
L1:
    lw t0, 24(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
