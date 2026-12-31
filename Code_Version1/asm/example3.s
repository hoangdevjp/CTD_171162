# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE3: frame 64 bytes, 9 KPL words
    addi sp, sp, -64
    mv s0, sp
    addi t5, s0, 20
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sw t6, 0(t5)
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
L53:
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 40(s0)
    lw t5, 40(s0)
    bne t5, zero, pass_55
    j L91
pass_55:
    addi t5, s0, 16
    sw t5, 40(s0)
    lw t5, 40(s0)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sw t6, 0(t5)
    lw t5, 40(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
L62:
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 44(s0)
    lw t5, 44(s0)
    bne t5, zero, pass_64
    j L76
pass_64:
    li t5, 32
    sw t5, 44(s0)
    lw a0, 44(s0)
    li a7, 11
    ecall
    lw t5, 40(s0)
    sw t5, 44(s0)
    lw t5, 44(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sw t6, 0(t5)
    lw t5, 40(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    j L62
L76:
    addi t5, s0, 32
    sw t5, 40(s0)
    li a7, 12
    ecall
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sw t6, 0(t5)
    lw t5, 32(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    li a7, 11
    ecall
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t5, 40(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sw t6, 0(t5)
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    j L53
L91:
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    addi t5, s0, 28
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 36(s0)
    lw t5, 36(s0)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sw t6, 0(t5)
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
L104:
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slt t5, t6, t5
    xori t5, t5, 1
    sw t5, 40(s0)
    lw t5, 40(s0)
    bne t5, zero, pass_106
    j L126
pass_106:
    addi t5, s0, 16
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 24(s0)
    sw t5, 44(s0)
    lw t5, 28(s0)
    sw t5, 48(s0)
    lw a0, 40(s0)
    lw a1, 44(s0)
    lw a2, 48(s0)
    mv t5, s0
    jal ra, P1_HANOI
    li a0, 10
    li a7, 11
    ecall
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t5, 40(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sw t6, 0(t5)
    lw t5, 36(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    j L104
L126:
    li a7, 10
    ecall

P1_HANOI:
    # HANOI: frame 48 bytes, 7 KPL words
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    sw a2, 24(s0)
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    xor t5, t5, t6
    snez t5, t5
    sw t5, 28(s0)
    lw t5, 28(s0)
    bne t5, zero, pass_6
    j L45
pass_6:
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 24(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw a0, 28(s0)
    lw a1, 32(s0)
    lw a2, 36(s0)
    lw t5, 12(s0)
    jal ra, P1_HANOI
    lw t6, 12(s0)
    addi t5, t6, 16
    sw t5, 28(s0)
    lw t6, 12(s0)
    lw t5, 16(t6)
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
    li a0, 10
    li a7, 11
    ecall
    lw t6, 12(s0)
    lw t5, 16(t6)
    sw t5, 28(s0)
    lw a0, 28(s0)
    li a7, 1
    ecall
    lw t5, 16(s0)
    sw t5, 28(s0)
    lw a0, 28(s0)
    li a7, 1
    ecall
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw a0, 28(s0)
    li a7, 1
    ecall
    lw t5, 24(s0)
    sw t5, 28(s0)
    lw a0, 28(s0)
    li a7, 1
    ecall
    lw t5, 16(s0)
    sw t5, 28(s0)
    li t5, 1
    sw t5, 32(s0)
    lw t5, 28(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 28(s0)
    li t5, 6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 24(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 24(s0)
    sw t5, 36(s0)
    lw a0, 28(s0)
    lw a1, 32(s0)
    lw a2, 36(s0)
    lw t5, 12(s0)
    jal ra, P1_HANOI
L45:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
