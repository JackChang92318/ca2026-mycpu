// SPDX-License-Identifier: MIT
// T4 Q3: read mhpmcounter3 in every iteration and use the value at once.

    .option arch, +zicsr
    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t0, 1000            // iterations
    li      t1, 7
loop:
    csrr    a1, mhpmcounter3
    add     t3, a1, t1          // the younger instruction reads a1
    addi    t0, t0, -1
    bnez    t0, loop
    la      a0, msg
    call    puts
    li      a0, 0
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, . - main

    .section .rodata
msg:
    .string "csrq3: done"
