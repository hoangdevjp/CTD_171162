.text
.globl main
main:
    # BRANCH: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    lw t0, 16(s0)
    bne t0, zero, L0
    li a0, 65
    li a7, 11
    ecall
    j L1
L0:
    li a0, 97
    li a7, 11
    ecall
L1:
    lw t0, 16(s0)
    beq t0, zero, L2
    li a0, 66
    li a7, 11
    ecall
    j L3
L2:
    li a0, 98
    li a7, 11
    ecall
L3:
    lw t0, 16(s0)
    bge t0, zero, L4
    li a0, 67
    li a7, 11
    ecall
    j L5
L4:
    li a0, 99
    li a7, 11
    ecall
L5:
    lw t0, 16(s0)
    blt zero, t0, L6
    li a0, 68
    li a7, 11
    ecall
    j L7
L6:
    li a0, 100
    li a7, 11
    ecall
L7:
    lw t0, 16(s0)
    bge zero, t0, L8
    li a0, 69
    li a7, 11
    ecall
    j L9
L8:
    li a0, 101
    li a7, 11
    ecall
L9:
    lw t0, 16(s0)
    blt t0, zero, L10
    li a0, 70
    li a7, 11
    ecall
    j L11
L10:
    li a0, 102
    li a7, 11
    ecall
L11:
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
