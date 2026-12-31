.text
.globl main
    j main

P1_SWAP:
    # SWAP: frame 0 bytes
    # A -> a0
    # B -> a1
    # TMP -> a2
    lw t0, 0(a0)
    mv a2, t0
    lw t0, 0(a1)
    sw t0, 0(a0)
    sw a2, 0(a1)
    ret
main:
    # SWAPDEMO: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 16(s0)
    li a7, 5
    ecall
    mv t0, a0
    sw t0, 20(s0)
    addi t0, s0, 16
    addi t1, s0, 20
    mv a0, t0
    mv a1, t1
    jal ra, P1_SWAP
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    lw t0, 20(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall
