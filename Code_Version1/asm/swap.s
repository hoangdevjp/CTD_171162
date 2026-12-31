# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # SWAPDEMO: frame 32 bytes, 6 KPL words
    addi sp, sp, -32
    mv s0, sp
    addi t5, s0, 16
    sw t5, 24(s0)
    li a7, 5
    ecall
    sw a0, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 24(s0)
    li a7, 5
    ecall
    sw a0, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 24(s0)
    addi t5, s0, 20
    sw t5, 28(s0)
    lw a0, 24(s0)
    lw a1, 28(s0)
    mv t5, s0
    jal ra, P1_SWAP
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

P1_SWAP:
    # SWAP: frame 48 bytes, 7 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    addi t5, s0, 24
    sw t5, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 24(s0)
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
