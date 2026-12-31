.text
.globl main
main:
    # ALIAS: frame 32 bytes
    andi sp, sp, -16
    addi sp, sp, -32
    mv s0, sp
    li t5, 4
    sw t5, 16(s0)
    addi t0, s0, 16
    mv a0, t0
    jal ra, P2_PASS
    lw t0, 16(s0)
    mv a0, t0
    li a7, 1
    ecall
    li a0, 10
    li a7, 11
    ecall
    li a7, 10
    ecall

P1_MIX:
    # MIX: frame 0 bytes
    # A -> a0
    # B -> a1
    lw a2, 0(a0)
    addi a2, a2, 1
    sw a2, 0(a0)
    lw a2, 0(a1)
    lw a0, 0(a0)
    add a0, a2, a0
    sw a0, 0(a1)
    ret

P2_PASS:
    # PASS: frame 32 bytes
    # Z -> t0
    addi sp, sp, -32
    sw s0, 4(sp)
    sw ra, 8(sp)
    mv s0, sp
    mv t0, a0
    mv a0, t0
    mv a1, t0
    jal ra, P1_MIX
    lw ra, 8(sp)
    lw s0, 4(sp)
    addi sp, sp, 32
    ret
