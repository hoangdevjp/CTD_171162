.text
.globl main
main:
    # FOLD: frame 0 bytes
    # X -> s1
    li a7, 5
    ecall
    mv s1, a0
    addi t0, s1, 12
    slli t0, t0, 3
    addi s1, t0, -4
    mv a0, s1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
