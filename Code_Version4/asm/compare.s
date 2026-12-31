.text
.globl main
main:
    # BRANCH: frame 0 bytes
    # X -> s1
    li a7, 5
    ecall
    mv s1, a0
    bne s1, zero, L0
    li a0, 65
    li a7, 11
    ecall
    j L1
L0:
    li a0, 97
    li a7, 11
    ecall
L1:
    beq s1, zero, L2
    li a0, 66
    li a7, 11
    ecall
    j L3
L2:
    li a0, 98
    li a7, 11
    ecall
L3:
    bge s1, zero, L4
    li a0, 67
    li a7, 11
    ecall
    j L5
L4:
    li a0, 99
    li a7, 11
    ecall
L5:
    blt zero, s1, L6
    li a0, 68
    li a7, 11
    ecall
    j L7
L6:
    li a0, 100
    li a7, 11
    ecall
L7:
    bge zero, s1, L8
    li a0, 69
    li a7, 11
    ecall
    j L9
L8:
    li a0, 101
    li a7, 11
    ecall
L9:
    blt s1, zero, L10
    li a0, 70
    li a7, 11
    ecall
    j L11
L10:
    li a0, 102
    li a7, 11
    ecall
L11:
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
