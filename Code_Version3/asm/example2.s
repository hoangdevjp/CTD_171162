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
    lw t0, 16(s0)
    bne t0, zero, L0
    li t5, 1
    sw t5, 0(s0)
    j L1
L0:
    lw t0, 16(s0)
    lw t1, 16(s0)
    addi t1, t1, -1
    mv a0, t1
    sw t0, 20(s0)
    lw t5, 12(s0)
    jal ra, P1_F
    lw t0, 20(s0)
    mv t1, a0
    mul t0, t0, t1
    sw t0, 0(s0)
L1:
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # EXAMPLE2: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 1
    sw t5, 16(s0)
L2:
    lw t0, 16(s0)
    li t6, 7
    blt t6, t0, L3
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    mv a0, t0
    mv t5, s0
    jal ra, P1_F
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    lw t0, 16(s0)
    addi t0, t0, 1
    sw t0, 16(s0)
    j L2
L3:
    li a7, 10
    ecall
