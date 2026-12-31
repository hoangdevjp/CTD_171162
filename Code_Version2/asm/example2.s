.text
.globl main
    j main

P1_F:
    # F: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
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
    li t5, 1
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 0(s0)
    j L2
L0:
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sub t5, t5, t6
    sw t5, 24(s0)
    lw t6, 24(s0)
    mv a0, t6
    lw t5, 12(s0)
    jal ra, P1_F
    sw a0, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    mul t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 0(s0)
L2:
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # EXAMPLE2: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 1
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
L3:
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 7
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L5
    j L4
L5:
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_F
    sw a0, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 1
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
    li a7, 10
    ecall
