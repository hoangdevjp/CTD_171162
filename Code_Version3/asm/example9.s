.text
.globl main
    j main

P2_PSUM1:
    # PSUM1: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw zero, 24(s0)
    li t5, 1
    sw t5, 20(s0)
L0:
    lw t0, 20(s0)
    lw t1, 16(s0)
    blt t1, t0, L1
    lw t0, 24(s0)
    lw t1, 20(s0)
    add t0, t0, t1
    sw t0, 24(s0)
    lw t0, 20(s0)
    addi t0, t0, 1
    sw t0, 20(s0)
    j L0
L1:
    lw t0, 24(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t1, 24(t6)
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 24(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t1, 24(t6)
    add t0, t0, t1
    lw t6, 12(s0)
    sw t0, 0(t6)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P3_PSUM2:
    # PSUM2: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t0, 16(s0)
    mv a0, t0
    lw t5, 12(s0)
    jal ra, P2_PSUM1
    lw t0, 20(s0)
    sw zero, 0(t0)
    li t5, 1
    sw t5, 24(s0)
L2:
    lw t0, 24(s0)
    lw t1, 16(s0)
    blt t1, t0, L3
    lw t0, 20(s0)
    lw t1, 20(s0)
    lw t2, 0(t1)
    lw t1, 24(s0)
    add t1, t2, t1
    sw t1, 0(t0)
    lw t0, 24(s0)
    addi t0, t0, 1
    sw t0, 24(s0)
    j L2
L3:
    lw t0, 20(s0)
    lw t1, 20(s0)
    lw t2, 0(t1)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t1, 24(t6)
    add t1, t2, t1
    sw t1, 0(t0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P1_FSUM:
    # FSUM: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t0, 16(s0)
    addi t1, s0, 20
    mv a0, t0
    mv a1, t1
    mv t5, s0
    jal ra, P3_PSUM2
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
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 24(s0)
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    lw t0, 16(s0)
    mv a0, t0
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
