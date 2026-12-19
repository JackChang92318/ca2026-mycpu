#include <mmio.h>
#include <stdint.h>
#include <stdio.h>

#define ZICSR_ON ".option push\n.option arch, +zicsr\n"
#define ZICSR_OFF "\n.option pop"

#define CSRR(csr)                                                         \
    ({                                                                    \
        uint32_t v_;                                                      \
        __asm__ volatile(ZICSR_ON "csrr %0, " #csr ZICSR_OFF : "=r"(v_)); \
        v_;                                                               \
    })
#define CSRW(csr, v)                                        \
    __asm__ volatile(ZICSR_ON "csrw " #csr ", %0" ZICSR_OFF \
                     :                                      \
                     : "r"(v)                               \
                     : "memory")

#define INHIBIT_ALL 0x7fdu  // CY, IR, HPM3..HPM10

#ifndef FREEZE_LATE
#define FREEZE_LATE 0
#endif

static const char *const names[8] = {
    "divider busy", "taken branch or jump", "trap taken",  "load-use stall",
    "flush bubble", "I-side wait",          "D-side wait", "other",
};

static volatile uint32_t input_value = 1000;
static volatile uint32_t divisor_value = 7;

// Keep a visible function call so its control transfers can be counted.
__attribute__((noinline)) uint32_t own_work(void)
{
    uint32_t sum = 0;

    for (uint32_t i = 0; i < 8; i++) {
        uint32_t numerator = input_value + i;
        uint32_t denominator = divisor_value;
        sum += numerator / denominator;
    }
    return sum;
}

int main(void)
{
    uint32_t c[10];

    CSRW(mcountinhibit, INHIBIT_ALL);
    CSRW(mhpmevent3, HPM_EVENT_DIVIDER_BUSY);
    CSRW(mhpmevent4, HPM_EVENT_TAKEN_BRANCH);
    CSRW(mhpmevent5, HPM_EVENT_TRAP_TAKEN);
    CSRW(mhpmevent6, HPM_EVENT_LOAD_USE_STALL);
    CSRW(mhpmevent7, HPM_EVENT_FLUSH_BUBBLE);
    CSRW(mhpmevent8, HPM_EVENT_INSTRUCTION_WAIT);
    CSRW(mhpmevent9, HPM_EVENT_DATA_WAIT);
    CSRW(mhpmevent10, HPM_EVENT_OTHER);
    CSRW(mcycle, 0);
    CSRW(minstret, 0);
    CSRW(mhpmcounter3, 0);
    CSRW(mhpmcounter4, 0);
    CSRW(mhpmcounter5, 0);
    CSRW(mhpmcounter6, 0);
    CSRW(mhpmcounter7, 0);
    CSRW(mhpmcounter8, 0);
    CSRW(mhpmcounter9, 0);
    CSRW(mhpmcounter10, 0);
    CSRW(mcountinhibit, 0);

    uint32_t result = own_work();

    // Move the freeze past exactly one NOP in the second build.
    // The result operand and memory clobber keep the work before this boundary.
#if FREEZE_LATE
    __asm__ volatile(ZICSR_ON
                     "addi zero, zero, 0\n\t"
                     "csrw mcountinhibit, %0" ZICSR_OFF
                     :
                     : "r"(INHIBIT_ALL), "r"(result)
                     : "memory");
#else
    __asm__ volatile(ZICSR_ON
                     "csrw mcountinhibit, %0\n\t"
                     "addi zero, zero, 0" ZICSR_OFF
                     :
                     : "r"(INHIBIT_ALL), "r"(result)
                     : "memory");
#endif
    c[0] = CSRR(mcycle);
    c[1] = CSRR(minstret);
    c[2] = CSRR(mhpmcounter3);
    c[3] = CSRR(mhpmcounter4);
    c[4] = CSRR(mhpmcounter5);
    c[5] = CSRR(mhpmcounter6);
    c[6] = CSRR(mhpmcounter7);
    c[7] = CSRR(mhpmcounter8);
    c[8] = CSRR(mhpmcounter9);
    c[9] = CSRR(mhpmcounter10);

    printf("work: %08x\n", (unsigned) result);
    printf("perf: mcycle %u\n", (unsigned) c[0]);
    printf("perf: minstret %u\n", (unsigned) c[1]);
    for (int e = 1; e <= 8; e++)
        printf("perf: event %d (%s) %u\n", e, names[e - 1],
               (unsigned) c[e + 1]);

    uint32_t partition = c[2] + c[5] + c[6] + c[7] + c[8] + c[9];
    int exact = c[0] - c[1] == partition;
    printf(
        "partition: mcycle - minstret %s the sum of events 1, 4, 5, 6, 7, 8\n",
        exact ? "equals" : "differs from");
    printf("traps in the loop: %u\n", (unsigned) c[4]);
    printf("taken branches counted: %s\n", c[3] > 0 ? "yes" : "no");
    CSRW(mcountinhibit, 0);
    return exact ? 0 : 1;
}
