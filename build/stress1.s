# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # STRESS: frame 64 bytes, 8 KPL words
    addi sp, sp, -64
    mv s0, sp
    addi t5, s0, 16
    sw t5, 32(s0)
    li t5, 7
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    addi t5, s0, 20
    sw t5, 32(s0)
    li t5, 3
    sw t5, 36(s0)
    lw t6, 36(s0)
    neg t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    li t5, 5
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sw t6, 0(t5)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_71
    j div_zero
div_ok_71:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_80
    j div_zero
div_ok_80:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_95
    j div_zero
div_ok_95:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_101
    j div_zero
div_ok_101:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_122
    j div_zero
div_ok_122:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_132
    j div_zero
div_ok_132:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_158
    j div_zero
div_ok_158:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_181
    j div_zero
div_ok_181:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_213
    j div_zero
div_ok_213:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_224
    j div_zero
div_ok_224:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_244
    j div_zero
div_ok_244:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_254
    j div_zero
div_ok_254:
    div t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_280
    j div_zero
div_ok_280:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_292
    j div_zero
div_ok_292:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_337
    j div_zero
div_ok_337:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_341
    j div_zero
div_ok_341:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_355
    j div_zero
div_ok_355:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_373
    j div_zero
div_ok_373:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_380
    j div_zero
div_ok_380:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_433
    j div_zero
div_ok_433:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_434
    j div_zero
div_ok_434:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_439
    j div_zero
div_ok_439:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_451
    j div_zero
div_ok_451:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_520
    j div_zero
div_ok_520:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_522
    j div_zero
div_ok_522:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_533
    j div_zero
div_ok_533:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_535
    j div_zero
div_ok_535:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_552
    j div_zero
div_ok_552:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_570
    j div_zero
div_ok_570:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_576
    j div_zero
div_ok_576:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_577
    j div_zero
div_ok_577:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_581
    j div_zero
div_ok_581:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_605
    j div_zero
div_ok_605:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_619
    j div_zero
div_ok_619:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_621
    j div_zero
div_ok_621:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_635
    j div_zero
div_ok_635:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_653
    j div_zero
div_ok_653:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_660
    j div_zero
div_ok_660:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_681
    j div_zero
div_ok_681:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_687
    j div_zero
div_ok_687:
    div t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    li t5, 1
    sw t5, 60(s0)
    lw t5, 56(s0)
    lw t6, 60(s0)
    mul t5, t5, t6
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 52(s0)
    lw t6, 52(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_722
    j div_zero
div_ok_722:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_724
    j div_zero
div_ok_724:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_744
    j div_zero
div_ok_744:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_745
    j div_zero
div_ok_745:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_746
    j div_zero
div_ok_746:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_749
    j div_zero
div_ok_749:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_755
    j div_zero
div_ok_755:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_756
    j div_zero
div_ok_756:
    div t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_769
    j div_zero
div_ok_769:
    div t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_780
    j div_zero
div_ok_780:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_801
    j div_zero
div_ok_801:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_807
    j div_zero
div_ok_807:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_862
    j div_zero
div_ok_862:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_887
    j div_zero
div_ok_887:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_953
    j div_zero
div_ok_953:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_968
    j div_zero
div_ok_968:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 16(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_996
    j div_zero
div_ok_996:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_997
    j div_zero
div_ok_997:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_999
    j div_zero
div_ok_999:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1075
    j div_zero
div_ok_1075:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1136
    j div_zero
div_ok_1136:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1169
    j div_zero
div_ok_1169:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1177
    j div_zero
div_ok_1177:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1180
    j div_zero
div_ok_1180:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1190
    j div_zero
div_ok_1190:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1193
    j div_zero
div_ok_1193:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1205
    j div_zero
div_ok_1205:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1219
    j div_zero
div_ok_1219:
    div t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1245
    j div_zero
div_ok_1245:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1246
    j div_zero
div_ok_1246:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1267
    j div_zero
div_ok_1267:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1269
    j div_zero
div_ok_1269:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1287
    j div_zero
div_ok_1287:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1288
    j div_zero
div_ok_1288:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1296
    j div_zero
div_ok_1296:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1339
    j div_zero
div_ok_1339:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1354
    j div_zero
div_ok_1354:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1401
    j div_zero
div_ok_1401:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1446
    j div_zero
div_ok_1446:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1451
    j div_zero
div_ok_1451:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw a0, 52(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    sub t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1498
    j div_zero
div_ok_1498:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1500
    j div_zero
div_ok_1500:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    li t5, 2
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1536
    j div_zero
div_ok_1536:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1580
    j div_zero
div_ok_1580:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    li t5, 2048
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1623
    j div_zero
div_ok_1623:
    div t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1640
    j div_zero
div_ok_1640:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_1660
    j div_zero
div_ok_1660:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_1661
    j div_zero
div_ok_1661:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1697
    j div_zero
div_ok_1697:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1703
    j div_zero
div_ok_1703:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1713
    j div_zero
div_ok_1713:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1722
    j div_zero
div_ok_1722:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1751
    j div_zero
div_ok_1751:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1753
    j div_zero
div_ok_1753:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1783
    j div_zero
div_ok_1783:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1804
    j div_zero
div_ok_1804:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_1813
    j div_zero
div_ok_1813:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    li t5, 0
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    sub t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1957
    j div_zero
div_ok_1957:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_1969
    j div_zero
div_ok_1969:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1993
    j div_zero
div_ok_1993:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_1997
    j div_zero
div_ok_1997:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2003
    j div_zero
div_ok_2003:
    div t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2037
    j div_zero
div_ok_2037:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2052
    j div_zero
div_ok_2052:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2067
    j div_zero
div_ok_2067:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2084
    j div_zero
div_ok_2084:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2093
    j div_zero
div_ok_2093:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2126
    j div_zero
div_ok_2126:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_2136
    j div_zero
div_ok_2136:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2167
    j div_zero
div_ok_2167:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2178
    j div_zero
div_ok_2178:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2207
    j div_zero
div_ok_2207:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2262
    j div_zero
div_ok_2262:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2263
    j div_zero
div_ok_2263:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2291
    j div_zero
div_ok_2291:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_2294
    j div_zero
div_ok_2294:
    div t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 16(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2354
    j div_zero
div_ok_2354:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2386
    j div_zero
div_ok_2386:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2420
    j div_zero
div_ok_2420:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2434
    j div_zero
div_ok_2434:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2471
    j div_zero
div_ok_2471:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2480
    j div_zero
div_ok_2480:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 16(s0)
    sw t5, 52(s0)
    lw a0, 52(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    sub t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_2524
    j div_zero
div_ok_2524:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2536
    j div_zero
div_ok_2536:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2544
    j div_zero
div_ok_2544:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    li t5, 1
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2586
    j div_zero
div_ok_2586:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2636
    j div_zero
div_ok_2636:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    li t5, 0
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 1
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2704
    j div_zero
div_ok_2704:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2705
    j div_zero
div_ok_2705:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2739
    j div_zero
div_ok_2739:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2764
    j div_zero
div_ok_2764:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2795
    j div_zero
div_ok_2795:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2820
    j div_zero
div_ok_2820:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw a0, 48(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw a0, 52(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2876
    j div_zero
div_ok_2876:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t5, s0, 24
    sw t5, 32(s0)
    li t5, 1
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
    li t5, 2048
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw a0, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_2907
    j div_zero
div_ok_2907:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2908
    j div_zero
div_ok_2908:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2919
    j div_zero
div_ok_2919:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2930
    j div_zero
div_ok_2930:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2934
    j div_zero
div_ok_2934:
    div t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    slli t6, t6, 2
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw a0, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_2953
    j div_zero
div_ok_2953:
    div t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw a0, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2987
    j div_zero
div_ok_2987:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw a0, 32(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_DOUBLE:
    # DOUBLE: frame 32 bytes, 5 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    mv t5, s0
    sw t5, 20(s0)
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 2
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    mul t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
div_zero:
    la a0, msg_div
    li a7, 4
    ecall
    li a7, 10
    ecall
.data
msg_div: .asciz "Runtime error: Divide by zero!\n"
