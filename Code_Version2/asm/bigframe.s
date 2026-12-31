.text
.globl main
main:
    # BIG: frame 2432 bytes
    andi sp, sp, -16
    li t4, -2432
    add sp, sp, t4
    mv s0, sp
    li a7, 5
    ecall
    li t4, 2420
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2416
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 599
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 4
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    addi t5, s0, 16
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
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
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
    sw t5, 0(t6)
    li t5, 599
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 4
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    addi t5, s0, 16
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 2424
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 4096
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2424
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 2420
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 2420
    add t4, s0, t4
    lw t6, 0(t4)
    mv a0, t6
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
