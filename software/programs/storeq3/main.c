// SPDX-License-Identifier: MIT
#include <mmio.h>
#include <stdint.h>
#include <stdio.h>

static volatile uint32_t ram_target;

static __attribute__((noinline)) uint32_t measure_store(volatile uint32_t *addr,
                                                        uint32_t count)
{
    uint32_t value = 0x123456;
    uint32_t start, end;

    start = (uint32_t) read_cycle();

    __asm__ volatile(
        "1:\n"
        "sw %[value], 0(%[addr])\n"
        "addi %[count], %[count], -1\n"
        "bnez %[count], 1b\n"
        : [count] "+&r"(count)
        : [addr] "r"(addr), [value] "r"(value)
        : "memory");

    end = (uint32_t) read_cycle();

    return end - start;
}

int main(void)
{
    volatile uint32_t *vga = (volatile uint32_t *) (VGA_BASE + VGA_PALETTE);

    uint32_t ram100 = measure_store(&ram_target, 100);
    uint32_t ram1100 = measure_store(&ram_target, 1100);

    uint32_t vga100 = measure_store(vga, 100);
    uint32_t vga1100 = measure_store(vga, 1100);

    printf("RAM 100 stores: %u\n", (unsigned) ram100);
    printf("RAM 1100 stores: %u\n", (unsigned) ram1100);
    printf("RAM delta: %u\n", (unsigned) (ram1100 - ram100));

    printf("VGA 100 stores: %u\n", (unsigned) vga100);
    printf("VGA 1100 stores: %u\n", (unsigned) vga1100);
    printf("VGA delta: %u\n", (unsigned) (vga1100 - vga100));

    return 0;
}
