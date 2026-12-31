.text
.globl main
main:
    # EXAMPLE2: frame 4064 bytes
    andi sp, sp, -16
    li t4, -4064
    add sp, sp, t4
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 20(s0)
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 24(s0)
    li t4, 4028
    add t4, s0, t4
    sw zero, 0(t4)
L0:
    li t4, 4028
    add t4, s0, t4
    lw t0, 0(t4)
    lw t1, 20(s0)
    addi t1, t1, -1
    blt t1, t0, L1
    li t4, 4032
    add t4, s0, t4
    sw zero, 0(t4)
L2:
    li t4, 4032
    add t4, s0, t4
    lw t0, 0(t4)
    lw t1, 16(s0)
    addi t1, t1, -1
    blt t1, t0, L3
    li t4, 4036
    add t4, s0, t4
    sw zero, 0(t4)
L4:
    li t4, 4036
    add t4, s0, t4
    lw t0, 0(t4)
    lw t1, 24(s0)
    addi t1, t1, -1
    blt t1, t0, L5
    li t4, 4028
    add t4, s0, t4
    lw t0, 0(t4)
    li t6, 400
    mul t0, t0, t6
    addi t1, s0, 28
    add t0, t1, t0
    li t4, 4032
    add t4, s0, t4
    lw t1, 0(t4)
    li t6, 40
    mul t1, t1, t6
    add t0, t0, t1
    li t4, 4036
    add t4, s0, t4
    lw t1, 0(t4)
    slli t1, t1, 2
    add t0, t0, t1
    li a7, 5
    ecall
    mv t1, a0
    sw t1, 0(t0)
    li t4, 4036
    add t4, s0, t4
    lw t0, 0(t4)
    addi t0, t0, 1
    li t4, 4036
    add t4, s0, t4
    sw t0, 0(t4)
    j L4
L5:
    li t4, 4032
    add t4, s0, t4
    lw t0, 0(t4)
    addi t0, t0, 1
    li t4, 4032
    add t4, s0, t4
    sw t0, 0(t4)
    j L2
L3:
    li t4, 4028
    add t4, s0, t4
    lw t0, 0(t4)
    addi t0, t0, 1
    li t4, 4028
    add t4, s0, t4
    sw t0, 0(t4)
    j L0
L1:
    li t4, 4040
    add t4, s0, t4
    sw zero, 0(t4)
    li t4, 4028
    add t4, s0, t4
    sw zero, 0(t4)
L6:
    li t4, 4028
    add t4, s0, t4
    lw t0, 0(t4)
    lw t1, 20(s0)
    addi t1, t1, -1
    blt t1, t0, L7
    li t4, 4032
    add t4, s0, t4
    sw zero, 0(t4)
L8:
    li t4, 4032
    add t4, s0, t4
    lw t0, 0(t4)
    lw t1, 16(s0)
    addi t1, t1, -1
    blt t1, t0, L9
    li t4, 4036
    add t4, s0, t4
    sw zero, 0(t4)
L10:
    li t4, 4036
    add t4, s0, t4
    lw t0, 0(t4)
    lw t1, 24(s0)
    addi t1, t1, -1
    blt t1, t0, L11
    li t4, 4040
    add t4, s0, t4
    lw t0, 0(t4)
    li t4, 4028
    add t4, s0, t4
    lw t1, 0(t4)
    li t6, 400
    mul t1, t1, t6
    addi t2, s0, 28
    add t1, t2, t1
    li t4, 4032
    add t4, s0, t4
    lw t2, 0(t4)
    li t6, 40
    mul t2, t2, t6
    add t1, t1, t2
    li t4, 4036
    add t4, s0, t4
    lw t2, 0(t4)
    slli t2, t2, 2
    add t1, t1, t2
    lw t2, 0(t1)
    add t0, t0, t2
    li t4, 4040
    add t4, s0, t4
    sw t0, 0(t4)
    li t4, 4036
    add t4, s0, t4
    lw t0, 0(t4)
    addi t0, t0, 1
    li t4, 4036
    add t4, s0, t4
    sw t0, 0(t4)
    j L10
L11:
    li t4, 4032
    add t4, s0, t4
    lw t0, 0(t4)
    addi t0, t0, 1
    li t4, 4032
    add t4, s0, t4
    sw t0, 0(t4)
    j L8
L9:
    li t4, 4028
    add t4, s0, t4
    lw t0, 0(t4)
    addi t0, t0, 1
    li t4, 4028
    add t4, s0, t4
    sw t0, 0(t4)
    j L6
L7:
    li t4, 4040
    add t4, s0, t4
    lw t0, 0(t4)
    mv a0, t0
    li a7, 1
    ecall
    li a7, 10
    ecall
