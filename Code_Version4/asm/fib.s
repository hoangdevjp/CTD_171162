.text
.globl main
main:
    # FIBDEMO: frame 0 bytes
    li a7, 5
    ecall
    mv t0, a0
    mv a0, t0
    jal ra, P1_FIB
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_FIB:
    # FIB: frame 32 bytes
    # FIB -> t0
    # N -> s1
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    mv s0, sp
    sw s1, 20(s0)
    sw s2, 24(s0)
    mv s1, a0
    li t6, 2
    bge s1, t6, L1_0
    mv t0, s1
    j L1_1
L1_0:
    addi t0, s1, -1
    mv a0, t0
    jal ra, P1_FIB
    mv s2, a0
    addi t0, s1, -2
    mv a0, t0
    jal ra, P1_FIB
    mv t0, a0
    add t0, s2, t0
L1_1:
    mv a0, t0
    lw s1, 20(s0)
    lw s2, 24(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
