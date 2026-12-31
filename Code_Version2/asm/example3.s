.text
.globl main
    j main

P1_HANOI:
    # HANOI: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    sw a2, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    xor t5, t5, t6
    snez t5, t5
    bne t5, zero, L1
    j L0
L1:
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 24(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t6, 28(s0)
    mv a0, t6
    lw t6, 32(s0)
    mv a1, t6
    lw t6, 36(s0)
    mv a2, t6
    lw t5, 12(s0)
    jal ra, P1_HANOI
    lw t6, 12(s0)
    lw t5, 16(t6)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 28(s0)
    lw t6, 12(s0)
    sw t5, 16(t6)
    li a0, 10
    li a7, 11
    ecall
    lw t6, 12(s0)
    lw t5, 16(t6)
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    li a7, 1
    ecall
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    li a7, 1
    ecall
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    li a7, 1
    ecall
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    li a7, 1
    ecall
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    li t5, 6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 24(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 24(s0)
    sw t5, 36(s0)
    lw t6, 28(s0)
    mv a0, t6
    lw t6, 32(s0)
    mv a1, t6
    lw t6, 36(s0)
    mv a2, t6
    lw t5, 12(s0)
    jal ra, P1_HANOI
L0:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # EXAMPLE3: frame 48 bytes
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li t5, 1
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 20(s0)
L2:
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L4
    j L3
L4:
    li t5, 1
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 16(s0)
L5:
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L7
    j L6
L7:
    li t5, 32
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 16(s0)
    j L5
L6:
    li a7, 12
    ecall
    sw a0, 36(s0)
    lw t5, 36(s0)
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 20(s0)
    j L2
L3:
    li t5, 1
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 24(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 28(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 20(s0)
L8:
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L10
    j L9
L10:
    li t5, 0
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 16(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 24(s0)
    sw t5, 40(s0)
    lw t5, 28(s0)
    sw t5, 44(s0)
    lw t6, 36(s0)
    mv a0, t6
    lw t6, 40(s0)
    mv a1, t6
    lw t6, 44(s0)
    mv a2, t6
    mv t5, s0
    jal ra, P1_HANOI
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 20(s0)
    j L8
L9:
    li a7, 10
    ecall
