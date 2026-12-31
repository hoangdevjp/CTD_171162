.text
.globl main
    j main

P1_F:
    # F: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t0, 16(s0)
    lw t1, 20(s0)
    mul t0, t0, t1
    sw t0, 0(s0)
    lw t0, 16(s0)
    bge zero, t0, L0
    lw t0, 16(s0)
    lw t1, 20(s0)
    add t0, t0, t1
    sw t0, 0(s0)
L0:
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # RESULT: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a0, 4
    li a1, 2
    mv t5, s0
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
    mv t5, s0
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
