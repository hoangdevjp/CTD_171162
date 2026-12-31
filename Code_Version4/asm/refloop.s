.text
.globl main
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

P1_INC:
    # INC: frame 0 bytes
    # X -> a0
    # STEP -> a1
    lw a2, 0(a0)
    add a1, a2, a1
    sw a1, 0(a0)
    ret

P2_ACC:
    # ACC: frame 32 bytes
    # I -> s1
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw s1, 20(s0)
    mv s1, a0
    li t5, 1
    sw t5, 0(s1)
L2_0:
    lw t0, 0(s1)
    li t6, 5
    blt t6, t0, L2_1
    lw t6, 12(s0)
    addi t0, t6, 20
    lw t1, 0(s1)
    mv a0, t0
    mv a1, t1
    jal ra, P1_INC
    lw t0, 0(s1)
    addi t0, t0, 1
    sw t0, 0(s1)
    j L2_0
L2_1:
    lw s1, 20(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
