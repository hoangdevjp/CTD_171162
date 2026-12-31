.text
.globl main
main:
    # ORDER: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    sw zero, 16(s0)
    mv t5, s0
    jal ra, P1_NEXT
    mv s1, a0
    mv t5, s0
    jal ra, P1_NEXT
    mv t0, a0
    mv a0, s1
    mv a1, t0
    jal ra, P2_JOIN
    mv t0, a0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw s1, 16(s0)
    mv t5, s0
    jal ra, P1_NEXT
    mv t0, a0
    add t0, s1, t0
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_NEXT:
    # NEXT: frame 16 bytes
    # NEXT -> a0
    addi sp, sp, -16
    sw s0, 4(sp)
    sw t5, 12(sp)
    mv s0, sp
    lw t6, 12(s0)
    lw a0, 16(t6)
    addi a0, a0, 1
    lw t6, 12(s0)
    sw a0, 16(t6)
    lw t6, 12(s0)
    lw a0, 16(t6)
    lw s0, 4(sp)
    addi sp, sp, 16
    ret

P2_JOIN:
    # JOIN: frame 0 bytes
    # JOIN -> a0
    # A -> a0
    # B -> a1
    li t6, 10
    mul a0, a0, t6
    add a0, a0, a1
    ret
