.text
.globl main
main:
    # EXAMPLE2: frame 32 bytes
    # N -> s1
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 24(s0)
    li a7, 5
    ecall
    mv s1, a0
    mv a0, s1
    mv t5, s0
    jal ra, P1_FSUM
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_FSUM:
    # FSUM: frame 32 bytes
    # N -> t0
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    mv t0, a0
    addi t1, s0, 20
    mv a0, t0
    mv a1, t1
    mv t5, s0
    jal ra, P3_PSUM2
    lw t0, 0(s0)
    mv a0, t0
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_PSUM1:
    # PSUM1: frame 32 bytes
    # N -> t2
    # I -> t0
    # S -> t1
    addi sp, sp, -32
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    mv t2, a0
    li t1, 0
    li t0, 1
L2_0:
    blt t2, t0, L2_1
    add t1, t1, t0
    addi t0, t0, 1
    j L2_0
L2_1:
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t0, 24(t6)
    add t0, t1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t0, 24(t6)
    add t0, t1, t0
    lw t6, 12(s0)
    sw t0, 0(t6)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P3_PSUM2:
    # PSUM2: frame 48 bytes
    # N -> s2
    # S -> s1
    # I -> t0
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw s1, 28(s0)
    sw s2, 32(s0)
    mv s2, a0
    mv s1, a1
    mv a0, s2
    lw t5, 12(s0)
    jal ra, P2_PSUM1
    sw zero, 0(s1)
    li t0, 1
L3_0:
    blt s2, t0, L3_1
    lw t1, 0(s1)
    add t1, t1, t0
    sw t1, 0(s1)
    addi t0, t0, 1
    j L3_0
L3_1:
    lw t0, 0(s1)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t1, 24(t6)
    add t0, t0, t1
    sw t0, 0(s1)
    lw s1, 28(s0)
    lw s2, 32(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
