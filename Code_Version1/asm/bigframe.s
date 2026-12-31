# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # BIG: frame 2432 bytes, 605 KPL words
    li t4, -2432
    add sp, sp, t4
    mv s0, sp
    li t4, 2416
    add t5, s0, t4
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li a7, 5
    ecall
    li t4, 2424
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    addi t5, s0, 16
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 599
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 2428
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2428
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2416
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 2048
    li t4, 2428
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2428
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    addi t5, s0, 16
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 599
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 2428
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2428
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 4096
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw a0, 0(t4)
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
