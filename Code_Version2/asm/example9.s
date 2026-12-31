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
    li t5, 0
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 20(s0)
L0:
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L2
    j L1
L2:
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 24(s0)
    lw t5, 20(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 20(s0)
    j L0
L1:
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 24(t6)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 24(t6)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 28(s0)
    lw t6, 12(s0)
    sw t5, 0(t6)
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
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    lw t5, 12(s0)
    jal ra, P2_PSUM1
    lw t5, 20(s0)
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 32(s0)
    lw t6, 28(s0)
    sw t5, 0(t6)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 24(s0)
L3:
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L5
    j L4
L5:
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 24(s0)
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 32(s0)
    lw t6, 28(s0)
    sw t5, 0(t6)
    lw t5, 24(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 24(s0)
    j L3
L4:
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 24(t6)
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 32(s0)
    lw t6, 28(s0)
    sw t5, 0(t6)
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
    lw t5, 16(s0)
    sw t5, 24(s0)
    addi t5, s0, 20
    sw t5, 28(s0)
    lw t6, 24(s0)
    mv a0, t6
    lw t6, 28(s0)
    mv a1, t6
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
    sw a0, 28(s0)
    lw t5, 28(s0)
    sw t5, 24(s0)
    li a7, 5
    ecall
    sw a0, 28(s0)
    lw t5, 28(s0)
    sw t5, 16(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_FSUM
    sw a0, 28(s0)
    lw t6, 28(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
