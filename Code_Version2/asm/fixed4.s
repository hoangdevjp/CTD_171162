.text
.globl main
    j main

P1_INPUT:
    # INPUT: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    li a7, 5
    ecall
    sw a0, 24(s0)
    lw t5, 24(s0)
    lw t6, 12(s0)
    sw t5, 56(t6)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 16(s0)
L0:
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t6, 12(s0)
    lw t5, 56(t6)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L2
    j L1
L2:
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 4
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    mul t5, t5, t6
    sw t5, 24(s0)
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 28(s0)
    lw t5, 28(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    li a7, 5
    ecall
    sw a0, 28(s0)
    lw t5, 28(s0)
    lw t6, 24(s0)
    sw t5, 0(t6)
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 16(s0)
    j L0
L1:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P2_OUTPUT:
    # OUTPUT: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    li t5, 0
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
L3:
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t6, 12(s0)
    lw t5, 56(t6)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sub t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L5
    j L4
L5:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 4
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    mul t5, t5, t6
    sw t5, 20(s0)
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 24(s0)
    lw t5, 24(s0)
    lw t6, 20(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t6, 20(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
    lw t6, 24(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 1
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    j L3
L4:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P3_SUM:
    # SUM: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    li t5, 0
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 16(s0)
L6:
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t6, 12(s0)
    lw t5, 56(t6)
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t5, t6
    bne t5, zero, L8
    j L7
L8:
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 4
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    mul t5, t5, t6
    sw t5, 28(s0)
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 32(s0)
    lw t5, 32(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    lw t5, 24(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 16(s0)
    j L6
L7:
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # EXAMPLE4: frame 80 bytes
    andi sp, sp, -16
    addi sp, sp, -80
    mv s0, sp
    li t5, 121
    sw t5, 64(s0)
    lw t5, 64(s0)
    sw t5, 60(s0)
L9:
    lw t5, 60(s0)
    sw t5, 64(s0)
    li t5, 121
    sw t5, 68(s0)
    lw t5, 64(s0)
    lw t6, 68(s0)
    xor t5, t5, t6
    seqz t5, t5
    bne t5, zero, L11
    j L10
L11:
    mv t5, s0
    jal ra, P1_INPUT
    mv t5, s0
    jal ra, P2_OUTPUT
    mv t5, s0
    jal ra, P3_SUM
    sw a0, 64(s0)
    lw t6, 64(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a7, 12
    ecall
    sw a0, 64(s0)
    lw t5, 64(s0)
    sw t5, 60(s0)
    j L9
L10:
    li a7, 10
    ecall
