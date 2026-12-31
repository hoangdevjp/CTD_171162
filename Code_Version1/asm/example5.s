# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE5: frame 16 bytes, 4 KPL words
    addi sp, sp, -16
    mv s0, sp
    li a7, 10
    ecall

P1_F:
    # F: frame 32 bytes, 5 KPL words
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
