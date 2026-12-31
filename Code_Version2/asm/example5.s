.text
.globl main
    j main

P1_F:
    # F: frame 32 bytes
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
main:
    # EXAMPLE5: frame 16 bytes
    andi sp, sp, -16
    addi sp, sp, -16
    mv s0, sp
    li a7, 10
    ecall
