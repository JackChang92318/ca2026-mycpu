# T4 Q2 - Experimental Results

The prediction is in `notes/t4-q2.md`, commit 974222e. It was pushed before these runs and is unchanged.

## Commands

```bash
cd ~/ca2026-mycpu/4-pipeline
make software-rv32im_zicsr
make sim VARIANT=Stall ELF=../build/sw/mycpu/rv32im_zicsr/hazq2.elf SIM_ARGS="+retire-log=t4-q2-stall.log +trace=t4-q2-stall.fst"
make sim VARIANT=Forward ELF=../build/sw/mycpu/rv32im_zicsr/hazq2.elf SIM_ARGS="+retire-log=t4-q2-forward.log +trace=t4-q2-forward.fst"
make sim VARIANT=EarlyBranch ELF=../build/sw/mycpu/rv32im_zicsr/hazq2.elf SIM_ARGS="+retire-log=t4-q2-earlybranch.log +trace=t4-q2-earlybranch.fst"
```

## Prediction versus Measurement

Cycles per iteration is the distance between two successive lw records. It is the same for all 999 intervals.

| Variant | Cycles per iteration, predicted | Measured | Total stalls, predicted | Measured | Total flush bubbles, predicted | Measured |
|---|---:|---:|---:|---:|---:|---:|
| Stall | 10 | 10 | 3000 | 3000 | 1998 | 1998 |
| Forward | 7 | 7 | 0 | 0 | 1998 | 1998 |
| EarlyBranch | 7 | 7 | 1000 | 1000 | 999 | 999 |

From the first lw to the last bnez, the loop takes 9998, 6998 and 6999 cycles. Each total is 5000 instructions plus the stalls and flush bubbles. The whole runs take 10311, 7250 and 7221 cycles, which include the startup code and the output.

## Retire Log

One iteration on Stall:

```text
idle 2
pc=8000005c inst=0083a583   lw
pc=80000060 inst=00000013   nop
idle 1
pc=80000064 inst=0065a223   sw
pc=80000068 inst=fff28293   addi
idle 2
pc=8000006c inst=fe0298e3   bnez
```

| Idle cycles before | Stall | Forward | EarlyBranch | Cause |
|---|---:|---:|---:|---|
| lw | 2 | 2 | 1 | Flush after the taken bnez |
| sw | 1 | 0 | 0 | sw waits for a1 |
| bnez | 2 | 0 | 1 | bnez waits for t0 |

## Analysis

The loaded value is available after MEM. On Stall, the sw reads a1 in ID. When it first reaches ID, the lw is still in MEM, so it waits one cycle until the lw is in WB. On Forward and EarlyBranch, the sw needs a1 in EX. The lw is then in WB, and the value is forwarded from MEM/WB without a stall.

The bnez follows the addi directly. Stall waits two cycles until the addi is in WB. Forward needs t0 in EX and takes it from EX/MEM. EarlyBranch compares in ID while the addi is still in EX, so it waits one cycle.

Stall and Forward resolve the branch in EX and lose two fetched instructions. EarlyBranch resolves it in ID and loses one. The last bnez is not taken, so there are 999 flushes. EarlyBranch saves one flush bubble per iteration but pays one stall cycle, so it is as fast as Forward in this loop.

## Waveform

These are the cycles of the sw stall in `t4-q2-stall.fst`. One cycle is 2 ps.

| Time (ps) | ID | Stall | EX | MEM | WB |
|---|---|---:|---|---|---|
| 3829 | nop | 0 | lw | bubble | bubble |
| 3831 | sw | 1 | nop | lw | bubble |
| 3833 | sw | 0 | bubble | nop | lw |
| 3835 | addi | 0 | sw | bubble | bubble |

The sw stays in ID for two cycles instead of one. The bubble made by the stall moves through EX and MEM and appears as `idle 1` in the retire log.
