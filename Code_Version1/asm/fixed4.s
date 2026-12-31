# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE4: frame 80 bytes, 16 KPL words
    addi sp, sp, -80
    mv s0, sp
    addi t5, s0, 60
    sw t5, 64(s0)
    li t5, 121
    sw t5, 68(s0)
    lw t5, 64(s0)
    lw t6, 68(s0)
    sw t6, 0(t5)
L103:
    lw t5, 60(s0)
    sw t5, 64(s0)
    li t5, 121
    sw t5, 68(s0)
    lw t5, 64(s0)
    lw t6, 68(s0)
    xor t5, t5, t6
    seqz t5, t5
    sw t5, 64(s0)
    lw t5, 64(s0)
    bne t5, zero, pass_106
    j L121
pass_106:
    mv t5, s0
    jal ra, P1_INPUT
    mv t5, s0
    jal ra, P35_OUTPUT
    mv t5, s0
    jal ra, P67_SUM
    sw a0, 64(s0)
    lw a0, 64(s0)
    li a7, 1
    ecall
    addi t5, s0, 60
    sw t5, 64(s0)
    li a7, 12
    ecall
    sw a0, 68(s0)
    lw t5, 64(s0)
    lw t6, 68(s0)
    sw t6, 0(t5)
    j L103
L121:
    li a7, 10
    ecall

P1_INPUT:
    # INPUT: frame 48 bytes, 6 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    lw t6, 12(s0)
    addi t5, t6, 56
    sw t5, 24(s0)
    li a7, 5
    ecall
    sw a0, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 28(s0)
L12:
    lw t6, 12(s0)
    lw t5, 56(t6)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 28(s0)
    lw t5, 28(s0)
    bne t5, zero, pass_16
    j L33
pass_16:
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 28(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 28(s0)
    li a7, 5
    ecall
    sw a0, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t5, 28(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sw t6, 0(t5)
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw t6, 28(s0)
    lw t5, 0(t6)
    sw t5, 28(s0)
    j L12
L33:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P35_OUTPUT:
    # OUTPUT: frame 48 bytes, 5 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    addi t5, s0, 16
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 24(s0)
    li t5, 0
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw t6, 24(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
L43:
    lw t6, 12(s0)
    lw t5, 56(t6)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 24(s0)
    lw t5, 24(s0)
    bne t5, zero, pass_47
    j L65
pass_47:
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    mul t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 24(s0)
    lw t6, 24(s0)
    lw t5, 0(t6)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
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
    j L43
L65:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P67_SUM:
    # SUM: frame 48 bytes, 6 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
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
    li t5, 0
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
L75:
    lw t5, 16(s0)
    sw t5, 24(s0)
    lw t6, 12(s0)
    lw t5, 56(t6)
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    slt t5, t5, t6
    sw t5, 24(s0)
    lw t5, 24(s0)
    bne t5, zero, pass_78
    j L95
pass_78:
    addi t5, s0, 20
    sw t5, 24(s0)
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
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
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    j L75
L95:
    mv t5, s0
    sw t5, 24(s0)
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
