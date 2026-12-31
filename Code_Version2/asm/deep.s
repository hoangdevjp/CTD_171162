.text
.globl main
    j main

P1_TWICE:
    # TWICE: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 2
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    mul t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # DEPTH: frame 48 bytes
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li a7, 5
    ecall
    sw a0, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_TWICE
    sw a0, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_TWICE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
