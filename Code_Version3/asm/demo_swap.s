.text
.globl main
    j main

P1_SWAP:
    # SWAP: frame 48 bytes
    addi sp, sp, -48
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t0, 16(s0)
    lw t1, 0(t0)
    sw t1, 24(s0)
    lw t0, 16(s0)
    lw t1, 20(s0)
    lw t2, 0(t1)
    sw t2, 0(t0)
    lw t0, 20(s0)
    lw t1, 24(s0)
    sw t1, 0(t0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret
main:
    # SWAPDEMO: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 20(s0)
    addi t0, s0, 16
    addi t1, s0, 20
    mv a0, t0
    mv a1, t1
    mv t5, s0
    jal ra, P1_SWAP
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
