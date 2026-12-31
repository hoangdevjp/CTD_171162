.text
.globl main
main:
    # EXAMPLE2: frame 4048 bytes
    # N -> s7
    # M -> s5
    # P -> s6
    # I -> s1
    # J -> s2
    # K -> s3
    # S -> s4
    andi sp, sp, -16
    li t4, -4048
    add sp, sp, t4
    mv s0, sp
    li a7, 5
    ecall
    mv s5, a0
    li a7, 5
    ecall
    mv s7, a0
    li a7, 5
    ecall
    mv s6, a0
    li s1, 0
L0:
    addi t0, s5, -1
    blt t0, s1, L1
    li s2, 0
L2:
    addi t0, s7, -1
    blt t0, s2, L3
    li s3, 0
L4:
    addi t0, s6, -1
    blt t0, s3, L5
    addi t0, s0, 28
    li t6, 400
    mul t1, s1, t6
    add t0, t0, t1
    li t6, 40
    mul t1, s2, t6
    add t0, t0, t1
    slli t1, s3, 2
    add t0, t0, t1
    li a7, 5
    ecall
    mv t1, a0
    sw t1, 0(t0)
    addi s3, s3, 1
    j L4
L5:
    addi s2, s2, 1
    j L2
L3:
    addi s1, s1, 1
    j L0
L1:
    li s4, 0
    li s1, 0
L6:
    addi t0, s5, -1
    blt t0, s1, L7
    li s2, 0
L8:
    addi t0, s7, -1
    blt t0, s2, L9
    li s3, 0
L10:
    addi t0, s6, -1
    blt t0, s3, L11
    addi t0, s0, 28
    li t6, 400
    mul t1, s1, t6
    add t0, t0, t1
    li t6, 40
    mul t1, s2, t6
    add t0, t0, t1
    slli t1, s3, 2
    add t0, t0, t1
    lw t0, 0(t0)
    add s4, s4, t0
    addi s3, s3, 1
    j L10
L11:
    addi s2, s2, 1
    j L8
L9:
    addi s1, s1, 1
    j L6
L7:
    mv a0, s4
    li a7, 1
    ecall
    li a7, 10
    ecall
