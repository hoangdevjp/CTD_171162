# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE2: frame 48 bytes, 5 KPL words
    addi sp, sp, -48
    mv s0, sp
    addi t5, s0, 16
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
L29:
    li t5, 7
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 24(s0)
    lw t5, 24(s0)
    bne t5, zero, pass_31
    j L47
pass_31:
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    mv t5, s0
    jal ra, P1_F
    sw a0, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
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
    j L29
L47:
    li a7, 10
    ecall

P1_F:
    # F: frame 48 bytes, 5 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 0
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    xor t5, t5, t6
    seqz t5, t5
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_6
    j L11
pass_6:
    mv t5, s0
    sw t5, 20(s0)
    li t5, 1
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    j L21
L11:
    mv t5, s0
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    lw a0, 28(s0)
    lw t5, 12(s0)
    jal ra, P1_F
    sw a0, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    mul t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
L21:
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
