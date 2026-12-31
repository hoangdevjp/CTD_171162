# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE2: frame 48 bytes, 5 KPL words
    addi sp, sp, -48
    mv s0, sp
    addi t5, s0, 16
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
L8:
    li t5, 7
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 24(s0)
    lw t5, 24(s0)
    bne t5, zero, pass_10
    j L23
pass_10:
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
    j L8
L23:
    li a7, 10
    ecall
