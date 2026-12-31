# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # FIBDEMO: frame 32 bytes, 4 KPL words
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    sw a0, 16(s0)
    lw a0, 16(s0)
    mv t5, s0
    jal ra, P1_FIB
    sw a0, 16(s0)
    lw a0, 16(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_FIB:
    # FIB: frame 48 bytes, 5 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 2
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    slt t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    bne t5, zero, pass_6
    j L11
pass_6:
    mv t5, s0
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    j L26
L11:
    mv t5, s0
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 1
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sub t5, t5, t6
    sw t5, 24(s0)
    lw a0, 24(s0)
    lw t5, 12(s0)
    jal ra, P1_FIB
    sw a0, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 2
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    lw a0, 28(s0)
    lw t5, 12(s0)
    jal ra, P1_FIB
    sw a0, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
L26:
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
