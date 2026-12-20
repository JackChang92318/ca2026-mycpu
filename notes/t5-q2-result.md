# T5 Q2 — Four RAM wait states

I ran `qrcode-table-M` on Forward with `rv32im_zicsr`, synchronous reads, DIV_LATENCY=34 and TICK_DIVISOR=1. The [prediction](t5-q2.md) was pushed in `f6c85202e1` before the run. All ten rows in `build/t5-q2.csv` reported exit 0.

## Prediction and measurement

With RAM_WAIT=4, the HPM region took **3,687,634 cycles for 637,732 retired instructions**, or **5.782 CPI**. That is 3.183 times the baseline cycle count and 13.11% below my prediction.

| HPM metric | Wait 0 | Predicted wait 4 | Measured wait 4 | Measured minus predicted |
|---|---:|---:|---:|---:|
| Cycles | 1,158,528 | 4,244,172 | 3,687,634 | −556,538 |
| Retired instructions | 637,732 | 637,732 | 637,732 | 0 |
| CPI | 1.817 | 6.655 | 5.782 | −0.873 |
| 1 Divider busy | 92,548 | 92,548 | 92,548 | 0 |
| 2 Taken branch or jump | 83,770 | 83,770 | 83,770 | 0 |
| 3 Trap | 0 | 0 | 0 | 0 |
| 4 Load-use stall | 43,225 | 43,225 | 43,225 | 0 |
| 5 Flush bubble | 167,540 | 167,540 | 167,540 | 0 |
| 6 I-side wait | 83,770 | 2,634,698 | 2,078,194 | −556,504 |
| 7 D-side wait | 133,679 | 668,395 | 668,395 | 0 |
| 8 Other | 34 | 34 | 0 | −34 |

The ordinary benchmark region recorded 3,687,584 cycles and 637,716 instructions. Its CPI also rounds to 5.782. The whole run recorded 18,676,508 cycles and 3,217,207 instructions (CPI 5.805). I used the HPM region throughout the comparison.

## Where the cycles went

Events 1–5 stayed constant. The divider latency and workload were unchanged. The core retired the same number of taken branches and jumps, took no traps, and lost the same number of cycles to load-use hazards and flushes. Event 5 remained twice event 2. Events 2 and 3 count occurrences and are excluded from the [cycle partition](../docs/hpm-events.md).

Event 7 matched exactly. The 98,639 loads and 35,040 stores account for 133,679 RAM accesses. Each cost five cycles instead of one, adding 534,716 cycles.

Event 6 added 1,994,424 cycles. I had added four cycles per retired instruction, or 2,550,928 cycles. Retired instructions are only a proxy for fetch requests, since redirects can discard fetched instructions. Also, the [pipeline](../4-pipeline/src/main/scala/mycpu/pipeline/CPU.scala) counts an instruction-wait bubble when it reaches the counting stage. A pending instruction read can overlap a MEM stall. The same cycle cannot be charged to both events 6 and 7. The waveform shows concurrent reads, but it cannot quantify the share of the error due to overlap or redirects.

Event 8 fell from 34 to zero. Longer fetch gaps could hide serialization delays that previously produced separate bubbles. The totals cannot identify those 34 individual cycles.

The change from baseline balances exactly.

```text
1,158,528 + 1,994,424 + 534,716 − 34 = 3,687,634 cycles
```

## AXI read timing

![GTKWave showing the data master above the instruction master](t5-q2-waveform.webp)

The upper five signals below clock belong to d_master and the lower five to i_master. The table marks the start of each handshake window in q2-long.fst. ARVALID and ARREADY are both high in the AR window. The [master](../5-soc/src/main/scala/mycpu/soc/Axi4LiteMaster.scala) ties RREADY high, so RVALID identifies the R window. Corresponding sampling edges are five clock periods apart.

| Read | AR address | AR window starts | R window starts | R data | Delay |
|---|---|---:|---:|---|---:|
| Instruction fetch | 0x800000CC | 83,605 ps | 83,615 ps | 0x6A8010EF | 5 cycles |
| Data load | 0x803FFF80 | 83,611 ps | 83,621 ps | 0x80002F5C | 5 cycles |

Both delays are 10 ps / 2 ps = 5 cycles, comprising one synchronous RAM cycle and four added wait states. At 83,615 ps the fetch response coincides with the next instruction request for 0x800000D0. The data read is still outstanding at that point.

I limited the separate trace run to 100,000 cycles (17,255 retired instructions, timeout 124). This excerpt illustrates RAM timing during the QR program. Its position within the table-M HPM region was not verified.
