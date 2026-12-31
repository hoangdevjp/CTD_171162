.text
.globl main
    j main

P1_TWO:
    # TWO: frame 16 bytes
    addi sp, sp, -16
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    li t5, 2
    sw t5, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 16
    ret
main:
    # TARGETS: frame 48 bytes
    andi sp, sp, -16
    addi sp, sp, -48
    mv s0, sp
    li t5, 5
    sw t5, 16(s0)
    li t5, 3
    sw t5, 20(s0)
    mv t5, s0
    jal ra, P1_TWO
    mv t0, a0
    lw t1, 16(s0)
    lw t2, 20(s0)
    mul t1, t1, t2
    add t0, t0, t1
    sw t0, 16(s0)
    lw t0, 16(s0)
    lw t1, 20(s0)
    mul t0, t0, t1
    lw t1, 20(s0)
    add t0, t0, t1
    sw t0, 20(s0)
    lw t0, 16(s0)
    addi t0, t0, 2
    lw t1, 16(s0)
    mul t0, t0, t1
    sw t0, 16(s0)
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
