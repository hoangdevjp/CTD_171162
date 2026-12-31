.text
.globl main
main:
    # STRESS: frame 32 bytes
    # X -> s2
    # Y -> s1
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li s2, 7
    li s1, -3
    addi t0, s0, 24
    addi t0, t0, 4
    li t5, 5
    sw t5, 0(t0)
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s1, t0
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
    lw t0, 0(t0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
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
    lw t0, 0(t0)
    slli t0, t0, 11
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_0
    j div_zero
div_ok_0:
    div t0, t0, t1
    li t6, 2048
    add t0, t0, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    bne s2, zero, div_ok_1
    j div_zero
div_ok_1:
    div t0, t5, s2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    sub t0, s1, s1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne t0, zero, div_ok_2
    j div_zero
div_ok_2:
    div s3, s2, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s1, zero, div_ok_3
    j div_zero
div_ok_3:
    div t0, t0, s1
    add s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s4, s4, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s5, t0
    add t0, s4, t0
    bne t0, zero, div_ok_4
    j div_zero
div_ok_4:
    div s3, s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, -2048
    slli t1, s2, 1
    bne t1, zero, div_ok_5
    j div_zero
div_ok_5:
    div s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s2
    sub t1, s2, s2
    mul t0, t0, t1
    mul t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t6, 2048
    add t0, s2, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    bne s2, zero, div_ok_6
    j div_zero
div_ok_6:
    div s3, s1, s2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s2
    sub s3, s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi s4, t0, -2048
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    mul t0, s4, t0
    bne t0, zero, div_ok_7
    j div_zero
div_ok_7:
    div t0, s3, t0
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s3, t0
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
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_9
    j div_zero
div_ok_9:
    div t0, s3, t0
    mul t1, s2, zero
    sub t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    add t2, t2, s2
    add t1, t1, t2
    bne t1, zero, div_ok_10
    j div_zero
div_ok_10:
    div t0, t0, t1
    mv t1, s1
    mv t2, s2
    mul t1, t1, t2
    mul t1, t1, s2
    bne t1, zero, div_ok_11
    j div_zero
div_ok_11:
    div s3, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi t0, t0, -2
    mul t1, s2, zero
    mv t2, s2
    mul t1, t1, t2
    mul s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_12
    j div_zero
div_ok_12:
    div s5, zero, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s1
    sub t0, s5, t0
    li t6, 2048
    add t1, s1, t6
    li t6, 2048
    div t1, t1, t6
    sub t0, t0, t1
    add t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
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
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add t0, t0, t1
    li t5, 2
    sub s3, t5, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw s4, 0(t0)
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_13
    j div_zero
div_ok_13:
    div t0, s4, t0
    li t6, 2048
    add t0, t0, t6
    sub t0, s3, t0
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
    lw t0, 0(t0)
    li t5, 2048
    sub t1, t5, s1
    bne t1, zero, div_ok_15
    j div_zero
div_ok_15:
    div s3, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s2, t0
    li t5, 2048
    sub t0, t5, t0
    add s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    bne s2, zero, div_ok_16
    j div_zero
div_ok_16:
    div t1, s1, s2
    mul s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2
    bne t0, zero, div_ok_17
    j div_zero
div_ok_17:
    div s5, t5, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s6, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s6, t0
    mul t0, s5, t0
    add t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    slli t1, t1, 1
    add t0, t0, t1
    mul t0, t0, zero
    mv s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    slli s4, t0, 11
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s1, zero, div_ok_18
    j div_zero
div_ok_18:
    div t0, t0, s1
    bne t0, zero, div_ok_19
    j div_zero
div_ok_19:
    div s4, s4, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_20
    j div_zero
div_ok_20:
    div s4, s4, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s1
    li t5, 2
    bne t0, zero, div_ok_21
    j div_zero
div_ok_21:
    div t0, t5, t0
    add t0, s5, t0
    add t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw s3, 0(t0)
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s4, t0
    add t0, s3, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul s3, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul t1, t0, zero
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    sub t0, s1, t0
    mul s4, t1, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mv s5, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_22
    j div_zero
div_ok_22:
    div t0, t0, t1
    add t0, s5, t0
    bne t0, zero, div_ok_23
    j div_zero
div_ok_23:
    div t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne s1, zero, div_ok_24
    j div_zero
div_ok_24:
    div t0, t0, s1
    bne s1, zero, div_ok_25
    j div_zero
div_ok_25:
    div s3, t0, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    bne t2, zero, div_ok_26
    j div_zero
div_ok_26:
    div t1, t1, t2
    mul t0, t0, t1
    mul s3, s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    add t0, t0, s1
    sub s4, t0, s1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_27
    j div_zero
div_ok_27:
    div s5, zero, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s2, zero, div_ok_28
    j div_zero
div_ok_28:
    div t0, t0, s2
    bne t0, zero, div_ok_29
    j div_zero
div_ok_29:
    div t0, s5, t0
    mul t0, s4, t0
    mul t0, s3, t0
    bne s1, zero, div_ok_30
    j div_zero
div_ok_30:
    div t0, t0, s1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi s3, t0, -2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_31
    j div_zero
div_ok_31:
    div t0, s4, t0
    mul t0, s3, t0
    add t0, s2, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s1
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
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s3, s1, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_33
    j div_zero
div_ok_33:
    div t0, s2, t0
    add s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t0, t0, t1
    add t0, s4, t0
    bne t0, zero, div_ok_34
    j div_zero
div_ok_34:
    div t0, s3, t0
    addi t1, s1, -2
    li t5, 2
    sub t1, t5, t1
    bne t1, zero, div_ok_35
    j div_zero
div_ok_35:
    div t1, zero, t1
    mul s3, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw s4, 0(t0)
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s4, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    slli t1, t1, 11
    bne t1, zero, div_ok_36
    j div_zero
div_ok_36:
    div s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_37
    j div_zero
div_ok_37:
    div t0, zero, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t0, t0, t1
    add s4, s4, t0
    mv s5, s1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t3, 0(t3)
    bne t3, zero, div_ok_38
    j div_zero
div_ok_38:
    div t2, t2, t3
    add t1, t1, t2
    bne t1, zero, div_ok_39
    j div_zero
div_ok_39:
    div t0, t0, t1
    add t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t6, 2048
    add t0, s2, t6
    li t5, 4096
    sub s3, t5, t0
    mul s4, s1, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t6, 2
    div t0, t0, t6
    bne t0, zero, div_ok_40
    j div_zero
div_ok_40:
    div t0, s4, t0
    bne t0, zero, div_ok_41
    j div_zero
div_ok_41:
    div s3, s3, t0
    li t6, 2
    div s4, s1, t6
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2048
    bne t0, zero, div_ok_42
    j div_zero
div_ok_42:
    div t0, t5, t0
    bne t0, zero, div_ok_43
    j div_zero
div_ok_43:
    div s4, s4, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_44
    j div_zero
div_ok_44:
    div s5, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw s6, 0(t0)
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_45
    j div_zero
div_ok_45:
    div t0, s6, t0
    mul t0, s5, t0
    mul t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul s3, s1, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add s3, s3, t0
    li t6, 2
    div s4, s2, t6
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t6, 2
    div t0, t0, t6
    sub t0, s4, t0
    sub s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2048
    sub t0, t5, t0
    add s4, t0, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s5, s2, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s1
    mul t0, s5, t0
    sub t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul s3, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s2, t0
    add s3, s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    li t6, 2048
    div s4, t0, t6
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw s3, 0(t0)
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add s3, s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s1, zero, div_ok_46
    j div_zero
div_ok_46:
    div t0, t0, s1
    add s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add t0, t0, t1
    add t1, s1, s1
    sub s3, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mv s4, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s5, t0
    mul t0, s4, t0
    add s3, s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul s4, t0, zero
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s2
    mul s4, s4, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_47
    j div_zero
div_ok_47:
    div t0, s4, t0
    sub s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s2, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    li t5, 2
    bne t1, zero, div_ok_48
    j div_zero
div_ok_48:
    div t1, t5, t1
    mul t0, t0, t1
    mul s4, t0, s2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    slli s5, t0, 11
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, zero, t0
    mul s5, s5, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi s6, t0, -2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s2, zero, div_ok_49
    j div_zero
div_ok_49:
    div t0, t0, s2
    bne t0, zero, div_ok_50
    j div_zero
div_ok_50:
    div t0, s6, t0
    sub t0, s5, t0
    bne t0, zero, div_ok_51
    j div_zero
div_ok_51:
    div t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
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
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    add t0, s2, t0
    slli s3, t0, 11
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul s4, s2, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s2, t0
    add t0, s4, t0
    sub s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t6, 2048
    add t1, s2, t6
    sub t0, t0, t1
    li t6, 4096
    add t0, t0, t6
    sub t0, s3, t0
    sub t0, t0, s2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    sub t0, s2, s1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_52
    j div_zero
div_ok_52:
    div t0, s3, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    slli t1, t1, 11
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi s3, t0, 2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    sub t0, s3, t0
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
    lw t0, 0(t0)
    slli t0, t0, 11
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_53
    j div_zero
div_ok_53:
    div t0, zero, t0
    mv s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw s4, 0(t0)
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s1
    mul t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2048
    sub t0, t5, t0
    add t0, s1, t0
    mv t1, s2
    sub t2, zero, s1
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
    mul t0, s1, zero
    bne s1, zero, div_ok_55
    j div_zero
div_ok_55:
    div t1, s1, s1
    add t0, t0, t1
    bne s2, zero, div_ok_56
    j div_zero
div_ok_56:
    div t0, t0, s2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne s2, zero, div_ok_57
    j div_zero
div_ok_57:
    div t0, t0, s2
    bne s1, zero, div_ok_58
    j div_zero
div_ok_58:
    div t1, s1, s1
    mul t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t1, s2, t1
    bne s2, zero, div_ok_59
    j div_zero
div_ok_59:
    div t2, s1, s2
    sub t1, t1, t2
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mul t0, s1, zero
    addi t0, t0, -2
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t1, t1, 2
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
    lw t0, 0(t0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_60
    j div_zero
div_ok_60:
    div t1, s2, t1
    bne t1, zero, div_ok_61
    j div_zero
div_ok_61:
    div t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add t1, s2, t1
    li t6, 2048
    add t2, s1, t6
    add t1, t1, t2
    add s3, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s1, t0
    bne s1, zero, div_ok_62
    j div_zero
div_ok_62:
    div t0, t0, s1
    li t6, 2
    div t0, t0, t6
    mul t0, s3, t0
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
    slli s3, s2, 11
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_63
    j div_zero
div_ok_63:
    div t0, s4, t0
    bne t0, zero, div_ok_64
    j div_zero
div_ok_64:
    div t0, s3, t0
    slli t1, s2, 11
    li t5, 2
    sub t2, t5, s1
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
    mv a0, s1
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
    lw s3, 0(t0)
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s4, t0
    mul s3, s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne s1, zero, div_ok_66
    j div_zero
div_ok_66:
    div t0, t0, s1
    mv t1, s1
    mul s4, t0, t1
    sub s5, s2, s1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s5, t0
    bne t0, zero, div_ok_67
    j div_zero
div_ok_67:
    div t0, s4, t0
    add s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t6, 2048
    add t1, s2, t6
    add s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add s5, s1, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 11
    mul t0, s5, t0
    add s4, s4, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul s5, t0, s2
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    mul s5, s5, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s1, t0
    mul t0, t0, zero
    add t0, s5, t0
    add t0, s4, t0
    bne t0, zero, div_ok_68
    j div_zero
div_ok_68:
    div t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul t0, t0, zero
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t1, t1, zero
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t3, 0(t3)
    mul t2, t2, t3
    sub t1, t1, t2
    add t0, t0, t1
    mv s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne s2, zero, div_ok_69
    j div_zero
div_ok_69:
    div s4, t0, s2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_70
    j div_zero
div_ok_70:
    div t0, s4, t0
    mv s4, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi s5, t0, -2048
    addi t0, s0, 24
    addi t0, t0, 4
    lw s6, 0(t0)
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s6, t0
    add t0, s5, t0
    add t0, s2, t0
    sub t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    slli t0, s1, 1
    li t5, 4
    sub s3, t5, t0
    slli s4, s2, 1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_71
    j div_zero
div_ok_71:
    div t0, s5, t0
    add t0, s4, t0
    bne t0, zero, div_ok_72
    j div_zero
div_ok_72:
    div t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    slli t0, t0, 1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    slli t1, t1, 1
    mul t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t1, s2, t1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    addi t2, t2, -2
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
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s3, t0
    slli t0, t0, 1
    sub t1, zero, s2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    slli t2, t2, 1
    mul t1, t1, t2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv t0, s1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne t0, zero, div_ok_74
    j div_zero
div_ok_74:
    div t0, s1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw s3, 0(t0)
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t0, t0, t1
    li t5, 2048
    bne t0, zero, div_ok_75
    j div_zero
div_ok_75:
    div t0, t5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t1, t1, -2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    slli t2, t2, 11
    bne t2, zero, div_ok_76
    j div_zero
div_ok_76:
    div t1, t1, t2
    sub s4, t0, t1
    addi s5, s2, 2
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s6, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s6, t0
    add t0, s5, t0
    sub t1, s1, s2
    bne s1, zero, div_ok_77
    j div_zero
div_ok_77:
    div t2, s2, s1
    bne t2, zero, div_ok_78
    j div_zero
div_ok_78:
    div t1, t1, t2
    sub t0, t0, t1
    mul t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    addi s3, t0, -2046
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_79
    j div_zero
div_ok_79:
    div t0, t0, t1
    sub s3, s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_80
    j div_zero
div_ok_80:
    div t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    bne s2, zero, div_ok_81
    j div_zero
div_ok_81:
    div t0, t0, s2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    slli t0, s2, 1
    addi t0, t0, -1
    sub s3, zero, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s1
    slli t0, t0, 11
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne s2, zero, div_ok_82
    j div_zero
div_ok_82:
    div t1, t1, s2
    bne s2, zero, div_ok_83
    j div_zero
div_ok_83:
    div t1, t1, s2
    add s3, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s4, t0
    addi s4, t0, 2
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s5, s5, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s1
    bne t0, zero, div_ok_84
    j div_zero
div_ok_84:
    div t0, s5, t0
    add t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s3, a0
    mv t0, s1
    li t6, -2048
    mul s4, t0, t6
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_85
    j div_zero
div_ok_85:
    div t0, s2, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    li t5, 2048
    sub t1, t5, t1
    bne t1, zero, div_ok_86
    j div_zero
div_ok_86:
    div t0, t0, t1
    add s4, s4, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s5, t0
    li t5, 2
    sub s5, t5, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, zero, t0
    sub t0, s5, t0
    add t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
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
    slli t0, s1, 11
    addi t1, s1, -2
    mul t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add s3, s1, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t1, s2, t1
    add t0, t0, t1
    add t0, s3, t0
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
    mv a0, s1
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
    mul s3, s1, zero
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s1, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t6, 2050
    sub t0, s1, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    sub t0, s1, s1
    li t5, 2
    sub t0, t5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    addi t3, s0, 24
    addi t3, t3, 4
    lw t3, 0(t3)
    add t2, t2, t3
    mul t1, t1, t2
    mul s3, t0, t1
    mul s4, s2, zero
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, 2
    mul t0, s4, t0
    li t6, 16
    div t0, t0, t6
    mul s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_87
    j div_zero
div_ok_87:
    div t0, t0, t1
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s3, s1, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    bne t0, zero, div_ok_88
    j div_zero
div_ok_88:
    div t0, s2, t0
    li t5, 2
    sub t1, t5, s2
    bne t1, zero, div_ok_89
    j div_zero
div_ok_89:
    div s3, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2
    bne t0, zero, div_ok_90
    j div_zero
div_ok_90:
    div t0, t5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    mul t1, t1, t2
    mul t0, t0, t1
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    li t5, 2048
    sub t0, t5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t1, s1, t1
    bne t1, zero, div_ok_91
    j div_zero
div_ok_91:
    div s3, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    add s4, s2, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s1
    bne t0, zero, div_ok_92
    j div_zero
div_ok_92:
    div t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul t0, t0, s2
    mul t1, s2, s2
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
    lw t0, 0(t0)
    li t5, 2
    sub s3, t5, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, zero, t0
    bne t0, zero, div_ok_94
    j div_zero
div_ok_94:
    div s3, s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s2, t0
    addi t0, t0, -1024
    mul s3, s3, t0
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    sub t0, t0, s1
    sub s4, t0, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t6, 2048
    add t0, t0, t6
    addi t0, t0, -2048
    sub t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s2, zero, div_ok_95
    j div_zero
div_ok_95:
    div t1, s1, s2
    mul t1, t1, zero
    addi t1, t1, 1
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s2
    addi t0, t0, -2048
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2048
    bne t0, zero, div_ok_96
    j div_zero
div_ok_96:
    div t0, t5, t0
    add s3, t0, s2
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    slli t0, t0, 1
    li t6, 2048
    div t1, s2, t6
    mul t0, t0, t1
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mul s3, s1, zero
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s1, t0
    add s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    li t5, 2048
    sub t1, t5, t1
    bne t1, zero, div_ok_97
    j div_zero
div_ok_97:
    div t0, t0, t1
    add t0, s3, t0
    mul t0, t0, zero
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv s3, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s4, t0
    sub t0, s3, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t1, t1, s1
    mul t1, t1, zero
    add s3, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2
    sub t1, t5, s1
    mul s4, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s5, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add t1, t1, s1
    bne t1, zero, div_ok_98
    j div_zero
div_ok_98:
    div t0, t0, t1
    bne t0, zero, div_ok_99
    j div_zero
div_ok_99:
    div t0, s4, t0
    mul s3, s3, t0
    add s4, s2, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s4, s4, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, zero
    add t0, s2, t0
    mul s4, s4, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, -2
    li t6, 2048
    add t1, s1, t6
    bne t1, zero, div_ok_100
    j div_zero
div_ok_100:
    div t0, t0, t1
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t1, t1, s2
    li t5, 1024
    sub t1, t5, t1
    add t0, t0, t1
    mul t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mul t1, s2, s1
    add t0, t0, t1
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
    sub s3, s1, s2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t0, t0, t1
    mul t0, s3, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    bne t2, zero, div_ok_101
    j div_zero
div_ok_101:
    div t1, t1, t2
    slli t2, s2, 11
    add t1, t1, t2
    add s3, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    add t1, s2, s2
    mul s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add s5, s5, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s1, t0
    add t0, s5, t0
    bne t0, zero, div_ok_102
    j div_zero
div_ok_102:
    div t0, s4, t0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul s3, t0, zero
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul s3, s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, 2
    addi t0, t0, -2
    add s3, s3, t0
    li t6, 2048
    add s4, s2, t6
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s5, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s5, t0
    add t0, s4, t0
    bne t0, zero, div_ok_103
    j div_zero
div_ok_103:
    div t0, zero, t0
    sub t0, s3, t0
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
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, zero, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s2, t0
    li t5, 4096
    sub s3, t5, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s4, t0
    slli t1, s1, 1
    bne t1, zero, div_ok_104
    j div_zero
div_ok_104:
    div t0, t0, t1
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s2, zero, div_ok_105
    j div_zero
div_ok_105:
    div s3, t0, s2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, -2048
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub s3, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul t0, t0, t1
    mul s3, s3, t0
    slli s4, s1, 1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t5, 2048
    sub t0, t5, t0
    bne t0, zero, div_ok_106
    j div_zero
div_ok_106:
    div t0, s4, t0
    mul t0, s3, t0
    sub t0, s2, t0
    li t5, 2
    sub t0, t5, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mv t1, s2
    slli t2, s1, 11
    bne t2, zero, div_ok_107
    j div_zero
div_ok_107:
    div t1, t1, t2
    sub s3, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t1, s1, s1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    sub t2, s1, t2
    add t1, t1, t2
    sub t0, t0, t1
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    li t5, 2
    bne t0, zero, div_ok_108
    j div_zero
div_ok_108:
    div t0, t5, t0
    add t0, s2, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    slli t0, s2, 11
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add t1, s1, t1
    mul s3, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t0, t0, t1
    sub t1, s2, s2
    add t0, t0, t1
    sub s3, s3, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne s1, zero, div_ok_109
    j div_zero
div_ok_109:
    div t0, t0, s1
    li t5, 2048
    sub t0, t5, t0
    sub s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s1
    add t0, t0, s2
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub t1, s1, t1
    mul t1, t1, s1
    add s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul s5, t0, s2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s5, t0
    li t6, 2048
    add t0, t0, t6
    add t0, s4, t0
    sub t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, t0, s2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s1
    slli t0, t0, 1
    slli t1, s1, 1
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    bne t2, zero, div_ok_110
    j div_zero
div_ok_110:
    div t1, t1, t2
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
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, t0, s1
    addi s3, t0, 2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    bne t1, zero, div_ok_112
    j div_zero
div_ok_112:
    div t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul s3, s1, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s3, t0
    addi t1, s1, 2
    addi t2, s0, 24
    addi t2, t2, 4
    lw t2, 0(t2)
    li t6, 2048
    add t2, t2, t6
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
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s1, t0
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
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    add t1, s1, t1
    add t1, t1, s2
    sub s3, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s4, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s4, t0
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    sub s4, t0, t1
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_114
    j div_zero
div_ok_114:
    div s4, s4, t0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi t0, t0, 2
    addi t1, s1, -2048
    add s5, t0, t1
    addi s6, s1, -2048
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s7, a0
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t0, s7, t0
    add t0, s6, t0
    sub t0, s5, t0
    sub t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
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
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_115
    j div_zero
div_ok_115:
    div t0, s3, t0
    mul s3, t0, s1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    addi s4, t0, 2
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub t0, s4, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw s3, 0(t0)
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_116
    j div_zero
div_ok_116:
    div t0, s2, t0
    bne t0, zero, div_ok_117
    j div_zero
div_ok_117:
    div t0, zero, t0
    add t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    li t5, 2
    bne t0, zero, div_ok_118
    j div_zero
div_ok_118:
    div t0, t5, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    bne t0, zero, div_ok_119
    j div_zero
div_ok_119:
    div t0, s3, t0
    addi t1, s2, 2
    bne t1, zero, div_ok_120
    j div_zero
div_ok_120:
    div s3, t0, t1
    addi t0, s0, 24
    addi t0, t0, 4
    lw t0, 0(t0)
    addi t1, s0, 24
    addi t1, t1, 4
    lw t1, 0(t1)
    mul s4, t0, t1
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    add t0, s4, t0
    bne t0, zero, div_ok_121
    j div_zero
div_ok_121:
    div t0, s3, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv t0, s2
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    jal ra, P1_DOUBLE
    mv t0, a0
    mul t1, s1, zero
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    jal ra, P1_DOUBLE
    mv s3, a0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    sub s3, s3, t0
    mv a0, s2
    jal ra, P1_DOUBLE
    mv t0, a0
    li t6, 2048
    div t0, t0, t6
    mul t0, s3, t0
    li t6, 2050
    sub t0, t0, t6
    mv t1, s1
    mul t1, t1, zero
    sub t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, s1, -2048
    addi t0, t0, -2048
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_DOUBLE:
    # DOUBLE: frame 0 bytes
    # DOUBLE -> a0
    # N -> a0
    slli a0, a0, 1
    ret
div_zero:
    la a0, msg_div
    li a7, 4
    ecall
    li a7, 10
    ecall
.data
msg_div: .asciz "Runtime error: Divide by zero!\n"
