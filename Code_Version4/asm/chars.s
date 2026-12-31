.text
.globl main
main:
    # LETTERS: frame 0 bytes
    # C -> s1
    li a7, 12
    ecall
    mv s1, a0
    mv a0, s1
    li a7, 11
    ecall
    li a0, 33
    li a7, 11
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
