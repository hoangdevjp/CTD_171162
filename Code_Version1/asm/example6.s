# KPL RV32IM / V1 / RARS 1.6
.text
.globl main
main:
    andi sp, sp, -16
    # EXAMPLE6: frame 432 bytes, 105 KPL words
    addi sp, sp, -432
    mv s0, sp
    li t5, 10
    sw t5, 420(s0)
    lw a0, 420(s0)
    mv t5, s0
    jal ra, P7_P
    li a7, 10
    ecall

P1_F:
    # F: frame 32 bytes, 6 KPL words
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    sw a1, 20(s0)
    mv t5, s0
    sw t5, 24(s0)
    li t5, 10
    sw t5, 28(s0)
    lw t5, 24(s0)
    lw t6, 28(s0)
    sw t6, 0(t5)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P7_P:
    # P: frame 80 bytes, 16 KPL words
    addi sp, sp, -80
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    addi t5, s0, 60
    sw t5, 64(s0)
    li t5, 97
    sw t5, 68(s0)
    lw t5, 64(s0)
    lw t6, 68(s0)
    sw t6, 0(t5)
    addi t5, s0, 16
    sw t5, 64(s0)
    li t5, 10
    sw t5, 68(s0)
    addi t5, s0, 60
    sw t5, 72(s0)
    lw a0, 68(s0)
    lw a1, 72(s0)
    lw t5, 12(s0)
    jal ra, P1_F
    sw a0, 68(s0)
    lw t5, 64(s0)
    lw t6, 68(s0)
    sw t6, 0(t5)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 80
    ret
