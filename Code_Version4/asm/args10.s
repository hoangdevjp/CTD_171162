.text
.globl main
main:
    # MANY: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    sw zero, 16(s0)
    addi t0, s0, 16
    addi sp, sp, -16
    li a0, 1
    li a1, 2
    li a2, 3
    li a3, 4
    li a4, 5
    li a5, 6
    li a6, 7
    li a7, 8
    li t6, 9
    sw t6, 0(sp)
    sw t0, 4(sp)
    jal ra, P1_TEN
    addi sp, sp, 16
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a7, 10
    ecall

P1_TEN:
    # TEN: frame 64 bytes
    # A -> a0
    # B -> a1
    # C -> a2
    # D -> a3
    # E -> a4
    # F -> a5
    # G -> a6
    # H -> a7
    # I -> t0
    # J -> t1
    addi sp, sp, -64
    sw s0, 4(sp)
    mv s0, sp
    lw t6, 64(s0)
    mv t0, t6
    lw t6, 68(s0)
    mv t1, t6
    add a0, a0, a1
    add a0, a0, a2
    add a0, a0, a3
    add a0, a0, a4
    add a0, a0, a5
    add a0, a0, a6
    add a0, a0, a7
    add a0, a0, t0
    sw a0, 0(t1)
    lw s0, 4(sp)
    addi sp, sp, 64
    ret
