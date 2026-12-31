.text
.globl main
main:
    # TICH: frame 0 bytes
    # N -> s3
    # I -> s1
    # P -> s2
    li a7, 5
    ecall
    mv s3, a0
    li s2, 1
    li s1, 1
L0:
    blt s3, s1, L1
    li t6, 2
    bge t6, s1, L2
    mv a0, s1
    jal ra, P1_TANG
    mv t0, a0
    mul s2, s2, t0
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

P1_TANG:
    # TANG: frame 0 bytes
    # TANG -> a0
    # X -> a0
    addi a0, a0, 1
    ret
