# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # BRANCH: frame 32 bytes, 5 KPL words
    addi sp, sp, -32
    mv s0, sp
    addi t5, s0, 16
    sw t5, 20(s0)
    li a7, 5
    ecall
    sw a0, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    xor t5, t5, t6
    seqz t5, t5
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_8
    j L12
pass_8:
    li t5, 65
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    j L14
L12:
    li t5, 97
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
L14:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    xor t5, t5, t6
    snez t5, t5
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_17
    j L21
pass_17:
    li t5, 66
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    j L23
L21:
    li t5, 98
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
L23:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_26
    j L30
pass_26:
    li t5, 67
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    j L32
L30:
    li t5, 99
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
L32:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_35
    j L39
pass_35:
    li t5, 68
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    j L41
L39:
    li t5, 100
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
L41:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_44
    j L48
pass_44:
    li t5, 69
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    j L50
L48:
    li t5, 101
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
L50:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t5, t6
    xori t5, t5, 1
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_53
    j L57
pass_53:
    li t5, 70
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
    j L59
L57:
    li t5, 102
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 11
    ecall
L59:
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
