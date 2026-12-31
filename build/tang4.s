.text
.globl main
main:
    # TANG: frame 0 bytes
    # X -> s1
    li a7, 5
    ecall
    mv t0, a0
    mv s1, t0
    addi s1, s1, 10
    mv a0, s1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
