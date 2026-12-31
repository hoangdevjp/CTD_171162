# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # SQUARES: frame 48 bytes, 7 KPL words
    addi sp, sp, -48
    mv s0, sp
    addi t5, s0, 16
    sw t5, 28(s0)
    li a7, 5
    ecall
    sw a0, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    addi t5, s0, 24
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
L22:
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 32(s0)
    lw t5, 32(s0)
    bne t5, zero, pass_24
    j L46
pass_24:
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    sw t5, 32(s0)
    lw t5, 32(s0)
    bne t5, zero, pass_28
    j L37
pass_28:
    addi t5, s0, 24
    sw t5, 32(s0)
    lw t5, 24(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_SQUARE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
L37:
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    j L22
L46:
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw a0, 28(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_SQUARE:
    # SQUARE: frame 32 bytes, 5 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    mv t5, s0
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    mul t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
