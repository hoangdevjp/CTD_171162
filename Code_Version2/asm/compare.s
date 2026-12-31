.text
.globl main
main:
    # BRANCH: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    sw a0, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    xor t5, t5, t6
    seqz t5, t5
    bne t5, zero, L1
    j L0
L1:
    li t5, 65
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    j L2
L0:
    li t5, 97
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
L2:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    xor t5, t5, t6
    snez t5, t5
    bne t5, zero, L4
    j L3
L4:
    li t5, 66
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    j L5
L3:
    li t5, 98
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
L5:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t5, t6
    bne t5, zero, L7
    j L6
L7:
    li t5, 67
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    j L8
L6:
    li t5, 99
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
L8:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L10
    j L9
L10:
    li t5, 68
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    j L11
L9:
    li t5, 100
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
L11:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    bne t5, zero, L13
    j L12
L13:
    li t5, 69
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    j L14
L12:
    li t5, 101
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
L14:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t5, t6
    xori t5, t5, 1
    bne t5, zero, L16
    j L15
L16:
    li t5, 70
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
    j L17
L15:
    li t5, 102
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 11
    ecall
L17:
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
