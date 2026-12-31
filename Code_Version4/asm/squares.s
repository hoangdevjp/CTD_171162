.text
.globl main
main:
    # SQUARES: frame 0 bytes
    # N -> s3
    # I -> s1
    # S -> s2
    li a7, 5
    ecall
    mv s3, a0
    li s2, 0
    li s1, 1
L0:
    blt s3, s1, L1
    li t6, 2
    bge t6, s1, L2
    mv a0, s1
    jal ra, P1_SQUARE
    mv t0, a0
    add s2, s2, t0
L2:
    addi s1, s1, 1
    j L0
L1:
    mv a0, s2
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_SQUARE:
    # SQUARE: frame 0 bytes
    # SQUARE -> a0
    # X -> a0
    mul a0, a0, a0
    ret
