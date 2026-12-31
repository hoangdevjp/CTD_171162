.text
.globl main
main:
    # ARRAYTEST: frame 80 bytes
    # I -> s1
    andi sp, sp, -16
    addi sp, sp, -80
    mv s0, sp
    li s1, 2
    addi t0, s0, 16
    slli t1, s1, 4
    add t0, t0, t1
    addi t0, t0, 12
    li t5, 7
    sw t5, 0(t0)
    addi t0, s0, 16
    addi t0, t0, 32
    addi t0, t0, 12
    mv a0, t0
    li a1, 5
    jal ra, P1_INC
    addi t0, s0, 16
    slli t1, s1, 4
    add t0, t0, t1
    addi t0, t0, 12
    lw t0, 0(t0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_INC:
    # INC: frame 0 bytes
    # V -> a0
    # D -> a1
    lw a2, 0(a0)
    add a1, a2, a1
    sw a1, 0(a0)
    ret
