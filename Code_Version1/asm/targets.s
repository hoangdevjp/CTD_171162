# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # TARGETS: frame 48 bytes, 6 KPL words
    addi sp, sp, -48
    mv s0, sp
    addi t5, s0, 16
    sw t5, 24(s0)
    li t5, 5
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 24(s0)
    li t5, 3
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 24(s0)
    mv t5, s0
    jal ra, P1_TWO
    sw a0, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    mul t5, t5, t6
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 2
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    mul t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_TWO:
    # TWO: frame 32 bytes, 4 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    mv t5, s0
    sw t5, 16(s0)
    li t5, 2
    sw t5, 20(s0)
    lw t5, 16(s0)
    lw t6, 20(s0)
    sw t6, 0(t5)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
