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
    lw t5, 16(t6)
    sw t5, 16(s0)
    li t5, 1
    sw t5, 20(s0)
    lw t5, 16(s0)
    lw t6, 20(s0)
    add t5, t5, t6
    sw t5, 16(s0)
    lw t5, 16(s0)
    lw t6, 12(s0)
    sw t5, 16(t6)
    lw t6, 12(s0)
    lw t5, 16(t6)
    sw t5, 16(s0)
    lw t5, 16(s0)
    sw t5, 0(s0)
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
    lw t5, 16(s0)
    sw t5, 24(s0)
    li t5, 10
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    mul t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    add t5, t5, t6
    sw t5, 24(s0)
    lw t5, 24(s0)
    sw t5, 0(s0)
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
    li t5, 0
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    mv t5, s0
    jal ra, P1_NEXT
    sw a0, 20(s0)
    mv t5, s0
    jal ra, P1_NEXT
    sw a0, 24(s0)
    lw t6, 20(s0)
    mv a0, t6
    lw t6, 24(s0)
    mv a1, t6
    mv t5, s0
    jal ra, P2_JOIN
    sw a0, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t5, 16(s0)
    sw t5, 20(s0)
    mv t5, s0
    jal ra, P1_NEXT
    sw a0, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t6, 20(s0)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
