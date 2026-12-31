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
    lw t0, 16(s0)
    beq t0, zero, L0
    lw t0, 16(s0)
    addi t0, t0, -1
    lw t1, 20(s0)
    lw t2, 20(s0)
    li t5, 6
    sub t2, t5, t2
    lw t3, 24(s0)
    sub t2, t2, t3
    mv a0, t0
    mv a1, t1
    mv a2, t2
    lw t5, 12(s0)
    jal ra, P1_HANOI
    lw t6, 12(s0)
    lw t0, 16(t6)
    addi t0, t0, 1
    lw t6, 12(s0)
    sw t0, 16(t6)
    li a0, 10
    li a7, 11
    ecall
    lw t6, 12(s0)
    lw t0, 16(t6)
    mv a0, t0
    li a7, 1
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    lw t0, 20(s0)
    mv a0, t0
    li a7, 1
    ecall
    lw t0, 24(s0)
    mv a0, t0
    li a7, 1
    ecall
    lw t0, 16(s0)
    addi t0, t0, -1
    lw t1, 20(s0)
    li t5, 6
    sub t1, t5, t1
    lw t2, 24(s0)
    sub t1, t1, t2
    lw t2, 24(s0)
    mv a0, t0
    mv a1, t1
    mv a2, t2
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
    sw t5, 20(s0)
L1:
    lw t0, 20(s0)
    li t6, 4
    blt t6, t0, L2
    li t5, 1
    sw t5, 16(s0)
L3:
    lw t0, 16(s0)
    li t6, 4
    blt t6, t0, L4
    li a0, 32
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t0, t0, 1
    sw t0, 16(s0)
    j L3
L4:
    li a7, 12
    ecall
    mv t0, a0
    sw t0, 32(s0)
    lw t0, 32(s0)
    mv a0, t0
    li a7, 11
    ecall
    lw t0, 20(s0)
    addi t0, t0, 1
    sw t0, 20(s0)
    j L1
L2:
    li t5, 1
    sw t5, 24(s0)
    li t5, 2
    sw t5, 28(s0)
    li t5, 2
    sw t5, 20(s0)
L5:
    lw t0, 20(s0)
    li t6, 4
    blt t6, t0, L6
    sw zero, 16(s0)
    lw t0, 20(s0)
    lw t1, 24(s0)
    lw t2, 28(s0)
    mv a0, t0
    mv a1, t1
    mv a2, t2
    mv t5, s0
    jal ra, P1_HANOI
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    addi t0, t0, 1
    sw t0, 20(s0)
    j L5
L6:
    li a7, 10
    ecall
