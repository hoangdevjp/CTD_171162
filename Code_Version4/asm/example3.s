.text
.globl main
main:
    # EXAMPLE3: frame 48 bytes
    # N -> s1
    # P -> s2
    # Q -> s3
    # C -> s2
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li s1, 1
L0:
    li t6, 4
    blt t6, s1, L1
    li t5, 1
    sw t5, 16(s0)
L2:
    lw t0, 16(s0)
    li t6, 4
    blt t6, t0, L3
    li a0, 32
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t0, t0, 1
    sw t0, 16(s0)
    j L2
L3:
    li a7, 12
    ecall
    mv s2, a0
    mv a0, s2
    li a7, 11
    ecall
    addi s1, s1, 1
    j L0
L1:
    li s2, 1
    li s3, 2
    li s1, 2
L4:
    li t6, 4
    blt t6, s1, L5
    sw zero, 16(s0)
    mv a0, s1
    mv a1, s2
    mv a2, s3
    mv t5, s0
    jal ra, P1_HANOI
    li a0, 10
    li a7, 11
    ecall
    addi s1, s1, 1
    j L4
L5:
    li a7, 10
    ecall

P1_HANOI:
    # HANOI: frame 48 bytes
    # N -> s1
    # S -> s2
    # Z -> s3
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw s1, 28(s0)
    sw s2, 32(s0)
    sw s3, 36(s0)
    mv s1, a0
    mv s2, a1
    mv s3, a2
    beq s1, zero, L1_0
    addi t0, s1, -1
    li t5, 6
    sub t1, t5, s2
    sub t1, t1, s3
    mv a0, t0
    mv a1, s2
    mv a2, t1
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
    mv a0, s1
    li a7, 1
    ecall
    mv a0, s2
    li a7, 1
    ecall
    mv a0, s3
    li a7, 1
    ecall
    addi t0, s1, -1
    li t5, 6
    sub t1, t5, s2
    sub t1, t1, s3
    mv a0, t0
    mv a1, t1
    mv a2, s3
    lw t5, 12(s0)
    jal ra, P1_HANOI
L1_0:
    lw s1, 28(s0)
    lw s2, 32(s0)
    lw s3, 36(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
