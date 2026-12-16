// SPDX-License-Identifier: MIT
// quiz-nn: write the routines of Problem E of the quiz here, in RV32I assembly.
// The contracts are in quiz-nn.h; the checks in main.c say what each routine
// must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// quiz_states (the array of states) is defined by main.c: use
// lui/addi with %hi(quiz_states) and %lo(quiz_states). The tables of the network
// come in through the pointer in a1 of quiz_net.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:                      # a0 = p * 1197 + o, p = a0, o = a1
    slli t0, a0, 3
    add t0, t0, a0
    slli t1, t0, 7
    slli t2, t0, 2
    add t1, t1, t2
    add t1, t1, t0
    add a0, t1, a1
    ret
    .size quiz_rank, .-quiz_rank

    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:                      # a0 = quiz_states + 130 * i, i = a0
    slli t0, a0, 7
    slli t1, a0, 1
    add t0, t0, t1
    lui  t2, %hi(quiz_states)
    addi t2, t2, %lo(quiz_states)
    add a0, t2, t0
    ret
    .size quiz_slot, .-quiz_slot

    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:                # element dst = element src, dst = a0, src = a1 (even)
    addi sp, sp, -16
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    mv s0, a1
    call quiz_slot
    mv s1, a0
    mv a0, s0
    call quiz_slot
    mv s0, a0
    li t1, 8
copy_loop:
    lw t0, 0(s0)
    sw t0, 0(s1)
    lw t0, 4(s0)
    sw t0, 4(s1)
    lw t0, 8(s0)
    sw t0, 8(s1)
    lw t0, 12(s0)
    sw t0, 12(s1)
    addi s0, s0, 16
    addi s1, s1, 16
    addi t1, t1, -1
    bne t1, x0, copy_loop
    lhu t0, 0(s0)
    sh t0, 0(s1)
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
    ret
    .size quiz_state_copy, .-quiz_state_copy

    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:                     # a0 = a * b, a = a0, b = a1 from -4096 to 4096
    li t0, 0
    slli a1, a1, 1
    li t4, 7
booth_loop:
    andi t1, a1, 7
    beq t1, x0, booth_shift
    li t3, 7
    beq t1, t3, booth_shift
    li t3, 3
    blt t1, t3, booth_add
    beq t1, t3, booth_add2
    li t3, 4
    beq t1, t3, booth_sub2
    sub t0, t0, a0
    j booth_shift
booth_add:
    add t0, t0, a0
    j booth_shift
booth_add2:
    slli t2, a0, 1
    add t0, t0, t2
    j booth_shift
booth_sub2:
    slli t2, a0, 1
    sub t0, t0, t2
booth_shift:
    slli a0, a0, 2
    srai a1, a1, 2
    addi t4, t4, -1
    bne t4, x0, booth_loop
    mv a0, t0
    ret
    .size quiz_mul16, .-quiz_mul16

    .globl quiz_net
    .type quiz_net, @function
quiz_net:                       # a0 = the sine of u in Q4.12, u = a0, tables at a1
    addi sp, sp, -32
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)
    mv s0, a0
    mv s1, a1
    li s3, 8
    addi s4, s1, 50
    lh s2, 48(s1)
    slli s2, s2, 12
net_loop:
    lh a0, 0(s1)
    mv a1, s0
    call quiz_mul16
    srai a0, a0, 12
    lh t0, 16(s1)
    add a0, a0, t0
    li t0, 16384
    add a0, a0, t0
    blt a0, x0, net_lower
    li t0, 32767
    blt t0, a0, net_upper
    j net_lookup

net_lower:
    li a0, 0
    j net_lookup

net_upper:
    mv a0, t0

net_lookup:
    srli t0, a0, 10
    andi a1, a0, 1023
    slli t1, t0, 1
    add t1, s4, t1
    lh s5, 0(t1)
    lh t2, 2(t1)
    sub a0, t2, s5
    call quiz_mul16
    srai a0, a0, 10
    add a0, a0, s5
    mv a1, a0
    lh a0, 32(s1)
    call quiz_mul16
    add s2, s2, a0
    addi s1, s1, 2
    addi s3, s3, -1
    bne s3, x0, net_loop
    srai a0, s2, 12
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    lw s5, 24(sp)
    addi sp, sp, 32

    ret
    .size quiz_net, .-quiz_net

    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:                       # a0 = sum over m = n..0 of (x ^ m), n = a0, x = a1
    beq a0, x0, dfs_base
    addi sp, sp, -16
    sw ra, 0(sp)
    sw s0, 4(sp)
    xor s0, a1, a0
    addi a0, a0, -1
    call quiz_dfs
    add a0, a0, s0
    lw ra, 0(sp)
    lw s0, 4(sp)
    addi sp, sp, 16
    ret
dfs_base:
    mv a0, a1
    ret
    .size quiz_dfs, .-quiz_dfs
