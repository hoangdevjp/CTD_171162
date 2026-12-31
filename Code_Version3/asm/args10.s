.text
.globl main
    j main

P1_TEN:
    # TEN: frame 80 bytes
    addi sp, sp, -80
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    sw a2, 24(s0)
    sw a3, 28(s0)
    sw a4, 32(s0)
    sw a5, 36(s0)
    sw a6, 40(s0)
    sw a7, 44(s0)
    lw t6, 80(s0)
    sw t6, 48(s0)
    lw t6, 84(s0)
    sw t6, 52(s0)
    lw t0, 52(s0)
    lw t1, 16(s0)
    lw t2, 20(s0)
    add t1, t1, t2
    lw t2, 24(s0)
    add t1, t1, t2
    lw t2, 28(s0)
    add t1, t1, t2
    lw t2, 32(s0)
    add t1, t1, t2
    lw t2, 36(s0)
    add t1, t1, t2
    lw t2, 40(s0)
    add t1, t1, t2
    lw t2, 44(s0)
    add t1, t1, t2
    lw t2, 48(s0)
    add t1, t1, t2
    sw t1, 0(t0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 80
    ret
main:
    # MANY: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    sw zero, 16(s0)
    addi t0, s0, 16
    addi sp, sp, -16
    li a0, 1
    li a1, 2
    li a2, 3
    li a3, 4
    li a4, 5
    li a5, 6
    li a6, 7
    li a7, 8
    li t6, 9
    sw t6, 0(sp)
    sw t0, 4(sp)
    mv t5, s0
    jal ra, P1_TEN
    addi sp, sp, 16
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a7, 10
    ecall
