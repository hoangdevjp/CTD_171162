.text
.globl main
    j main

P1_BP:
    # BP: frame 0 bytes
    # X -> a0
    mul a0, a0, a0
    ret
main:
    # TONGBP: frame 48 bytes
    # N -> s3
    # I -> s2
    # S -> s1
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    mv s3, t0
    li s1, 0
    li s2, 1
L0:
    blt s3, s2, L1
    li t6, 3
    bge t6, s2, L2
    mv a0, s2
    jal ra, P1_BP
    mv t0, a0
    add s1, s1, t0
L2:
    addi s2, s2, 1
    j L0
L1:
    mv a0, s1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
