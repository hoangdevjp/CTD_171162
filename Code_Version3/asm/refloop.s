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

P2_ACC:
    # ACC: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t0, 16(s0)
    li t5, 1
    sw t5, 0(t0)
L0:
    lw t1, 0(t0)
    li t6, 5
    blt t6, t1, L1
    lw t6, 12(s0)
    addi t1, t6, 20
    lw t2, 16(s0)
    lw t3, 0(t2)
    mv a0, t1
    mv a1, t3
    sw t0, 20(s0)
    lw t5, 12(s0)
    jal ra, P1_INC
    lw t0, 20(s0)
    lw t1, 0(t0)
    addi t1, t1, 1
    sw t1, 0(t0)
    j L0
L1:
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # REFLOOP: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    sw zero, 20(s0)
    addi t0, s0, 16
    mv a0, t0
    mv t5, s0
    jal ra, P2_ACC
    lw t0, 20(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
