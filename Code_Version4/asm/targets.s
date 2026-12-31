.text
.globl main
main:
    # TARGETS: frame 0 bytes
    # X -> s1
    # Y -> s2
    li s1, 5
    li s2, 3
    jal ra, P1_TWO
    mv t0, a0
    mul t1, s1, s2
    add s1, t0, t1
    mul t0, s1, s2
    add s2, t0, s2
    addi t0, s1, 2
    mul s1, t0, s1
    mv a0, s1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    mv a0, s2
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_TWO:
    # TWO: frame 0 bytes
    # TWO -> a0
    li a0, 2
    ret
