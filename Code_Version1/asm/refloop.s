# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # REFLOOP: frame 32 bytes, 6 KPL words
    addi sp, sp, -32
    mv s0, sp
    addi t5, s0, 20
    sw t5, 24(s0)
    li t5, 0
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 24(s0)
    lw a0, 24(s0)
    mv t5, s0
    jal ra, P10_ACC
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_INC:
    # INC: frame 48 bytes, 6 KPL words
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
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P10_ACC:
    # ACC: frame 48 bytes, 5 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
L18:
    li t5, 5
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 24(s0)
    lw t5, 24(s0)
    bne t5, zero, pass_20
    j L36
pass_20:
    lw t6, 12(s0)
    addi t5, t6, 20
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 28(s0)
    lw a0, 24(s0)
    lw a1, 28(s0)
    lw t5, 12(s0)
    jal ra, P1_INC
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
    j L18
L36:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
