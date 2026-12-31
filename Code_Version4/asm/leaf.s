.text
.globl main
main:
    # RESULT: frame 0 bytes
    li a0, 4
    li a1, 2
    jal ra, P1_F
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a0, -4
    li a1, 2
    jal ra, P1_F
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_F:
    # F: frame 0 bytes
    # F -> a2
    # X -> a0
    # Y -> a1
    mul a2, a0, a1
    bge zero, a0, L1_0
    add a2, a0, a1
L1_0:
    mv a0, a2
    ret
