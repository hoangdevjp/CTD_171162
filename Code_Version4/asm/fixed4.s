.text
.globl main
main:
    # EXAMPLE4: frame 64 bytes
    # CH -> s1
    andi sp, sp, -16
    addi sp, sp, -64
    mv s0, sp
    li s1, 121
L0:
    li t6, 121
    bne s1, t6, L1
    mv t5, s0
    jal ra, P1_INPUT
    mv t5, s0
    jal ra, P2_OUTPUT
    mv t5, s0
    jal ra, P3_SUM
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a7, 12
    ecall
    mv s1, a0
    j L0
L1:
    li a7, 10
    ecall

P1_INPUT:
    # INPUT: frame 32 bytes
    # I -> t0
    addi sp, sp, -32
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    lw t6, 12(s0)
    sw t0, 56(t6)
    li t0, 0
L1_0:
    lw t6, 12(s0)
    lw t1, 56(t6)
    addi t1, t1, -1
    blt t1, t0, L1_1
    lw t6, 12(s0)
    addi t1, t6, 16
    slli t2, t0, 2
    add t1, t1, t2
    li a7, 5
    ecall
    mv t2, a0
    sw t2, 0(t1)
    addi t0, t0, 1
    j L1_0
L1_1:
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_OUTPUT:
    # OUTPUT: frame 32 bytes
    # I -> t0
    addi sp, sp, -32
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    li t0, 0
L2_0:
    lw t6, 12(s0)
    lw t1, 56(t6)
    addi t1, t1, -1
    blt t1, t0, L2_1
    lw t6, 12(s0)
    addi t1, t6, 16
    slli t2, t0, 2
    add t1, t1, t2
    lw t1, 0(t1)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    addi t0, t0, 1
    j L2_0
L2_1:
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P3_SUM:
    # SUM: frame 32 bytes
    # SUM -> a0
    # I -> a0
    # S -> a1
    addi sp, sp, -32
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    li a1, 0
    li a0, 0
L3_0:
    lw t6, 12(s0)
    lw a2, 56(t6)
    bge a0, a2, L3_1
    lw t6, 12(s0)
    addi a2, t6, 16
    slli a3, a0, 2
    add a2, a2, a3
    lw a2, 0(a2)
    add a1, a1, a2
    addi a0, a0, 1
    j L3_0
L3_1:
    mv a0, a1
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
