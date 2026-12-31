.text
.globl main
main:
    # EXAMPLE2: frame 0 bytes
    # N -> s1
    li s1, 1
L0:
    li t6, 7
    blt t6, s1, L1
    li a0, 10
    li a7, 11
    ecall
    mv a0, s1
    li a7, 1
    ecall
    addi s1, s1, 1
    j L0
L1:
    li a7, 10
    ecall
