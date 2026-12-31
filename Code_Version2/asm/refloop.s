.text
.globl main
    j main

P1_INC:
    # INC: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 32(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 28(s0)
    lw t6, 24(s0)
    sw t5, 0(t6)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P2_ACC:
    # ACC: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 1
    sw t5, 24(s0)
    lw t5, 24(s0)
    lw t6, 20(s0)
    sw t5, 0(t6)
L0:
    lw t6, 20(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
    li t5, 5
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L2
    j L1
L2:
    lw t6, 12(s0)
    addi t5, t6, 20
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    lw t6, 24(s0)
    mv a0, t6
    lw t6, 32(s0)
    mv a1, t6
    lw t5, 12(s0)
    jal ra, P1_INC
    lw t6, 20(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 24(s0)
    lw t6, 20(s0)
    sw t5, 0(t6)
    j L0
L1:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # REFLOOP: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 0
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 20(s0)
    addi t5, s0, 16
    sw t5, 24(s0)
    lw t6, 24(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P2_ACC
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
