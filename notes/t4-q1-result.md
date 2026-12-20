# T4 Q1 - Experimental Results

The prediction is in `notes/t4-q1.md`, commit 1d0dd99. It was pushed before this run and is unchanged.

## Configuration and Commands

I used VARIANT=EarlyBranch, I_WAIT=1, D_WAIT=3 and fetchDepth=4. The workload is Dhrystone, rv32im_zicsr, 500 loops.

```bash
cd ~/ca2026-mycpu/4-pipeline
make bench-one I_WAIT=1 D_WAIT=3 VARIANT=EarlyBranch BENCH_OUT=../build/t4-q1.csv
```

I also recorded retire logs of Dhrystone with and without the wait states. The wait-state run printed:

```text
PREDICT T4.Q1: notes/t4-q1.md at 1d0dd99549, pushed
+stamp='... head=1d0dd9954978 nonce=a0da441f27cd pred=T4.Q1@1d0dd99549' +retire-log=t4-q1.log
perf: hpm cycles=613596 instret=243041 events=0,43509,0,35000,23009,23009,289509,28
perf: cycles 613548
perf: instret 243020
check: PASS
cycles=686939 instret=273347
```

## Measurement

The benchmark region is the one used by the table in the README.

| Benchmark region | Baseline | I_WAIT=1, D_WAIT=3 | Change |
|---|---:|---:|---:|
| Cycles | 321538 | 613548 | +292010 |
| Retired instructions | 243020 | 243020 | 0 |
| CPI | 1.323 | 2.525 | +1.202 (+90.8%) |
| DMIPS/MHz x 1000 | 885 | 463 | -47.7% |

The HPM region is slightly larger. I use it for the event analysis because the prediction was made for it.

## Prediction versus Measurement

| HPM region | Baseline | Prediction | Measurement | Measurement - prediction |
|---|---:|---:|---:|---:|
| Cycles | 321582 | 654600 | 613596 | -41004 |
| Retired instructions | 243041 | 243041 | 243041 | 0 |
| hpm1, divider busy | 0 | 0 | 0 | 0 |
| hpm2, taken branches and jumps | 43509 | 43509 | 43509 | 0 |
| hpm3, traps | 0 | 0 | 0 | 0 |
| hpm4, load-use stalls | 35000 | 35000 | 35000 | 0 |
| hpm5, flush bubbles | 43509 | 43509 | 23009 | -20500 |
| hpm6, I-side waits | 0 | 43509 | 23009 | -20500 |
| hpm7, D-side waits | 0 | 289509 | 289509 | 0 |
| hpm8, other | 32 | 32 | 28 | -4 |
| CPI | 1.323 | 2.693 | 2.525 | -0.169 |

The predicted cycle count is 6.7% too high. The measured events add up exactly. hpm2 counts occurrences, so it is not part of the sum:

```text
243041 + 35000 + 23009 + 23009 + 289509 + 28 = 613596
```

## Event-by-event Analysis

### hpm7: D-side waits

The prediction is exact. The region performs 58000 loads and 38503 stores in RAM, and each one holds MEM for three more cycles: 96503 x 3 = 289509.

### hpm5 and hpm6: the redirect penalty

I predicted one flush bubble and one I-side wait for each of the 43509 redirects. I compared the two retire logs instruction by instruction. The region has the same instruction sequence in both, so each redirect can be classified by the instruction before it.

| Instruction before the taken branch or jump | Redirects | Flush bubbles each | I-side waits each |
|---|---:|---:|---:|
| Not a RAM access | 22009 | 1 | 1 |
| A load whose result the branch reads | 1000 | 1 | 1 |
| Any other RAM access | 20500 | 0 | 0 |
| Total | 43509 | 23009 | 23009 |

The last row is the whole difference. There the access is in EX when the branch leaves ID and redirects the fetch unit. Let that be cycle c:

| Cycle | Access | Branch | Target instruction |
|---|---|---|---|
| c | EX | ID, redirects | |
| c+1 | MEM, waits | EX | Request accepted |
| c+2 | MEM, waits | EX, held | Response |
| c+3 | MEM, waits | EX, held | In ID |
| c+4 | MEM, retires | EX | ID, leaves for EX |
| c+5 | | MEM, retires | EX |
| c+6 | | | MEM, can retire |

Without the access, ID would pass on a flush bubble in c+1 and an I-side wait bubble in c+2. Here EX is occupied in those cycles, so neither bubble enters the pipeline. The refetch finishes while the data access is waiting, and only hpm7 counts these cycles.

The log shows this for a store followed by a jump. No idle line separates the jump from its target:

```text
idle 3
pc=80000854 inst=01712e23 next=80000858 ... mem=w:803fff6c:4:00000001
pc=80000858 inst=cadff0ef next=80000504 ... mem=-
pc=80000504 inst=ff010113 next=80000508 ... mem=-
```

When the instruction before the jump is not a RAM access, both bubbles are visible:

```text
pc=80000b2c inst=fe0718e3 next=80000b30 ... mem=-
pc=80000b30 inst=00008067 next=8000084c ... mem=-
idle 2
pc=8000084c inst=04010593 next=80000850 ... mem=-
```

In the 1000 load-dependent cases, the branch must stay in ID until the load has finished waiting. It redirects after the data wait, so nothing hides the penalty.

The prediction noted that data waits could overlap other stalls. My error was to assume that this would not hide redirect waits.

### hpm4: load-use stalls

The count is unchanged at 35000. The extra cycles of a load are D-side waits while the load is in MEM. The load-use bubbles that follow it are the same as in the baseline.

### hpm8: other

Four redirects in the region go to a `csrr`, which must wait in ID until the older instructions have committed. In the baseline this costs one "other" cycle after the flush bubble. With I_WAIT=1, the `csrr` reaches ID one cycle later, so an I-side wait takes the place of that cycle. Both logs show two idle cycles at each of these four places, which explains the change from 32 to 28.

### Total difference

```text
-20500 - 20500 - 4 = -41004
```

## Fetch Depth and Throughput

With I_WAIT=w, a request accepted in cycle t is answered in t+w. The queue is registered, so the instruction is in ID in t+w+1. Its place is free for a new request in t+w+2. One request per cycle therefore needs:

```text
minimum fetchDepth = I_WAIT + 2
```

For I_WAIT=1 this is 3, so the configured depth of 4 is enough. The same depth is just enough for I_WAIT=2, while I_WAIT=3 would need 5.

hpm6 agrees with this. All 23009 I-side waits follow a redirect. The other 199532 instructions in the region have no additional idle cycles apart from their own D-side waits. If the depth were too small, I-side waits would also appear in straight-line code.

## Conclusion

The wait states raise the Dhrystone CPI from 1.323 to 2.525. Data waits cause almost all of the increase, with 289509 of the 292014 additional cycles in the HPM region. The remaining 2505 cycles are the 23009 new I-side waits minus the 20500 hidden flush bubbles and the four "other" cycles.

The better estimate for this configuration is hpm5 = hpm6 = hpm2 - H, where H = 20500 is the number of redirects that directly follow a RAM access on which the branch does not depend.
