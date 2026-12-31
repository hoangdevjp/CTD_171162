.text
.globl main
main:
    # FOLD: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    sw a0, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    lw t5, 16(s0)
    sw t5, 20(s0)
    li t5, 3
    sw t5, 24(s0)
    li t5, 4
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    mul t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    add t5, t5, t6
    sw t5, 20(s0)
    li t5, 8
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    mul t5, t5, t6
    sw t5, 20(s0)
    li t5, 17
    sw t5, 24(s0)
    li t5, 5
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sub t5, t5, t6
    sw t5, 24(s0)
    li t5, 3
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    bne t6, zero, div_ok_0
    j div_zero
div_ok_0:
    div t5, t5, t6
    sw t5, 24(s0)
    lw t5, 20(s0)
    lw t6, 24(s0)
    sub t5, t5, t6
    sw t5, 20(s0)
    lw t5, 20(s0)
    sw t5, 16(s0)
    lw t5, 16(s0)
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
div_zero:
    la a0, msg_div
    li a7, 4
    ecall
    li a7, 10
    ecall
.data
msg_div: .asciz "Runtime error: Divide by zero!\n"
