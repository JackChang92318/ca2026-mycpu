// SPDX-License-Identifier: MIT
// quiz-arith: write the routines of Problem C of the quiz here, in RV32I
// assembly. The contracts are in quiz-arith.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:                      # a0 = a * b modulo 2^32, a = a0, b = a1
    addi t0, x0, 0
mulu_loop:
    andi t1, a1, 1
    beq t1, x0, mulu_shift
    add t0, t0, a0
mulu_shift:
    slli a0, a0, 1
    srli a1, a1, 1
    bne a1, x0, mulu_loop
mulu_end:
    mv a0, t0
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:                    # a0 = a * b in Q15, rounded, a tie away from zero
    addi sp, sp, -16
    sw ra, 12(sp)
    bge a1, x0, mul
    sub a0, x0, a0
    sub a1, x0, a1
mul:
    call quiz_mulu
    li t0, 16384
    slt t1, a0, x0
    sub t0, t0, t1
    add a0, a0, t0
    srai a0, a0, 15
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:                   # a0 = n / d, a1 = n % d (unsigned, d != 0)
    li t0, 0
    mv t1, a1
    li t2, 1
    srli t3, a0, 1
div_align:
    bltu t3, t1, udivmod_sub_shift
    slli t1, t1, 1
    slli t2, t2, 1
    j div_align
udivmod_sub_shift:
    bltu a0, t1, udivmod_shift
    sub a0, a0, t1
    or t0, t0, t2
udivmod_shift:
    srli t1, t1, 1
    srli t2, t2, 1
    bne t2, x0, udivmod_sub_shift
    mv a1, a0
    mv a0, t0
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:                     # a0 = floor(sqrt(x)), a1 = x - a0 * a0
    li t0, 0
    li t1, 0x40000000
sqrt_cmp:
    bgeu a0, t1, startup
    srli t1, t1, 2
    j sqrt_cmp
startup:
    beq t1, x0, sqrt_end
    add t2, t0, t1
    srli t0, t0, 1
    bltu a0, t2, sqrt_skip
    sub a0, a0, t2
    add t0, t0, t1
sqrt_skip:
    srli t1, t1, 2
    j startup
sqrt_end:
    mv a1, a0
    mv a0, t0
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:                      # a0 = the smaller of a0 and a1 (signed)
    slt t0, a0, a1
    sub t0, x0, t0
    xor t1, a0, a1
    and t1, t1, t0
    xor a0, a1, t1
    ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:                      # a0 = the leading zeros of a0 (a0 != 0)
    li t0, 0
    srli t1, a0, 16
    bne t1, x0, check8
    addi t0, t0, 16
    slli a0, a0, 16
check8:
    srli t1, a0, 24
    bne t1, x0, check4
    addi t0, t0, 8
    slli a0, a0, 8
check4:
    srli t1, a0, 28
    bne t1, x0, check2
    addi t0, t0, 4
    slli a0, a0, 4
check2:
    srli t1, a0, 30
    bne t1, x0, check1
    addi t0, t0, 2
    slli a0, a0, 2
check1:
    srli t1, a0, 31
    bne t1, x0, clz_end
    addi t0, t0, 1
clz_end:
    mv a0, t0
    ret
    .size quiz_clz5, .-quiz_clz5
