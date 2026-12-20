# T5 Q1 - AXI Bus Measurements

## Prediction and Run

The original prediction was pushed before the benchmark in commit
[9a107c6](https://github.com/JackChang92318/ca2026-mycpu/blob/9a107c6062002af7d73598e4f1e78e508e5b5367/notes/t5-q1.md).
It remains unchanged. This file records the later measurement and comparison.

Student P76151068: qrcode-table-L, Forward, compared with EarlyBranch.
Both use rv32im_zicsr, SYNC_READ=1, RAM_WAIT=0, DIV_LATENCY=34,
TICK_DIVISOR=1 and no mutant.

```bash
cd ~/ca2026-mycpu/5-soc
set -o pipefail
make bench RAM_WAIT=0 SYNC_READ=1 \
  DIV_LATENCY=34 TICK_DIVISOR=1 MUTANT= \
  SBT="sbt -Dmycpu.testJobs=1" \
  2>&1 | tee ../build/t5-bench.log
```

The run completed with exit code 0 and wrote build/bench/t5.csv:
six configurations, 60 data rows and one header. The configurations
are Stall, Forward and EarlyBranch, each with rv32i_zicsr and
rv32im_zicsr. All 60 rows have program exit 0 and satisfy the HPM
partition identity.

## Prediction Against Measurement

These are HPM-region counts, not whole-program totals.

| HPM value | Forward predicted | Forward measured | EarlyBranch predicted | EarlyBranch measured |
|---|---:|---:|---:|---:|
| instret | 630138 | 630138 | 630138 | 630138 |
| event 1: divider busy | 92174 | 92174 | 92174 | 92174 |
| event 2: taken branch/jump | 83410 | 83410 | 83410 | 83410 |
| event 3: trap taken | 0 | 0 | 0 | 0 |
| event 4: load-use stall | 43334 | 43334 | 106436 | 106436 |
| event 5: flush bubble | 166820 | 166820 | 83410 | 75559 |
| event 6: instruction wait | 83410 | 83410 | 83410 | 83410 |
| event 7: data wait | 130082 | 130082 | 130082 | 130082 |
| event 8: other | 34 | 34 | 35 | 34 |
| hpm_cycles | 1145992 | 1145992 | 1125685 | 1117833 |
| hpm_cycles / hpm_instret | 1.819 | 1.819 | 1.786 | 1.774 |

Forward matches the numerical prediction exactly. EarlyBranch is 7852
cycles below its prediction, about 0.698% of the predicted count.
Its entire difference is 7851 fewer flush bubbles and one fewer Other
cycle; no other predicted HPM value changes.

## What the Bus Adds

The T4 retire-log count was 96262 RAM loads plus 33820 RAM stores,
with no device accesses in this region. At RAM_WAIT=0, RAM replies
one cycle after AR or the completed AW/W pair. Both variants therefore
add exactly 130082 data-wait cycles, as predicted.

Sequential instruction reads still sustain one word per cycle. The
measured 83410 instruction-wait cycles match the 83410 taken branches
and jumps in each variant. This supports the model of one extra
exposed refetch cycle per redirect for this workload; it is not an
extra cycle for every retired instruction.

## Why EarlyBranch Beats the Additive Estimate

The following is an explanation from the pipeline control logic,
not a claim that individual lost bubbles were measured in a waveform.

EarlyBranch redirects from ID. If an older memory instruction enters
MEM while that branch enters EX, the RAM request can hold MEM for a
cycle. EX then holds its branch rather than accepting the flush
bubble offered by ID. The memory wait and the otherwise visible flush
cost overlap, so adding both costs independently overestimates time.
The measured net reduction in event 5 is 83410 - 75559 = 7851 cycles.
The data-wait cycles are already counted in event 7.

Forward redirects only when its branch can leave EX for MEM, after an
older memory access can leave. Its measured flush count remains
166820, matching the two-bubble T4 baseline.

EarlyBranch's Other count falls from 35 to 34. The same 35-to-34 change
occurs across all eight QR table/bitwise workloads in the T4/T5 data.
Other includes pipeline fill and CSR serialization overhead. This
uniform change is consistent with different boundary timing around
the counter reads rather than the QR computation; this attribution
is an inference. These benchmark totals do not identify its exact
clock edge. The measured one-cycle difference is included explicitly
in the accounting below.

## Cycle Accounting and Comparison

```text
Forward:
1145992 = 630138 + 92174 + 43334 + 166820 + 83410 + 130082 + 34

EarlyBranch:
1117833 = 630138 + 92174 + 106436 + 75559 + 83410 + 130082 + 34

EarlyBranch prediction error:
1125685 - 1117833 = (83410 - 75559) + (35 - 34) = 7852

T5 minus T4:
Forward:     1145992 - 932500 = 213492 = 130082 + 83410
EarlyBranch: 1117833 - 912193 = 205640 = 130082 + 83410 - 7851 - 1
```

Events 2 and 3 are diagnostic counts and are not added again.
EarlyBranch uses 28159 fewer measured-region cycles than Forward,
a 2.457% reduction at the same 630138 instructions. The prediction
expected a 20307-cycle advantage; the extra 7852 comes from the
measured overlap and Other differences above.

The CSV's ordinary marker/performance region has 630122 instructions:
Forward cycles=1145968, CPI=1.819; EarlyBranch cycles=1117811,
CPI=1.774. Whole-run totals are Forward 5920339 cycles/3217141
instructions and EarlyBranch 5758403 cycles/3217163 instructions.
These different measurement regions must not be mixed in one budget.
