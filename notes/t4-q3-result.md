# T4 Q3 - Experimental Results

The prediction is in `notes/t4-q3.md`, commit 0ec44d1. It was pushed before these runs and is unchanged.

## Commands

```bash
cd ~/ca2026-mycpu/4-pipeline
make software-rv32im_zicsr
for v in Stall Forward EarlyBranch; do n=${v,,}; make sim VARIANT=$v ELF=../build/sw/mycpu/rv32im_zicsr/csrq3.elf SIM_ARGS="+retire-log=t4-q3-$n.log +trace=t4-q3-$n.fst" > ../build/t4-q3-$n.out 2>&1; done
```

## Prediction versus Measurement

Cycles per iteration is the distance between two successive csrr records. It is the same for all 999 intervals.

| Variant | Cycles, predicted | Measured | CPI, predicted | Measured |
|---|---:|---:|---:|---:|
| Stall | 10 | 10 | 2.50 | 2.50 |
| Forward | 8 | 8 | 2.00 | 2.00 |
| EarlyBranch | 9 | 9 | 2.25 | 2.25 |

The whole runs take 10307, 8250 and 9220 cycles for 4143 instructions, which include the startup code and the output.

## Retire Log

One iteration on EarlyBranch:

```text
idle 2
pc=80000054 inst=b03025f3   csrr
idle 2
pc=80000058 inst=00658e33   add
pc=8000005c inst=fff28293   addi
idle 1
pc=80000060 inst=fe029ae3   bnez
```

| Idle cycles before | Stall | Forward | EarlyBranch |
|---|---:|---:|---:|
| csrr | 2 | 2 | 2 |
| add | 2 | 2 | 2 |
| bnez | 2 | 0 | 1 |

The log gives only the number of idle cycles. Their causes follow from the pipeline rules. Before the csrr, Stall and Forward have two flush bubbles. EarlyBranch has one flush bubble and one "other" cycle.

## The "other" Cycles of a csrr

A csrr waits in ID until EX and MEM are empty. After a taken bnez, the flush already covers part of this wait. On Stall and Forward, the bnez is in WB when the csrr reaches ID, so there is no extra wait. On EarlyBranch, it is still in MEM, so the csrr waits one cycle.

No younger instruction leaves ID while the csrr is in EX or MEM. This costs two cycles on every variant. Each csrr in this loop therefore costs 2, 2 and 3 "other" cycles on Stall, Forward and EarlyBranch. The first csrr follows an li instead of a taken bnez, so it waits two cycles in ID on every variant.

EarlyBranch is slower than Forward here. It saves one flush bubble, but pays one stall cycle for the bnez and one more "other" cycle before the csrr.

## The Younger Instruction

The add reads a1, the result of the csrr. It waits in ID until the csrr has left MEM, which is when the csrr commits. By then the csrr is in WB and the value is available, so the data dependency adds no further wait.

This is not a load-use stall. A load-use stall depends on the registers that the younger instruction reads. Here any instruction after the csrr would wait the same two cycles, even if it did not read a1. The cause is serialization, so the cycles are counted as "other" (hpm8) and not as load-use stalls (hpm4).
