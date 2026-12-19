## Measurements and comparison

The prediction was pushed in [26ab5208acf3](https://github.com/JackChang92318/ca2026-mycpu/commit/26ab5208acf3) before the run. The simulation stamp identifies pred=T3.Q2@26ab5208ac. I retained the original prediction above.

### Commands

Both configurations use the original irqtrap with PERIOD=1500 and DIV_LATENCY=34. The baseline used TICK_DIVISOR=1. For the assigned value, I ran

```bash
cd ~/ca2026-mycpu/3-csr-trap
set -o pipefail

make sim DIV_LATENCY=34 TICK_DIVISOR=53 \
SBT="sbt -Dmycpu.testJobs=1" \
ELF=../build/sw/mycpu/rv32im_zicsr/irqtrap.elf \
SIM_ARGS="+retire-log=t3-q2-53.log" \
2>&1 | tee ../build/t3-q2-53.out

make sim DIV_LATENCY=34 TICK_DIVISOR=53 \
SBT="sbt -Dmycpu.testJobs=1" \
ELF=../build/sw/mycpu/rv32im_zicsr/perf.elf \
2>&1 | tee ../build/t3-q2-perf-53.out

make cosim-programs DIV_LATENCY=34 TICK_DIVISOR=53 \
SBT="sbt -Dmycpu.testJobs=1" \
2>&1 | tee ../build/t3-q2-cosim-53.log
```

All three commands returned exit code 0.

### irqtrap results

| Measurement | Tick divisor 1 | Tick divisor 53 |
|---|---:|---:|
| Cycles | 35528 | 639990 |
| Instret | 31550 | 480084 |
| Cycles minus instret | 3978 | 159906 |
| First WFI idle cycles | 1485 | 79451 |
| Second WFI idle cycles | 1465 | 79427 |
| Total WFI idle cycles | 2950 | 158878 |
| Interrupts inside checksum | 6 | 0 |
| Total timer interrupts | 8 | 8 |

The rounded prediction of approximately 640000 cycles exceeds the measurement by 10 cycles, about 0.00156%. The unrounded estimate of 640013 exceeds it by 23 cycles.

The checksum remains 88080046. The output still reports ticks=6, two additional WFI ticks, at least two wake-ups, mie=00000000, mip.MTIP=1 and bad causes=0. The timing-dependent line changes from "6 of 8" to "0 of 8 ticks landed in the checksum".

With divisor 53, the checksum finishes at cycle 27082, before the first interrupt at cycle 79553. The first six interrupts therefore arrive while main polls ticks at PC 0x80000264.

| Timer interrupt | Cycle with divisor 53 |
|---|---:|
| 1 | 79553 |
| 2 | 159053 |
| 3 | 238553 |
| 4 | 318053 |
| 5 | 397553 |
| 6 | 477053 |
| 7 | 556979 |
| 8 | 636479 |

Successive interrupts within the first six are 1500 * 53 = 79500 cycles apart. The two WFI wake-ups are also 79500 cycles apart. Their waits are shorter than a full period because instructions execute between timer rearming and reaching WFI.

| WFI | First idle cycle | Wake and retirement cycle | Idle cycles | Interrupt cycle |
|---|---:|---:|---:|---:|
| 1 | 477526 | 556977 | 79451 | 556979 |
| 2 | 557050 | 636477 | 79427 | 636479 |

WFI wakes with global MIE clear. The next instruction enables MIE, and the pending interrupt is then taken before the following instruction.

### Explaining the cycle increase

Both runs have 30 completed formatting divisions and remainders, each contributing 34 waiting cycles, and eight trap-entry cycles. Their exact cycle differences are

```text
Divisor 1
35528 - 31550 = 3978
              = 30 * 34 + 2950 + 8

Divisor 53
639990 - 480084 = 159906
                = 30 * 34 + 158878 + 8

Increase in total cycles
639990 - 35528 = 604462
               = (480084 - 31550) + (158878 - 2950)
               = 448534 + 155928
```

The additional retired instructions mainly come from polling until the sixth interrupt. The extra WFI cycles do not retire instructions.

The timeline also explains the estimate based on eight timer periods. The first deadline has a 53-cycle initial offset. Printing ticks and rearming before the first WFI add an effective 424-cycle gap after the sixth deadline, and 3513 cycles remain from the final WFI retirement to the end.

```text
639990 = 53 + 8 * 1500 * 53 + 424 + 3513
```

The timer slows down while ordinary CPU instructions retain their speed. Computation overlaps the timer intervals, so the whole default cycle count is not multiplied by 53.

### perf and co-simulation

Every line printed by perf is unchanged. The work result remains 50cc2483, mcycle=3552, minstret=1410, event 1=2142 and event 2=128. Events 3 through 8 remain zero. The partition holds exactly, 3552 - 1410 = 2142. Whole-run counts remain 17028 cycles and 12846 retired instructions.

The perf program measures CPU work without waiting for the timer or enabling timer interrupts. Changing the timer tick divisor therefore leaves these measurements unchanged.

All 16 programs passed co-simulation with divisor 53. The irqtrap comparison reports 480092 records in 639990 cycles, including eight trap records, and 159898 cycles without a record. Thus 480092 - 8 = 480084 instructions retired. The golden model uses observed pending-interrupt state and sampled timer and counter values while checking architectural effects. It can therefore agree with the changed interrupt timing.
