.text
.globl main
main:
    # DEPTH: frame 0 bytes
    # X -> s1
    li a7, 5
    ecall
    mv s1, a0
    mv a0, s1
    jal ra, P1_TWICE
    mv t0, a0
    mv a0, t0
    jal ra, P1_TWICE
    mv t0, a0
    add t0, s1, t0
    add t0, s1, t0
    add t0, s1, t0
    add t0, s1, t0
    add t0, s1, t0
    add t0, s1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_TWICE:
    # TWICE: frame 0 bytes
    # TWICE -> a0
    # N -> a0
    slli a0, a0, 1
    ret
