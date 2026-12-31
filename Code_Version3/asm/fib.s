.text
.globl main
    j main

P1_FIB:
    # FIB: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t0, 16(s0)
    li t6, 2
    bge t0, t6, L0
    lw t0, 16(s0)
    sw t0, 0(s0)
    j L1
L0:
    lw t0, 16(s0)
    addi t0, t0, -1
    mv a0, t0
    lw t5, 12(s0)
    jal ra, P1_FIB
    mv t0, a0
    lw t1, 16(s0)
    addi t1, t1, -2
    mv a0, t1
    sw t0, 20(s0)
    lw t5, 12(s0)
    jal ra, P1_FIB
    lw t0, 20(s0)
    mv t1, a0
    add t0, t0, t1
    sw t0, 0(s0)
L1:
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # FIBDEMO: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    mv a0, t0
    mv t5, s0
    jal ra, P1_FIB
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
