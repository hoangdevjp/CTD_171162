# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE2: frame 4080 bytes, 1011 KPL words
    li t4, -4080
    add sp, sp, t4
    mv s0, sp
    addi t5, s0, 20
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li a7, 5
    ecall
    li t4, 4048
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    addi t5, s0, 16
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li a7, 5
    ecall
    li t4, 4048
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    addi t5, s0, 24
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li a7, 5
    ecall
    li t4, 4048
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4028
    add t5, s0, t4
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
L17:
    lw t5, 20(s0)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    bne t5, zero, pass_21
    j L88
pass_21:
    li t4, 4032
    add t5, s0, t4
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
L28:
    lw t5, 16(s0)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    bne t5, zero, pass_32
    j L78
pass_32:
    li t4, 4036
    add t5, s0, t4
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
L39:
    lw t5, 24(s0)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    bne t5, zero, pass_43
    j L68
pass_43:
    addi t5, s0, 28
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 100
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 10
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li a7, 5
    ecall
    li t4, 4060
    add t4, s0, t4
    sw a0, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    j L39
L68:
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    j L28
L78:
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    j L17
L88:
    li t4, 4040
    add t5, s0, t4
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4028
    add t5, s0, t4
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
L98:
    lw t5, 20(s0)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    bne t5, zero, pass_102
    j L172
pass_102:
    li t4, 4032
    add t5, s0, t4
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
L109:
    lw t5, 16(s0)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    bne t5, zero, pass_113
    j L162
pass_113:
    li t4, 4036
    add t5, s0, t4
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 0
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
L120:
    lw t5, 24(s0)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    sub t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    slt t5, t6, t5
    xori t5, t5, 1
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    bne t5, zero, pass_124
    j L152
pass_124:
    li t4, 4040
    add t5, s0, t4
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4040
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    addi t5, s0, 28
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4028
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 100
    li t4, 4072
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4072
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4068
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4032
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 10
    li t4, 4072
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4072
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4068
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4036
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4072
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4072
    add t4, s0, t4
    lw t6, 0(t4)
    mul t5, t5, t6
    li t4, 4068
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4068
    add t4, s0, t4
    lw t6, 0(t4)
    slli t6, t6, 2
    add t5, t5, t6
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4064
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4064
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    j L120
L152:
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4060
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4060
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    j L109
L162:
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t5, 1
    li t4, 4056
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4056
    add t4, s0, t4
    lw t6, 0(t4)
    add t5, t5, t6
    li t4, 4052
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4052
    add t4, s0, t4
    lw t6, 0(t4)
    sw t6, 0(t5)
    li t4, 4044
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4048
    add t4, s0, t4
    lw t6, 0(t4)
    lw t5, 0(t6)
    li t4, 4048
    add t4, s0, t4
    sw t5, 0(t4)
    j L98
L172:
    li t4, 4040
    add t4, s0, t4
    lw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    sw t5, 0(t4)
    li t4, 4044
    add t4, s0, t4
    lw a0, 0(t4)
    li a7, 1
    ecall
    li a7, 10
    ecall
