.text
.globl main
main:
    # DIVTEST: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    lw t0, 16(s0)
    li t5, 42
    bne t0, zero, div_ok_0
    j div_zero
div_ok_0:
    div t0, t5, t0
    mv a0, t0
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
