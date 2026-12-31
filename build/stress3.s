.text
.globl main
    j main

P1_DOUBLE:
    # DOUBLE: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t0, 16(s0)
    slli t0, t0, 1
    sw t0, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # STRESS: frame 64 bytes
    andi sp, sp, -16
    addi sp, sp, -64
    mv s0, sp
    li t5, 7
    sw t5, 16(s0)
    li t5, -3
    sw t5, 20(s0)
    addi t0, s0, 24
    addi t0, t0, 4
    li t5, 5
    sw t5, 0(t0)
    lw t0, 20(s0)
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 2048
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    slli t0, t1, 11
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    bne t2, zero, div_ok_0
    j div_zero
div_ok_0:
    div t0, t0, t2
    li t6, 2048
    add t0, t0, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    li t5, 2
    bne t0, zero, div_ok_1
    j div_zero
div_ok_1:
    div t0, t5, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    bne t2, zero, div_ok_2
    j div_zero
div_ok_2:
    div t0, t0, t2
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    bne t2, zero, div_ok_3
    j div_zero
div_ok_3:
    div t1, t1, t2
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    mul t2, t2, t3
    add t1, t1, t2
    bne t1, zero, div_ok_4
    j div_zero
div_ok_4:
    div t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t1, t1, -2048
    lw t2, 16(s0)
    slli t2, t2, 1
    bne t2, zero, div_ok_5
    j div_zero
div_ok_5:
    div t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    add t2, t2, t3
    lw t3, 16(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t3, t3, t6
    mul t2, t2, t3
    mul t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    li t6, 2048
    add t0, t0, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 16(s0)
    bne t1, zero, div_ok_6
    j div_zero
div_ok_6:
    div t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    add t1, t1, t2
    sub t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, t2, -2048
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    slli t2, t2, 1
    mul t1, t1, t2
    bne t1, zero, div_ok_7
    j div_zero
div_ok_7:
    div t0, t0, t1
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    mul t0, t0, t2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    add t0, t0, t1
    li t5, -2046
    bne t0, zero, div_ok_8
    j div_zero
div_ok_8:
    div t0, t5, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    bne t1, zero, div_ok_9
    j div_zero
div_ok_9:
    div t0, t0, t1
    lw t1, 16(s0)
    mul t1, t1, zero
    sub t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t3, 0(t1)
    lw t1, 16(s0)
    add t1, t3, t1
    add t1, t2, t1
    bne t1, zero, div_ok_10
    j div_zero
div_ok_10:
    div t0, t0, t1
    lw t1, 20(s0)
    lw t2, 16(s0)
    mul t1, t1, t2
    lw t2, 16(s0)
    mul t1, t1, t2
    bne t1, zero, div_ok_11
    j div_zero
div_ok_11:
    div t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, t2, -2
    lw t2, 16(s0)
    mul t2, t2, zero
    lw t3, 16(s0)
    mul t2, t2, t3
    mul t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_12
    j div_zero
div_ok_12:
    div t2, zero, t2
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t3, t3, t6
    sub t2, t2, t3
    lw t3, 20(s0)
    li t6, 2048
    add t3, t3, t6
    li t6, 2048
    div t3, t3, t6
    sub t2, t2, t3
    add t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    addi t0, s0, 24
    addi t0, t0, 4
    lw t2, 0(t0)
    add t0, t1, t2
    li t5, 2
    sub t0, t5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t2, 40(s0)
    mv t1, a0
    bne t1, zero, div_ok_13
    j div_zero
div_ok_13:
    div t1, t2, t1
    li t6, 2048
    add t1, t1, t6
    sub t0, t0, t1
    bne t0, zero, div_ok_14
    j div_zero
div_ok_14:
    div t0, zero, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mv t0, t1
    lw t1, 20(s0)
    li t5, 2048
    sub t1, t5, t1
    bne t1, zero, div_ok_15
    j div_zero
div_ok_15:
    div t0, t0, t1
    lw t1, 16(s0)
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    li t5, 2048
    sub t1, t5, t1
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t1, t1, zero
    lw t2, 20(s0)
    lw t3, 16(s0)
    bne t3, zero, div_ok_16
    j div_zero
div_ok_16:
    div t2, t2, t3
    mul t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    li t5, 2
    bne t2, zero, div_ok_17
    j div_zero
div_ok_17:
    div t2, t5, t2
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t6, 48(s0)
    add t3, t3, t6
    mul t2, t2, t3
    add t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    slli t1, t2, 1
    add t0, t0, t1
    mul t0, t0, zero
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    slli t1, t1, 11
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    bne t3, zero, div_ok_18
    j div_zero
div_ok_18:
    div t2, t2, t3
    bne t2, zero, div_ok_19
    j div_zero
div_ok_19:
    div t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_20
    j div_zero
div_ok_20:
    div t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t3, t3, t6
    li t5, 2
    bne t3, zero, div_ok_21
    j div_zero
div_ok_21:
    div t3, t5, t3
    add t2, t2, t3
    add t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 20(s0)
    mv a0, t0
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t1, 36(s0)
    mv t0, a0
    sub t0, t1, t0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    add t1, t1, t2
    add t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    mul t0, t0, t2
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    mul t1, t2, zero
    lw t2, 20(s0)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t2, t2, t6
    mul t1, t1, t2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    mv t2, t3
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    addi t5, t5, 4
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_22
    j div_zero
div_ok_22:
    div t3, t3, t6
    add t2, t2, t3
    bne t2, zero, div_ok_23
    j div_zero
div_ok_23:
    div t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 20(s0)
    bne t0, zero, div_ok_24
    j div_zero
div_ok_24:
    div t0, t1, t0
    lw t1, 20(s0)
    bne t1, zero, div_ok_25
    j div_zero
div_ok_25:
    div t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t5, 0(t2)
    sw t5, 48(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_26
    j div_zero
div_ok_26:
    div t2, t3, t6
    mul t1, t1, t2
    mul t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    add t1, t2, t1
    lw t2, 20(s0)
    sub t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_27
    j div_zero
div_ok_27:
    div t2, zero, t2
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_28
    j div_zero
div_ok_28:
    div t3, t3, t6
    bne t3, zero, div_ok_29
    j div_zero
div_ok_29:
    div t2, t2, t3
    mul t1, t1, t2
    mul t0, t0, t1
    lw t1, 20(s0)
    bne t1, zero, div_ok_30
    j div_zero
div_ok_30:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t1, t1, -2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    bne t3, zero, div_ok_31
    j div_zero
div_ok_31:
    div t2, t2, t3
    mul t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    add t0, t0, t1
    addi t0, t0, -1024
    bne t0, zero, div_ok_32
    j div_zero
div_ok_32:
    div t0, zero, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    sub t0, t0, t1
    lw t1, 16(s0)
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_33
    j div_zero
div_ok_33:
    div t1, t1, t2
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t2, t2, t6
    add t1, t1, t2
    bne t1, zero, div_ok_34
    j div_zero
div_ok_34:
    div t0, t0, t1
    lw t1, 20(s0)
    addi t1, t1, -2
    li t5, 2
    sub t1, t5, t1
    bne t1, zero, div_ok_35
    j div_zero
div_ok_35:
    div t1, zero, t1
    mul t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t2, 40(s0)
    mv t1, a0
    add t1, t2, t1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    slli t2, t3, 11
    bne t2, zero, div_ok_36
    j div_zero
div_ok_36:
    div t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_37
    j div_zero
div_ok_37:
    div t2, zero, t2
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t2, t2, t6
    add t1, t1, t2
    lw t2, 20(s0)
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    add t2, t2, t3
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 52(s0)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    bne t6, zero, div_ok_38
    j div_zero
div_ok_38:
    div t3, t5, t6
    lw t5, 48(s0)
    add t3, t5, t3
    bne t3, zero, div_ok_39
    j div_zero
div_ok_39:
    div t2, t2, t3
    add t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    li t6, 2048
    add t0, t0, t6
    li t5, 4096
    sub t0, t5, t0
    lw t1, 20(s0)
    lw t2, 20(s0)
    mul t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    li t6, 2
    div t2, t2, t6
    bne t2, zero, div_ok_40
    j div_zero
div_ok_40:
    div t1, t1, t2
    bne t1, zero, div_ok_41
    j div_zero
div_ok_41:
    div t0, t0, t1
    lw t1, 20(s0)
    li t6, 2
    div t1, t1, t6
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    li t5, 2048
    bne t2, zero, div_ok_42
    j div_zero
div_ok_42:
    div t2, t5, t2
    bne t2, zero, div_ok_43
    j div_zero
div_ok_43:
    div t1, t1, t2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t5, 0(t2)
    sw t5, 48(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_44
    j div_zero
div_ok_44:
    div t2, t3, t6
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 48(s0)
    bne t3, zero, div_ok_45
    j div_zero
div_ok_45:
    div t3, t5, t3
    mul t2, t2, t3
    mul t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    mul t0, t0, t2
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    add t0, t0, t1
    lw t1, 16(s0)
    li t6, 2
    div t1, t1, t6
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    li t6, 2
    div t2, t2, t6
    sub t1, t1, t2
    sub t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    li t5, 2048
    sub t1, t5, t1
    lw t2, 20(s0)
    add t1, t1, t2
    lw t2, 16(s0)
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    sub t2, t2, t3
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t3, t3, t6
    mul t2, t2, t3
    sub t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    addi t0, s0, 24
    addi t0, t0, 4
    lw t2, 0(t0)
    mul t0, t1, t2
    lw t1, 16(s0)
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    mul t1, t1, t2
    add t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    li t6, 2048
    div t1, t2, t6
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    mul t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    mv a0, t0
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t1, 36(s0)
    mv t0, a0
    add t0, t1, t0
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    bne t2, zero, div_ok_46
    j div_zero
div_ok_46:
    div t1, t1, t2
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    slli t1, t1, 1
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    add t0, t0, t2
    lw t1, 20(s0)
    lw t2, 20(s0)
    add t1, t1, t2
    sub t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    mul t2, t2, t3
    mul t1, t1, t2
    add t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    mul t1, t2, zero
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    add t2, t2, t3
    mul t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_47
    j div_zero
div_ok_47:
    div t1, t1, t2
    sub t0, t0, t1
    lw t1, 16(s0)
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    mul t1, t1, t2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    li t5, 2
    bne t3, zero, div_ok_48
    j div_zero
div_ok_48:
    div t2, t5, t3
    mul t1, t1, t2
    lw t2, 16(s0)
    mul t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    slli t2, t2, 11
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    sub t3, zero, t3
    mul t2, t2, t3
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    addi t3, t3, -2
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t5, 16(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_49
    j div_zero
div_ok_49:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_50
    j div_zero
div_ok_50:
    div t3, t3, t6
    sub t2, t2, t3
    bne t2, zero, div_ok_51
    j div_zero
div_ok_51:
    div t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    add t0, t0, t2
    slli t0, t0, 11
    lw t1, 16(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    mul t1, t1, t3
    lw t2, 16(s0)
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    add t2, t2, t3
    add t1, t1, t2
    sub t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    li t6, 2048
    add t2, t2, t6
    sub t1, t1, t2
    li t6, 4096
    add t1, t1, t6
    sub t0, t0, t1
    lw t1, 16(s0)
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    lw t1, 20(s0)
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    bne t1, zero, div_ok_52
    j div_zero
div_ok_52:
    div t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    slli t1, t2, 11
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    addi t0, t1, 2
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    slli t1, t1, 1
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 4194304
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 2048
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    slli t0, t1, 11
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_53
    j div_zero
div_ok_53:
    div t0, zero, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t2, 40(s0)
    mv t1, a0
    lw t3, 20(s0)
    add t1, t1, t3
    mul t1, t2, t1
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    li t5, 2048
    sub t1, t5, t1
    add t0, t0, t1
    lw t1, 16(s0)
    lw t2, 20(s0)
    sub t2, zero, t2
    mul t1, t1, t2
    bne t1, zero, div_ok_54
    j div_zero
div_ok_54:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mul t0, t0, zero
    lw t1, 20(s0)
    lw t2, 20(s0)
    bne t2, zero, div_ok_55
    j div_zero
div_ok_55:
    div t1, t1, t2
    add t0, t0, t1
    lw t1, 16(s0)
    bne t1, zero, div_ok_56
    j div_zero
div_ok_56:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    bne t0, zero, div_ok_57
    j div_zero
div_ok_57:
    div t0, t1, t0
    lw t1, 20(s0)
    lw t2, 20(s0)
    bne t2, zero, div_ok_58
    j div_zero
div_ok_58:
    div t1, t1, t2
    mul t0, t0, t1
    lw t1, 16(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    sub t1, t1, t3
    lw t2, 20(s0)
    lw t3, 16(s0)
    bne t3, zero, div_ok_59
    j div_zero
div_ok_59:
    div t2, t2, t3
    sub t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mul t0, t0, zero
    addi t0, t0, -2
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, t2, 2
    addi t1, t1, 1024
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    bne t3, zero, div_ok_60
    j div_zero
div_ok_60:
    div t0, t0, t3
    bne t0, zero, div_ok_61
    j div_zero
div_ok_61:
    div t0, t1, t0
    lw t1, 16(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    add t1, t1, t3
    lw t2, 20(s0)
    li t6, 2048
    add t2, t2, t6
    add t1, t1, t2
    add t0, t0, t1
    lw t1, 20(s0)
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    mul t1, t1, t2
    lw t2, 20(s0)
    bne t2, zero, div_ok_62
    j div_zero
div_ok_62:
    div t1, t1, t2
    li t6, 2
    div t1, t1, t6
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 2048
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    slli t0, t0, 11
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_63
    j div_zero
div_ok_63:
    div t1, t1, t2
    bne t1, zero, div_ok_64
    j div_zero
div_ok_64:
    div t0, t0, t1
    lw t1, 16(s0)
    slli t1, t1, 11
    lw t2, 20(s0)
    li t5, 2
    sub t2, t5, t2
    mul t1, t1, t2
    bne t1, zero, div_ok_65
    j div_zero
div_ok_65:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    mv a0, t0
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t1, 36(s0)
    mv t0, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    add t0, t0, t3
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    mul t0, t0, t2
    mul t0, t1, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    bne t1, zero, div_ok_66
    j div_zero
div_ok_66:
    div t1, t2, t1
    lw t2, 20(s0)
    mul t1, t1, t2
    lw t2, 16(s0)
    lw t3, 20(s0)
    sub t2, t2, t3
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    add t2, t2, t3
    bne t2, zero, div_ok_67
    j div_zero
div_ok_67:
    div t1, t1, t2
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    li t6, 2048
    add t2, t2, t6
    add t1, t1, t2
    lw t2, 20(s0)
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    add t2, t2, t3
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    slli t3, t3, 11
    mul t2, t2, t3
    add t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    mul t2, t2, t3
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    mul t3, t3, zero
    mul t2, t2, t3
    lw t3, 20(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t6, 48(s0)
    add t3, t3, t6
    mul t3, t3, zero
    add t2, t2, t3
    add t1, t1, t2
    bne t1, zero, div_ok_68
    j div_zero
div_ok_68:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mul t0, t1, zero
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    mul t1, t2, zero
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t5, 0(t2)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t2, t3, t6
    sub t1, t1, t2
    add t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 16(s0)
    bne t1, zero, div_ok_69
    j div_zero
div_ok_69:
    div t1, t2, t1
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_70
    j div_zero
div_ok_70:
    div t1, t1, t2
    lw t2, 16(s0)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t5, 48(s0)
    addi t3, t5, -2048
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    addi t5, t5, 4
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    add t3, t3, t6
    add t2, t2, t3
    sub t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    slli t0, t0, 1
    li t5, 4
    sub t0, t5, t0
    lw t1, 16(s0)
    slli t1, t1, 1
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    bne t3, zero, div_ok_71
    j div_zero
div_ok_71:
    div t2, t2, t3
    add t1, t1, t2
    bne t1, zero, div_ok_72
    j div_zero
div_ok_72:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    slli t0, t1, 1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    slli t1, t2, 1
    mul t0, t0, t1
    lw t1, 16(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    mul t1, t1, t3
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    addi t2, t3, -2
    bne t2, zero, div_ok_73
    j div_zero
div_ok_73:
    div t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    add t0, t0, t1
    slli t0, t0, 1
    lw t1, 16(s0)
    sub t1, zero, t1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    slli t2, t3, 1
    mul t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    bne t2, zero, div_ok_74
    j div_zero
div_ok_74:
    div t0, t0, t2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    mv a0, t0
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t1, 36(s0)
    mv t0, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    mul t0, t0, t3
    li t5, 2048
    bne t0, zero, div_ok_75
    j div_zero
div_ok_75:
    div t0, t5, t0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    addi t2, t3, -2
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t5, 48(s0)
    slli t3, t5, 11
    bne t3, zero, div_ok_76
    j div_zero
div_ok_76:
    div t2, t2, t3
    sub t0, t0, t2
    lw t2, 16(s0)
    addi t2, t2, 2
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t6, 48(s0)
    sub t3, t3, t6
    add t2, t2, t3
    lw t3, 20(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t3, t3, t6
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_77
    j div_zero
div_ok_77:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_78
    j div_zero
div_ok_78:
    div t3, t3, t6
    sub t2, t2, t3
    mul t0, t0, t2
    add t0, t1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    addi t0, t0, -2046
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t1, t1, zero
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    bne t3, zero, div_ok_79
    j div_zero
div_ok_79:
    div t1, t1, t3
    sub t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    bne t1, zero, div_ok_80
    j div_zero
div_ok_80:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    lw t1, 16(s0)
    bne t1, zero, div_ok_81
    j div_zero
div_ok_81:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    slli t0, t0, 1
    addi t0, t0, -1
    sub t0, zero, t0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mul t1, t1, t2
    slli t1, t1, 11
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    addi t0, s0, 24
    addi t0, t0, 4
    lw t2, 0(t0)
    lw t0, 16(s0)
    bne t0, zero, div_ok_82
    j div_zero
div_ok_82:
    div t0, t2, t0
    lw t2, 16(s0)
    bne t2, zero, div_ok_83
    j div_zero
div_ok_83:
    div t0, t0, t2
    add t0, t1, t0
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    add t1, t1, t2
    addi t1, t1, 2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    sub t2, t2, t3
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t3, t3, t6
    bne t3, zero, div_ok_84
    j div_zero
div_ok_84:
    div t2, t2, t3
    add t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    li t6, -2048
    mul t1, t1, t6
    lw t2, 16(s0)
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    bne t3, zero, div_ok_85
    j div_zero
div_ok_85:
    div t2, t2, t3
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    li t5, 2048
    lw t6, 48(s0)
    sub t3, t5, t6
    bne t3, zero, div_ok_86
    j div_zero
div_ok_86:
    div t2, t2, t3
    add t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    add t2, t2, t3
    li t5, 2
    sub t2, t5, t2
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    sub t3, zero, t3
    sub t2, t2, t3
    add t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    slli t0, t0, 11
    lw t1, 20(s0)
    addi t1, t1, -2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t2, t2, t6
    add t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 2048
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 11
    li t6, 2048
    add t0, t0, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mul t0, t0, zero
    lw t1, 20(s0)
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    add t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    li t6, 2050
    sub t0, t0, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    sub t0, t0, t1
    li t5, 2
    sub t0, t5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t3, 0(t1)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t5, 0(t1)
    sw t5, 48(s0)
    lw t6, 48(s0)
    add t1, t3, t6
    mul t1, t2, t1
    mul t0, t0, t1
    lw t1, 16(s0)
    mul t1, t1, zero
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    addi t2, t2, 2
    mul t1, t1, t2
    li t6, 16
    div t1, t1, t6
    mul t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    bne t3, zero, div_ok_87
    j div_zero
div_ok_87:
    div t1, t1, t3
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    sub t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    bne t2, zero, div_ok_88
    j div_zero
div_ok_88:
    div t0, t0, t2
    lw t1, 16(s0)
    li t5, 2
    sub t1, t5, t1
    bne t1, zero, div_ok_89
    j div_zero
div_ok_89:
    div t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    li t5, 2
    bne t1, zero, div_ok_90
    j div_zero
div_ok_90:
    div t1, t5, t1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t5, 0(t2)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t2, t3, t6
    mul t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    li t5, 2048
    sub t0, t5, t1
    lw t1, 20(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    mul t1, t1, t3
    bne t1, zero, div_ok_91
    j div_zero
div_ok_91:
    div t0, t0, t1
    lw t1, 16(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    add t1, t1, t3
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mul t2, t2, t3
    bne t2, zero, div_ok_92
    j div_zero
div_ok_92:
    div t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    mul t0, t1, t0
    lw t1, 16(s0)
    lw t2, 16(s0)
    mul t1, t1, t2
    bne t1, zero, div_ok_93
    j div_zero
div_ok_93:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    li t5, 2
    sub t0, t5, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    sub t1, zero, t1
    bne t1, zero, div_ok_94
    j div_zero
div_ok_94:
    div t0, t0, t1
    lw t1, 16(s0)
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    addi t1, t1, -1024
    mul t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    sub t1, t2, t1
    lw t2, 20(s0)
    sub t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    li t6, 2048
    add t2, t2, t6
    addi t2, t2, -2048
    sub t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    lw t2, 16(s0)
    bne t2, zero, div_ok_95
    j div_zero
div_ok_95:
    div t1, t1, t2
    mul t1, t1, zero
    addi t1, t1, 1
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    add t0, t0, t1
    addi t0, t0, -2048
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2048
    bne t0, zero, div_ok_96
    j div_zero
div_ok_96:
    div t0, t5, t0
    lw t1, 16(s0)
    add t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    slli t1, t1, 1
    lw t2, 16(s0)
    li t6, 2048
    div t2, t2, t6
    mul t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mul t0, t0, zero
    lw t1, 20(s0)
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    add t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t1, t1, zero
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    li t5, 2048
    sub t2, t5, t3
    bne t2, zero, div_ok_97
    j div_zero
div_ok_97:
    div t1, t1, t2
    add t0, t0, t1
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    mul t1, t1, t2
    sub t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 20(s0)
    sub t1, t2, t1
    mul t1, t1, zero
    add t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    li t5, 2
    sub t2, t5, t2
    mul t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    mul t2, t2, t3
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t3, 20(s0)
    lw t5, 48(s0)
    add t3, t5, t3
    bne t3, zero, div_ok_98
    j div_zero
div_ok_98:
    div t2, t2, t3
    bne t2, zero, div_ok_99
    j div_zero
div_ok_99:
    div t1, t1, t2
    mul t0, t0, t1
    lw t1, 16(s0)
    lw t2, 20(s0)
    add t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    lw t2, 16(s0)
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    mul t3, t3, zero
    add t2, t2, t3
    mul t1, t1, t2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    addi t2, t2, -2
    lw t3, 20(s0)
    li t6, 2048
    add t3, t3, t6
    bne t3, zero, div_ok_100
    j div_zero
div_ok_100:
    div t2, t2, t3
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t3, 16(s0)
    lw t5, 48(s0)
    mul t3, t5, t3
    li t5, 1024
    sub t3, t5, t3
    add t2, t2, t3
    mul t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    lw t2, 20(s0)
    mul t0, t0, t2
    add t0, t1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 16(s0)
    sub t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    mul t1, t1, t3
    mul t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t3, 0(t1)
    bne t3, zero, div_ok_101
    j div_zero
div_ok_101:
    div t1, t2, t3
    lw t2, 16(s0)
    slli t2, t2, 11
    add t1, t1, t2
    add t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    lw t1, 16(s0)
    lw t3, 16(s0)
    add t1, t1, t3
    mul t1, t2, t1
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 20(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    add t2, t2, t3
    lw t3, 20(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t6, 48(s0)
    mul t3, t3, t6
    add t2, t2, t3
    bne t2, zero, div_ok_102
    j div_zero
div_ok_102:
    div t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t1, t1, 2
    addi t1, t1, -2
    add t0, t0, t1
    lw t1, 16(s0)
    li t6, 2048
    add t1, t1, t6
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    mul t2, t2, t3
    add t1, t1, t2
    bne t1, zero, div_ok_103
    j div_zero
div_ok_103:
    div t1, zero, t1
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, zero, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    sub t0, t0, t1
    li t5, 4096
    sub t0, t5, t0
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    lw t2, 20(s0)
    slli t2, t2, 1
    bne t2, zero, div_ok_104
    j div_zero
div_ok_104:
    div t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    bne t1, zero, div_ok_105
    j div_zero
div_ok_105:
    div t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t1, t1, -2048
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    sub t1, t1, t3
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mul t2, t2, t6
    mul t1, t1, t2
    lw t2, 20(s0)
    slli t2, t2, 1
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    li t5, 2048
    sub t3, t5, t3
    bne t3, zero, div_ok_106
    j div_zero
div_ok_106:
    div t2, t2, t3
    mul t1, t1, t2
    sub t0, t0, t1
    li t5, 2
    sub t0, t5, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    lw t2, 20(s0)
    slli t2, t2, 11
    bne t2, zero, div_ok_107
    j div_zero
div_ok_107:
    div t1, t1, t2
    sub t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    lw t3, 20(s0)
    sub t2, t2, t3
    lw t3, 20(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    addi t5, t5, 4
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t6, 52(s0)
    sub t3, t3, t6
    add t2, t2, t3
    sub t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    mv t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    li t5, 2
    bne t2, zero, div_ok_108
    j div_zero
div_ok_108:
    div t1, t5, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    slli t0, t0, 11
    lw t1, 20(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    add t1, t1, t3
    mul t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    sub t1, t1, t3
    lw t2, 16(s0)
    lw t3, 16(s0)
    sub t2, t2, t3
    add t1, t1, t2
    sub t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    bne t2, zero, div_ok_109
    j div_zero
div_ok_109:
    div t1, t1, t2
    li t5, 2048
    sub t1, t5, t1
    sub t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 20(s0)
    add t1, t1, t2
    lw t2, 16(s0)
    add t1, t1, t2
    lw t2, 20(s0)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t5, 0(t3)
    sw t5, 48(s0)
    lw t6, 48(s0)
    sub t2, t2, t6
    lw t3, 20(s0)
    mul t2, t2, t3
    add t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    lw t3, 16(s0)
    mul t2, t2, t3
    lw t3, 16(s0)
    mv a0, t3
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    mv t3, a0
    sub t2, t2, t3
    li t6, 2048
    add t2, t2, t6
    add t1, t1, t2
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    add t0, t0, t1
    slli t0, t0, 1
    lw t1, 20(s0)
    slli t1, t1, 1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    bne t3, zero, div_ok_110
    j div_zero
div_ok_110:
    div t1, t1, t3
    bne t1, zero, div_ok_111
    j div_zero
div_ok_111:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    add t0, t0, t1
    addi t0, t0, 2
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    bne t2, zero, div_ok_112
    j div_zero
div_ok_112:
    div t0, t0, t2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t0, t0, t1
    lw t1, 20(s0)
    addi t1, t1, 2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    li t6, 2048
    add t2, t3, t6
    bne t2, zero, div_ok_113
    j div_zero
div_ok_113:
    div t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 2
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    add t1, t1, t3
    lw t2, 16(s0)
    add t1, t1, t2
    sub t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t3, 0(t2)
    sub t1, t1, t3
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_114
    j div_zero
div_ok_114:
    div t1, t1, t2
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    addi t2, t2, 2
    lw t3, 20(s0)
    addi t3, t3, -2048
    add t2, t2, t3
    lw t3, 20(s0)
    addi t3, t3, -2048
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw t6, 52(s0)
    mv a0, t6
    sw t0, 32(s0)
    sw t1, 36(s0)
    sw t2, 40(s0)
    sw t3, 44(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    lw t2, 40(s0)
    lw t3, 44(s0)
    sw a0, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    add t3, t3, t6
    sub t2, t2, t3
    sub t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, -2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, 2048
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    bne t1, zero, div_ok_115
    j div_zero
div_ok_115:
    div t0, t0, t1
    lw t1, 20(s0)
    mul t0, t0, t1
    lw t1, 20(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    addi t1, t1, 2
    lw t2, 16(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    sub t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    lw t0, 16(s0)
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    bne t2, zero, div_ok_116
    j div_zero
div_ok_116:
    div t0, t0, t2
    bne t0, zero, div_ok_117
    j div_zero
div_ok_117:
    div t0, zero, t0
    add t0, t1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t1, 0(t0)
    li t5, 2
    bne t1, zero, div_ok_118
    j div_zero
div_ok_118:
    div t0, t5, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    bne t1, zero, div_ok_119
    j div_zero
div_ok_119:
    div t0, t0, t1
    lw t1, 16(s0)
    addi t1, t1, 2
    bne t1, zero, div_ok_120
    j div_zero
div_ok_120:
    div t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t2, 0(t1)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t3, 0(t1)
    mul t1, t2, t3
    lw t2, 20(s0)
    mv a0, t2
    sw t0, 32(s0)
    sw t1, 36(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    lw t1, 36(s0)
    mv t2, a0
    add t1, t1, t2
    bne t1, zero, div_ok_121
    j div_zero
div_ok_121:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 20(s0)
    mul t1, t1, zero
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_DOUBLE
    mv t0, a0
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    sub t0, t0, t1
    lw t1, 16(s0)
    mv a0, t1
    sw t0, 32(s0)
    mv t5, s0
    jal ra, P1_DOUBLE
    lw t0, 32(s0)
    mv t1, a0
    li t6, 2048
    div t1, t1, t6
    mul t0, t0, t1
    li t6, 2050
    sub t0, t0, t6
    lw t1, 20(s0)
    mul t1, t1, zero
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    addi t0, t0, -2048
    addi t0, t0, -2048
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
div_zero:
    la a0, msg_div
    li a7, 4
    ecall
    li a7, 10
    ecall
.data
msg_div: .asciz "Runtime error: Divide by zero!\n"
