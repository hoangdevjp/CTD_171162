.text
.globl main
    j main

P1_INC:
    # INC: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t0, 16(s0)
    lw t1, 16(s0)
    lw t2, 0(t1)
    lw t1, 20(s0)
    add t1, t2, t1
    sw t1, 0(t0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # ARRAYTEST: frame 80 bytes
    andi sp, sp, -16
    addi sp, sp, -80
    mv s0, sp
    li t5, 2
    sw t5, 64(s0)
    lw t0, 64(s0)
    slli t0, t0, 4
    addi t1, s0, 16
    add t0, t1, t0
    addi t0, t0, 12
    li t5, 7
    sw t5, 0(t0)
    addi t0, s0, 16
    addi t0, t0, 32
    addi t0, t0, 12
    mv a0, t0
    li a1, 5
    mv t5, s0
    jal ra, P1_INC
    lw t0, 64(s0)
    slli t0, t0, 4
    addi t1, s0, 16
    add t0, t1, t0
    addi t0, t0, 12
    lw t1, 0(t0)
    mv a0, t1
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
