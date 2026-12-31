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
    lw t0, 16(s0)
    slli t0, t0, 1
    sw t0, 0(s0)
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
    mv t0, a0
    sw t0, 16(s0)
    lw t0, 16(s0)
    lw t1, 16(s0)
    lw t2, 16(s0)
    lw t3, 16(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    sw t0, 20(s0)
    sw t1, 24(s0)
    sw t2, 28(s0)
    sw t3, 32(s0)
    mv t5, s0
    jal ra, P1_TWICE
    lw t0, 20(s0)
    lw t1, 24(s0)
    lw t2, 28(s0)
    lw t3, 32(s0)
    sw a0, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    sw t0, 20(s0)
    sw t1, 24(s0)
    sw t2, 28(s0)
    sw t3, 32(s0)
    mv t5, s0
    jal ra, P1_TWICE
    lw t0, 20(s0)
    lw t1, 24(s0)
    lw t2, 28(s0)
    lw t3, 32(s0)
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    add t3, t3, t6
    add t2, t2, t3
    add t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
