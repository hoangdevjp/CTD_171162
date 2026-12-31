.text
.globl main
main:
    # DIVTEST: frame 0 bytes
    # N -> s1
    li a7, 5
    ecall
    mv s1, a0
    li t5, 42
    bne s1, zero, div_ok_0
    j div_zero
div_ok_0:
    div t0, t5, s1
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
