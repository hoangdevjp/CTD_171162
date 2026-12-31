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
    jal ra, P1_F
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    addi s1, s1, 1
    j L0
L1:
    li a7, 10
    ecall

P1_F:
    # F: frame 32 bytes
    # F -> t0
    # N -> s1
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    mv s0, sp
    sw s1, 20(s0)
    mv s1, a0
    bne s1, zero, L1_0
    li t0, 1
    j L1_1
L1_0:
    addi t0, s1, -1
    mv a0, t0
    jal ra, P1_F
    mv t0, a0
    mul t0, s1, t0
L1_1:
    mv a0, t0
    lw s1, 20(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
