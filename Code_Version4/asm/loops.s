.text
.globl main
main:
    # LOOPS: frame 32 bytes
    # X -> s1
    # I -> s2
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li s2, 0
    li s1, 0
    addi t1, s0, 20
    slli t0, s2, 2
    add t0, t1, t0
    li t5, 1
    sw t5, 0(t0)
L0:
    lw t1, 0(t0)
    li t6, 4
    blt t6, t1, L1
    addi t1, s0, 20
    lw t1, 0(t1)
    add s1, s1, t1
    lw t1, 0(t0)
    addi t1, t1, 1
    sw t1, 0(t0)
    j L0
L1:
L2:
    li t6, 7
    bge t6, s1, L3
    addi s1, s1, -1
    j L2
L3:
    li s2, 3
L4:
    li t6, 1
    blt t6, s2, L5
    li s1, 0
    addi s2, s2, 1
    j L4
L5:
    mv a0, s1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
