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
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 2
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    mul t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 0(s0)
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
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 16(s0)
    li t5, 3
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 32(s0)
    sw t5, 20(s0)
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 5
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    sw t5, 0(t6)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_0
    j div_zero
div_ok_0:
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
    lw t6, 32(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_1
    j div_zero
div_ok_1:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_2
    j div_zero
div_ok_2:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_3
    j div_zero
div_ok_3:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_4
    j div_zero
div_ok_4:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_5
    j div_zero
div_ok_5:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_6
    j div_zero
div_ok_6:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_7
    j div_zero
div_ok_7:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_8
    j div_zero
div_ok_8:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_9
    j div_zero
div_ok_9:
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 44(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_10
    j div_zero
div_ok_10:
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
    bne t6, zero, div_ok_11
    j div_zero
div_ok_11:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_12
    j div_zero
div_ok_12:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_13
    j div_zero
div_ok_13:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_14
    j div_zero
div_ok_14:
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
    bne t6, zero, div_ok_15
    j div_zero
div_ok_15:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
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
    bne t6, zero, div_ok_16
    j div_zero
div_ok_16:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_17
    j div_zero
div_ok_17:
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_18
    j div_zero
div_ok_18:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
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
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_19
    j div_zero
div_ok_19:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_20
    j div_zero
div_ok_20:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_21
    j div_zero
div_ok_21:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_22
    j div_zero
div_ok_22:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 44(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_23
    j div_zero
div_ok_23:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_24
    j div_zero
div_ok_24:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    bne t6, zero, div_ok_25
    j div_zero
div_ok_25:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_26
    j div_zero
div_ok_26:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_27
    j div_zero
div_ok_27:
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_28
    j div_zero
div_ok_28:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_29
    j div_zero
div_ok_29:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_30
    j div_zero
div_ok_30:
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
    bne t6, zero, div_ok_31
    j div_zero
div_ok_31:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_32
    j div_zero
div_ok_32:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_33
    j div_zero
div_ok_33:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_34
    j div_zero
div_ok_34:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_35
    j div_zero
div_ok_35:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_36
    j div_zero
div_ok_36:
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
    bne t6, zero, div_ok_37
    j div_zero
div_ok_37:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_38
    j div_zero
div_ok_38:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_39
    j div_zero
div_ok_39:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 44(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 56(s0)
    lw t5, 44(s0)
    lw t6, 56(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 56(s0)
    lw t5, 56(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 56(s0)
    lw t5, 52(s0)
    lw t6, 56(s0)
    bne t6, zero, div_ok_40
    j div_zero
div_ok_40:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_41
    j div_zero
div_ok_41:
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_42
    j div_zero
div_ok_42:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_43
    j div_zero
div_ok_43:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_44
    j div_zero
div_ok_44:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_45
    j div_zero
div_ok_45:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_46
    j div_zero
div_ok_46:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_47
    j div_zero
div_ok_47:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_48
    j div_zero
div_ok_48:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_49
    j div_zero
div_ok_49:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_50
    j div_zero
div_ok_50:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 2
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_51
    j div_zero
div_ok_51:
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_52
    j div_zero
div_ok_52:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_53
    j div_zero
div_ok_53:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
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
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_54
    j div_zero
div_ok_54:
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_55
    j div_zero
div_ok_55:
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
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 16(s0)
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    bne t6, zero, div_ok_56
    j div_zero
div_ok_56:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_57
    j div_zero
div_ok_57:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_58
    j div_zero
div_ok_58:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_59
    j div_zero
div_ok_59:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_60
    j div_zero
div_ok_60:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_61
    j div_zero
div_ok_61:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_62
    j div_zero
div_ok_62:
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
    bne t6, zero, div_ok_63
    j div_zero
div_ok_63:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    bne t6, zero, div_ok_64
    j div_zero
div_ok_64:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_65
    j div_zero
div_ok_65:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_66
    j div_zero
div_ok_66:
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
    lw t6, 32(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_67
    j div_zero
div_ok_67:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 32(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_68
    j div_zero
div_ok_68:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    bne t6, zero, div_ok_69
    j div_zero
div_ok_69:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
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
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_70
    j div_zero
div_ok_70:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_71
    j div_zero
div_ok_71:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_72
    j div_zero
div_ok_72:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_73
    j div_zero
div_ok_73:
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
    bne t6, zero, div_ok_74
    j div_zero
div_ok_74:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 32(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_75
    j div_zero
div_ok_75:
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
    lw t6, 44(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_76
    j div_zero
div_ok_76:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_77
    j div_zero
div_ok_77:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_78
    j div_zero
div_ok_78:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_79
    j div_zero
div_ok_79:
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
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_80
    j div_zero
div_ok_80:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_81
    j div_zero
div_ok_81:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 2
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_82
    j div_zero
div_ok_82:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_83
    j div_zero
div_ok_83:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 32(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_84
    j div_zero
div_ok_84:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    li t5, 2048
    sw t5, 44(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_85
    j div_zero
div_ok_85:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_86
    j div_zero
div_ok_86:
    div t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_87
    j div_zero
div_ok_87:
    div t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 0
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_88
    j div_zero
div_ok_88:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_89
    j div_zero
div_ok_89:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_90
    j div_zero
div_ok_90:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_91
    j div_zero
div_ok_91:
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
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 40(s0)
    lw t6, 32(s0)
    bne t6, zero, div_ok_92
    j div_zero
div_ok_92:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_93
    j div_zero
div_ok_93:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_94
    j div_zero
div_ok_94:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_95
    j div_zero
div_ok_95:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 44(s0)
    lw t6, 52(s0)
    sub t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_96
    j div_zero
div_ok_96:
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 20(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 36(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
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
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_97
    j div_zero
div_ok_97:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_98
    j div_zero
div_ok_98:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_99
    j div_zero
div_ok_99:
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
    bne t6, zero, div_ok_100
    j div_zero
div_ok_100:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_101
    j div_zero
div_ok_101:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_102
    j div_zero
div_ok_102:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_103
    j div_zero
div_ok_103:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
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
    bne t6, zero, div_ok_104
    j div_zero
div_ok_104:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_105
    j div_zero
div_ok_105:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_106
    j div_zero
div_ok_106:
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_107
    j div_zero
div_ok_107:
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
    bne t6, zero, div_ok_108
    j div_zero
div_ok_108:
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_109
    j div_zero
div_ok_109:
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
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_110
    j div_zero
div_ok_110:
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_111
    j div_zero
div_ok_111:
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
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
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_112
    j div_zero
div_ok_112:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_113
    j div_zero
div_ok_113:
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_114
    j div_zero
div_ok_114:
    div t5, t5, t6
    sw t5, 40(s0)
    li t5, 2048
    sw t5, 44(s0)
    li t5, 2
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_115
    j div_zero
div_ok_115:
    div t5, t5, t6
    sw t5, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_116
    j div_zero
div_ok_116:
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_117
    j div_zero
div_ok_117:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_118
    j div_zero
div_ok_118:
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
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 16(s0)
    sw t5, 48(s0)
    lw t6, 48(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_119
    j div_zero
div_ok_119:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    bne t6, zero, div_ok_120
    j div_zero
div_ok_120:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_121
    j div_zero
div_ok_121:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
    sub t5, t5, t6
    sw t5, 40(s0)
    lw t5, 16(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    li t5, 1
    sw t5, 48(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 44(s0)
    lw t6, 52(s0)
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
    lw t6, 52(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    sub t5, t5, t6
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    bne t6, zero, div_ok_122
    j div_zero
div_ok_122:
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_123
    j div_zero
div_ok_123:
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
    bne t6, zero, div_ok_124
    j div_zero
div_ok_124:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 48(s0)
    li t5, 4
    sw t5, 52(s0)
    lw t5, 48(s0)
    lw t6, 52(s0)
    mul t5, t5, t6
    sw t5, 48(s0)
    addi t5, s0, 24
    sw t5, 52(s0)
    lw t5, 52(s0)
    lw t6, 48(s0)
    add t5, t5, t6
    sw t5, 48(s0)
    lw t6, 48(s0)
    lw t5, 0(t6)
    sw t5, 52(s0)
    lw t5, 44(s0)
    lw t6, 52(s0)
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 0
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_125
    j div_zero
div_ok_125:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_126
    j div_zero
div_ok_126:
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
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 44(s0)
    li t5, 4
    sw t5, 48(s0)
    lw t5, 44(s0)
    lw t6, 48(s0)
    mul t5, t5, t6
    sw t5, 44(s0)
    addi t5, s0, 24
    sw t5, 48(s0)
    lw t5, 48(s0)
    lw t6, 44(s0)
    add t5, t5, t6
    sw t5, 44(s0)
    lw t6, 44(s0)
    lw t5, 0(t6)
    sw t5, 48(s0)
    lw t5, 40(s0)
    lw t6, 48(s0)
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
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_127
    j div_zero
div_ok_127:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_128
    j div_zero
div_ok_128:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 0
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_129
    j div_zero
div_ok_129:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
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
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_130
    j div_zero
div_ok_130:
    div t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 20(s0)
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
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
    bne t6, zero, div_ok_131
    j div_zero
div_ok_131:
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
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    li t5, 1
    sw t5, 40(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 40(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 40(s0)
    lw t6, 40(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    sub t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_132
    j div_zero
div_ok_132:
    div t5, t5, t6
    sw t5, 36(s0)
    li t5, 2
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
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
    lw t6, 48(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 48(s0)
    lw t5, 20(s0)
    sw t5, 52(s0)
    lw t6, 52(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 0
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    li t5, 2
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2048
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_133
    j div_zero
div_ok_133:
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
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 1
    sw t5, 32(s0)
    li t5, 4
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    mul t5, t5, t6
    sw t5, 32(s0)
    addi t5, s0, 24
    sw t5, 36(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    lw t5, 0(t6)
    sw t5, 36(s0)
    li t5, 2048
    sw t5, 32(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 40(s0)
    lw t5, 20(s0)
    sw t5, 44(s0)
    lw t6, 44(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    bne t6, zero, div_ok_134
    j div_zero
div_ok_134:
    div t5, t5, t6
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_135
    j div_zero
div_ok_135:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t5, 36(s0)
    lw t6, 32(s0)
    add t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li t5, 2
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    lw t5, 32(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_136
    j div_zero
div_ok_136:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_137
    j div_zero
div_ok_137:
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
    bne t6, zero, div_ok_138
    j div_zero
div_ok_138:
    div t5, t5, t6
    sw t5, 32(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 40(s0)
    lw t5, 40(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 40(s0)
    li t5, 1
    sw t5, 36(s0)
    li t5, 4
    sw t5, 44(s0)
    lw t5, 36(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    addi t5, s0, 24
    sw t5, 44(s0)
    lw t5, 44(s0)
    lw t6, 36(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t6, 36(s0)
    lw t5, 0(t6)
    sw t5, 44(s0)
    lw t5, 40(s0)
    lw t6, 44(s0)
    mul t5, t5, t6
    sw t5, 36(s0)
    lw t5, 20(s0)
    sw t5, 40(s0)
    lw t6, 40(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    add t5, t5, t6
    sw t5, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    bne t6, zero, div_ok_139
    j div_zero
div_ok_139:
    div t5, t5, t6
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 20(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    lw t5, 32(s0)
    lw t6, 36(s0)
    sub t5, t5, t6
    sw t5, 32(s0)
    lw t5, 16(s0)
    sw t5, 36(s0)
    lw t6, 36(s0)
    mv a0, t6
    mv t5, s0
    jal ra, P1_DOUBLE
    sw a0, 36(s0)
    li t5, 2048
    sw t5, 40(s0)
    lw t5, 36(s0)
    lw t6, 40(s0)
    bne t6, zero, div_ok_140
    j div_zero
div_ok_140:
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
    lw t6, 32(s0)
    mv a0, t6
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
    lw t6, 32(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 32(s0)
    lw t6, 32(s0)
    mv a0, t6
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
