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
    sw a1, 20(s0)
    li t5, 10
    sw t5, 0(s0)
    lw a0, 0(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret

P2_P:
    # P: frame 80 bytes
    addi sp, sp, -80
    sw s0, 4(sp)
    sw ra, 8(sp)
    sw t5, 12(sp)
    mv s0, sp
    sw a0, 16(s0)
    li t5, 97
    sw t5, 60(s0)
    addi t0, s0, 60
    li a0, 10
    mv a1, t0
    lw t5, 12(s0)
    jal ra, P1_F
    mv t0, a0
    sw t0, 16(s0)
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 80
    ret
main:
    # EXAMPLE6: frame 432 bytes
    andi sp, sp, -16
    addi sp, sp, -432
    mv s0, sp
    li a0, 10
    mv t5, s0
    jal ra, P2_P
    li a7, 10
    ecall
