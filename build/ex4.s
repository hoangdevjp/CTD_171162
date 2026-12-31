.text
.globl main
    j main

P1_INPUT:
    # INPUT: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    lw t6, 12(s0)
    sw t0, 56(t6)
    li t5, 1
    sw t5, 16(s0)
L0:
    lw t0, 16(s0)
    lw t6, 12(s0)
    lw t1, 56(t6)
    blt t1, t0, L1
    lw t0, 16(s0)
    slli t0, t0, 2
    lw t6, 12(s0)
    addi t1, t6, 16
    add t0, t1, t0
    li a7, 5
    ecall
    mv t1, a0
    sw t1, 0(t0)
    lw t0, 16(s0)
    addi t0, t0, 1
    sw t0, 16(s0)
    j L0
L1:
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_OUTPUT:
    # OUTPUT: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    li t5, 1
    sw t5, 16(s0)
L2:
    lw t0, 16(s0)
    lw t6, 12(s0)
    lw t1, 56(t6)
    blt t1, t0, L3
    lw t0, 16(s0)
    slli t0, t0, 2
    lw t6, 12(s0)
    addi t1, t6, 16
    add t0, t1, t0
    lw t1, 0(t0)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    addi t0, t0, 1
    sw t0, 16(s0)
    j L2
L3:
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P3_SUM:
    # SUM: frame 48 bytes
    # I -> a1
    # S -> a2
    addi sp, sp, -48
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    li a2, 0
    li a1, 1
L4:
    lw t6, 12(s0)
    lw t0, 56(t6)
    blt t0, a1, L5
    slli t0, a1, 2
    lw t6, 12(s0)
    addi t1, t6, 16
    add t0, t1, t0
    lw t1, 0(t0)
    add a2, a2, t1
    addi a1, a1, 1
    j L4
L5:
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # EXAMPLE4: frame 80 bytes
    # CH -> s1
    andi sp, sp, -16
    addi sp, sp, -80
    mv s0, sp
    li s1, 121
L6:
    li t6, 121
    bne s1, t6, L7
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
    mv t0, a0
    mv s1, t0
    j L6
L7:
    li a7, 10
    ecall
