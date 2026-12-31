# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # LOOPS: frame 64 bytes, 8 KPL words
    addi sp, sp, -64
    mv s0, sp
    addi t5, s0, 28
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 32(s0)
    lw t5, 28(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
L18:
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 36(s0)
    lw t5, 36(s0)
    bne t5, zero, pass_20
    j L40
pass_20:
    addi t5, s0, 16
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    addi t5, s0, 20
    sw t5, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    j L18
L40:
L41:
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 7
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    sw t5, 32(s0)
    lw t5, 32(s0)
    bne t5, zero, pass_44
    j L51
pass_44:
    addi t5, s0, 16
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    j L41
L51:
    addi t5, s0, 28
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 36(s0)
    li t5, 3
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
L57:
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 36(s0)
    lw t5, 36(s0)
    bne t5, zero, pass_59
    j L72
pass_59:
    addi t5, s0, 16
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    j L57
L72:
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
