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
    mv t0, a0
    li t4, 2416
    add t4, s0, t4
    sw t0, 0(t4)
    addi t0, s0, 16
    li t6, 2396
    add t0, t0, t6
    li t4, 2416
    add t4, s0, t4
    lw t1, 0(t4)
    li t6, 2048
    add t1, t1, t6
    sw t1, 0(t0)
    addi t0, s0, 16
    li t6, 2396
    add t0, t0, t6
    lw t1, 0(t0)
    li t6, 4096
    add t0, t1, t6
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
