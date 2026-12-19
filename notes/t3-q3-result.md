# T3 Q3 - Experimental Results

## Configuration and prediction

The program and prediction were committed in [c0a0be3](https://github.com/JackChang92318/ca2026-mycpu/commit/c0a0be3bda0d27a29b1c4572c201b35799e96050) before the runs.
The original prediction remains in [notes/t3-q3.md](https://github.com/JackChang92318/ca2026-mycpu/blob/c0a0be3bda0d27a29b1c4572c201b35799e96050/notes/t3-q3.md).
Both runs use ARCH=rv32im_zicsr, DIV_LATENCY=34 and TICK_DIVISOR=1.
FREEZE_LATE selects whether the final freeze precedes or follows one NOP.

## Commands

From the repository root, the two software builds are

```bash
make -C software ownperf ARCH=rv32im_zicsr \
BUILD=../build/t3-q3-early CFLAGS_ownperf="-DFREEZE_LATE=0"

make -C software ownperf ARCH=rv32im_zicsr \
BUILD=../build/t3-q3-late CFLAGS_ownperf="-DFREEZE_LATE=1"
```

The simulation commands are

```bash
cd ~/ca2026-mycpu/3-csr-trap
set -o pipefail

make sim DIV_LATENCY=34 TICK_DIVISOR=1 \
SBT="sbt -Dmycpu.testJobs=1" \
ELF=../build/t3-q3-early/sw/mycpu/rv32im_zicsr/ownperf.elf \
SIM_ARGS="+retire-log=t3-q3-early.log" \
2>&1 | tee ../build/t3-q3-early.out
echo "Test exit code=$?"

make sim DIV_LATENCY=34 TICK_DIVISOR=1 \
SBT="sbt -Dmycpu.testJobs=1" \
ELF=../build/t3-q3-late/sw/mycpu/rv32im_zicsr/ownperf.elf \
SIM_ARGS="+retire-log=t3-q3-late.log" \
2>&1 | tee ../build/t3-q3-late.out
echo "Test exit code=$?"
```

## Prediction compared with measurement

| Counter | Early prediction | Early measured | Late prediction | Late measured |
|---|---:|---:|---:|---:|
| mcycle | 337 | 337 | 338 | 338 |
| minstret | 65 | 65 | 66 | 66 |
| Event 1 / mhpmcounter3 | 272 | 272 | 272 | 272 |
| Event 2 / mhpmcounter4 | 9 | 9 | 9 | 9 |
| Event 3 / mhpmcounter5 | 0 | 0 | 0 | 0 |
| Event 4 / mhpmcounter6 | 0 | 0 | 0 | 0 |
| Event 5 / mhpmcounter7 | 0 | 0 | 0 | 0 |
| Event 6 / mhpmcounter8 | 0 | 0 | 0 | 0 |
| Event 7 / mhpmcounter9 | 0 | 0 | 0 | 0 |
| Event 8 / mhpmcounter10 | 0 | 0 | 0 | 0 |

Every measured counter matches its prediction.
Both versions print work=00000477, or 1143, and return exit code 0.

The eight ordinary DIVU operations contribute 8 * 34 = 272 waiting cycles.
The early region retires 62 instructions in own_work, plus its call, the MV and the final freeze CSRW, giving 65 instructions.
Thus mcycle=65+272=337.
The partition holds exactly in both versions.

```text
Early: 337 - 65 = 272
Late:  338 - 66 = 272

event 1 + event 4 + event 5 + event 6 + event 7 + event 8
= 272 + 0 + 0 + 0 + 0 + 0
= 272
```

## Taken branches and jumps

The trace confirms one JAL at 0x80000128, seven taken BNEs at 0x80000070 and one RET at 0x80000074.
The BNE runs at cycles 110, 151, 192, 233, 274, 315, 356 and 397.
The first seven go to 0x80000058, while the eighth falls through to 0x80000074.
Therefore event 2=1+7+1=9.
The read of mhpmcounter4 at cycle 408 returns 00000009 in both logs.

## Moving the freeze one instruction later

Cycle numbers start with the first instruction at cycle 0.

| Cycle | Early version | Late version |
|---|---|---|
| 63 | Release counters at 0x80000124 | Release counters at 0x80000124 |
| 64 | JAL into own_work | JAL into own_work |
| 398 | RET to main | RET to main |
| 399 | MV of the result | MV of the result |
| 400 | CSRW freezes counters | NOP retires while counters run |
| 401 | NOP retires while counters are frozen | CSRW freezes counters |
| 402 | mcycle read returns 337 | mcycle read returns 338 |
| 404 | minstret read returns 65 | minstret read returns 66 |

The release instruction uses the old inhibited state and is excluded.
The freeze instruction uses the old enabled state and is included.
The early interval therefore covers cycles 64 through 400, or 337 cycles.
The late interval covers cycles 64 through 401, or 338 cycles.

The added counted NOP retires normally and is neither a branch, a trap nor a waiting cycle.
Only mcycle and minstret increase, each by one; all eight events stay unchanged.
Because the counters are frozen before they are read, the different read cycles do not introduce an offset between mcycle and minstret.

Early trace excerpt

```text
pc=8000012c inst=00050593 next=80000130 rd=11 val=00000477 mem=- csr=- trap=- halt=0 mip=-
pc=80000130 inst=32041073 next=80000134 rd=0 val=00000000 mem=- csr=320:000007fd trap=- halt=0 mip=-
pc=80000134 inst=00000013 next=80000138 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=80000138 inst=b00027f3 next=8000013c rd=15 val=00000151 mem=- csr=- trap=- halt=0 mip=-
pc=80000140 inst=b02027f3 next=80000144 rd=15 val=00000041 mem=- csr=- trap=- halt=0 mip=-
```

Late trace excerpt

```text
pc=8000012c inst=00050593 next=80000130 rd=11 val=00000477 mem=- csr=- trap=- halt=0 mip=-
pc=80000130 inst=00000013 next=80000134 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=80000134 inst=32041073 next=80000138 rd=0 val=00000000 mem=- csr=320:000007fd trap=- halt=0 mip=-
pc=80000138 inst=b00027f3 next=8000013c rd=15 val=00000152 mem=- csr=- trap=- halt=0 mip=-
pc=80000140 inst=b02027f3 next=80000144 rd=15 val=00000042 mem=- csr=- trap=- halt=0 mip=-
```

## Measured region versus whole program

Both whole runs report cycles=12639 and instret=11075.
The NOP executes in both versions; moving the freeze changes whether it belongs to the measured interval.
In these runs, exchanging the two adjacent instructions leaves the whole-program counts unchanged.
The whole-run difference, 12639-11075=1564, includes division waits in formatting code as well as those in own_work, so it is larger than the measured region's 272 cycles.
