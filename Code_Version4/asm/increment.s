.text
.globl main
main:
    # INCREASE: frame 0 bytes
    # X -> s1
    li a7, 5
    ecall
    mv s1, a0
    addi s1, s1, 1
    mv a0, s1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
