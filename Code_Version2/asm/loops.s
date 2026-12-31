.text
.globl main
main:
    # LOOPS: frame 48 bytes
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li t5, 0
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 16(s0)
    lw t5, 28(s0)
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 20
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    sw t5, 0(t6)
L0:
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L2
    j L1
L2:
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 20
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 16(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    sw t5, 0(t6)
    j L0
L1:
L3:
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 7
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    bne t5, zero, L5
    j L4
L5:
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 16(s0)
    j L3
L4:
    li t5, 3
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 28(s0)
L6:
    lw t5, 28(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L8
    j L7
L8:
    li t5, 0
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 16(s0)
    lw t5, 28(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 28(s0)
    j L6
L7:
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
