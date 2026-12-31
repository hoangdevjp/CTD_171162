# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # MANY: frame 64 bytes, 5 KPL words
    addi sp, sp, -64
    mv s0, sp
    addi t5, s0, 16
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    li t5, 1
    sw t5, 20(s0)
    li t5, 2
    sw t5, 24(s0)
    li t5, 3
    sw t5, 28(s0)
    li t5, 4
    sw t5, 32(s0)
    li t5, 5
    sw t5, 36(s0)
    li t5, 6
    sw t5, 40(s0)
    li t5, 7
    sw t5, 44(s0)
    li t5, 8
    sw t5, 48(s0)
    li t5, 9
    sw t5, 52(s0)
    addi t5, s0, 16
    sw t5, 56(s0)
    addi sp, sp, -16
    lw a0, 20(s0)
    lw a1, 24(s0)
    lw a2, 28(s0)
    lw a3, 32(s0)
    lw a4, 36(s0)
    lw a5, 40(s0)
    lw a6, 44(s0)
    lw a7, 48(s0)
    lw t6, 52(s0)
    sw t6, 0(sp)
    lw t6, 56(s0)
    sw t6, 4(sp)
    mv t5, s0
    jal ra, P1_TEN
    addi sp, sp, 16
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 1
    ecall
    li a7, 10
    ecall

P1_TEN:
    # TEN: frame 80 bytes, 14 KPL words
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
    lw t5, 52(s0)
    sw t5, 56(s0)
    lw t5, 16(s0)
    sw t5, 60(s0)
    lw t5, 20(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 24(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 28(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 32(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 36(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 40(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 44(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 48(s0)
    sw t5, 64(s0)
    lw t5, 60(s0)
    lw t6, 64(s0)
    add t5, t5, t6
    sw t5, 60(s0)
    lw t5, 56(s0)
    lw t6, 60(s0)
    sw t6, 0(t5)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 80
    ret
