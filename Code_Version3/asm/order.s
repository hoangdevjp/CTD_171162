.text
.globl main
    j main

P1_NEXT:
    # NEXT: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    lw t6, 12(s0)
    lw t0, 16(t6)
    addi t0, t0, 1
    lw t6, 12(s0)
    sw t0, 16(t6)
    lw t6, 12(s0)
    lw t0, 16(t6)
    sw t0, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_JOIN:
    # JOIN: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    lw t0, 16(s0)
    li t6, 10
    mul t0, t0, t6
    lw t1, 20(s0)
    add t0, t0, t1
    sw t0, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # ORDER: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    sw zero, 16(s0)
    mv t5, s0
    jal ra, P1_NEXT
    mv t0, a0
    sw t0, 20(s0)
    mv t5, s0
    jal ra, P1_NEXT
    lw t0, 20(s0)
    mv t1, a0
    mv a0, t0
    mv a1, t1
    mv t5, s0
    jal ra, P2_JOIN
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 16(s0)
    sw t0, 20(s0)
    mv t5, s0
    jal ra, P1_NEXT
    lw t0, 20(s0)
    mv t1, a0
    add t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
