.text
.globl main
main:
    # EXAMPLE6: frame 432 bytes
    andi sp, sp, -16
    addi sp, sp, -432
    mv s0, sp
    li a0, 10
    jal ra, P2_P
    li a7, 10
    ecall

P1_F:
    # F: frame 0 bytes
    # F -> a0
    li a0, 10
    ret

P2_P:
    # P: frame 64 bytes
    # V1 -> t0
    addi sp, sp, -64
    sw s0, 4(sp)
    sw ra, 8(sp)
    mv s0, sp
    mv t0, a0
    li t5, 97
    sw t5, 60(s0)
    addi t0, s0, 60
    li a0, 10
    mv a1, t0
    jal ra, P1_F
    mv t0, a0
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 64
    ret
