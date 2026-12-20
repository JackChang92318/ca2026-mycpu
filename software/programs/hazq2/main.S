// SPDX-License-Identifier: MIT
// T4 Q2: load, nop, store through the loaded address, in a loop.

    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t0, 1000            // iterations
    li      t1, 7
    la      t2, cell
loop:
    lw      a1, 8(t2)           // a1 = address of cell
    nop
    sw      t1, 4(a1)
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
    .string "hazq2: done"

    .data
    .balign 4
cell:
    .word   0, 0, cell
