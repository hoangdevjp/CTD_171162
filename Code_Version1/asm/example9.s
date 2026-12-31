# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE2: frame 48 bytes, 7 KPL words
    addi sp, sp, -48
    mv s0, sp
    addi t5, s0, 24
    sw t5, 28(s0)
    li a7, 5
    ecall
    sw a0, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 28(s0)
    li a7, 5
    ecall
    sw a0, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw a0, 28(s0)
    mv t5, s0
    jal ra, P1_FSUM
    sw a0, 28(s0)
    lw a0, 28(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_FSUM:
    # FSUM: frame 32 bytes, 6 KPL words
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
    lw a0, 24(s0)
    lw a1, 28(s0)
    mv t5, s0
    jal ra, P42_PSUM2
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_PSUM1:
    # PSUM1: frame 48 bytes, 7 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    addi t5, s0, 24
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
L13:
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 32(s0)
    lw t5, 32(s0)
    bne t5, zero, pass_15
    j L30
pass_15:
    addi t5, s0, 24
    sw t5, 32(s0)
    lw t5, 24(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    j L13
L30:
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
    lw a0, 28(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t6, 12(s0)
    mv t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    sw t5, 32(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 24(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P42_PSUM2:
    # PSUM2: frame 48 bytes, 7 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw a0, 28(s0)
    lw t5, 12(s0)
    jal ra, P2_PSUM1
    lw t5, 20(s0)
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    addi t5, s0, 24
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
L57:
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 32(s0)
    lw t5, 32(s0)
    bne t5, zero, pass_59
    j L75
pass_59:
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 24(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    j L57
L75:
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 24(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
