# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # NESTED: frame 32 bytes, 5 KPL words
    addi sp, sp, -32
    mv s0, sp
    addi t5, s0, 16
    sw t5, 20(s0)
    li t5, 1
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sw t6, 0(t5)
    li t5, 3
    sw t5, 20(s0)
    lw a0, 20(s0)
    mv t5, s0
    jal ra, P1_OUTER
    lw t5, 16(s0)
    sw t5, 20(s0)
    lw a0, 20(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_OUTER:
    # OUTER: frame 32 bytes, 6 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    addi t5, s0, 20
    sw t5, 24(s0)
    li t5, 2
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    mv t5, s0
    jal ra, P21_FORWARD
    li t5, 1
    sw t5, 24(s0)
    lw a0, 24(s0)
    mv t5, s0
    jal ra, P2_ADD
    lw t5, 20(s0)
    sw t5, 24(s0)
    lw a0, 24(s0)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_ADD:
    # ADD: frame 32 bytes, 5 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    mv t5, s0
    jal ra, P3_INNER
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P3_INNER:
    # INNER: frame 32 bytes, 4 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    lw t6, 12(s0)
    lw t6, 12(t6)
    addi t5, t6, 20
    sw t5, 16(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 20(t6)
    sw t5, 20(s0)
    lw t6, 12(s0)
    lw t5, 16(t6)
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t5, 16(s0)
    lw t6, 20(s0)
    sw t6, 0(t5)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t6, 12(t6)
    addi t5, t6, 16
    sw t5, 16(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t6, 12(t6)
    lw t5, 16(t6)
    sw t5, 20(s0)
    lw t6, 12(s0)
    lw t6, 12(t6)
    lw t5, 20(t6)
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    lw t5, 16(s0)
    lw t6, 20(s0)
    sw t6, 0(t5)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P21_FORWARD:
    # FORWARD: frame 32 bytes, 4 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    lw t6, 12(s0)
    lw t5, 16(t6)
    sw t5, 16(s0)
    lw a0, 16(s0)
    lw t5, 12(s0)
    jal ra, P2_ADD
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
