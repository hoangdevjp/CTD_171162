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
    li t4, 4044
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    sw t5, 20(s0)
    li a7, 5
    ecall
    li t4, 4044
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    sw t5, 16(s0)
    li a7, 5
    ecall
    li t4, 4044
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    sw t5, 24(s0)
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    sw t5, 0(t4)
L0:
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    lw t5, 20(s0)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L2
    j L1
L2:
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    sw t5, 0(t4)
L3:
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    lw t5, 16(s0)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L5
    j L4
L5:
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    sw t5, 0(t4)
L6:
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    lw t5, 24(s0)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L8
    j L7
L8:
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 400
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    addi t5, s0, 28
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 40
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 4
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li a7, 5
    ecall
    li t4, 4048
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t6, 0(t4)
    sw t5, 0(t6)
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    sw t5, 0(t4)
    j L6
L7:
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    sw t5, 0(t4)
    j L3
L4:
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    sw t5, 0(t4)
    j L0
L1:
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4040
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    sw t5, 0(t4)
L9:
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    lw t5, 20(s0)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L11
    j L10
L11:
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    sw t5, 0(t4)
L12:
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    lw t5, 16(s0)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L14
    j L13
L14:
    li t5, 0
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    sw t5, 0(t4)
L15:
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    lw t5, 24(s0)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    bne t5, zero, L17
    j L16
L17:
    li t4, 4040
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 400
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    addi t5, s0, 28
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 40
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 4
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4040
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    sw t5, 0(t4)
    j L15
L16:
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    sw t5, 0(t4)
    j L12
L13:
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    sw t5, 0(t4)
    j L9
L10:
    li t4, 4040
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t6, 0(t4)
    mv a0, t6
    li a7, 1
    ecall
    li a7, 10
    ecall
