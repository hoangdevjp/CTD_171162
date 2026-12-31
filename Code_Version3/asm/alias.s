.text
.globl main
    j main

P1_MIX:
    # MIX: frame 48 bytes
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
    addi t1, t2, 1
    sw t1, 0(t0)
    lw t0, 20(s0)
    lw t1, 20(s0)
    lw t2, 0(t1)
    lw t1, 16(s0)
    lw t3, 0(t1)
    add t1, t2, t3
    sw t1, 0(t0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 48
    ret

P2_PASS:
    # PASS: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw t0, 16(s0)
    lw t1, 16(s0)
    mv a0, t0
    mv a1, t1
    lw t5, 12(s0)
    jal ra, P1_MIX
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # ALIAS: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 4
    sw t5, 16(s0)
    addi t0, s0, 16
    mv a0, t0
    mv t5, s0
    jal ra, P2_PASS
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
