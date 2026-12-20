# T5 Q3 — RAM and VGA palette stores

I pushed the [prediction](t5-q3.md) and [store loop](../software/programs/storeq3/main.c) in `0d3095f` before the simulation. Both measured loop costs matched the prediction.

| Destination | 100 stores | 1,100 stores | Difference | Predicted cycles/store | Measured cycles/store |
|---|---:|---:|---:|---:|---:|
| RAM, 0x80001E20 | 719 | 7,719 | 7,000 | 7 | 7 |
| VGA palette entry 0, 0x20000040 | 819 | 8,819 | 8,000 | 8 | 8 |

I divided each difference by 1,000. Each additional iteration executes one store, one decrement and one taken branch. Both runs end with one non-taken branch. The fitted intercept is 19 cycles for each destination. The complete simulation took 26,292 cycles and retired 10,463 instructions, including startup and printing.

## One VGA write

![VGA palette writes at the data master](t5-q3-waveform.webp)

The table uses the start of each signal window. One clock period is 2 ps.

| Cycle | Start (ps) | AWVALID | AWREADY | WVALID | WREADY | BVALID | BREADY |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 21,187 | 1 | 1 | 1 | 1 | 0 | 1 |
| 1 | 21,189 | 0 | 0 | 0 | 0 | 0 | 1 |
| 2 | 21,191 | 0 | 0 | 0 | 0 | 1 | 1 |

In cycle 0 the address and data transfer together. The address is 0x20000040 and the data is 0x00123456. In cycle 1, MemPortSlave presents the buffered request to the VGA, which accepts it and answers immediately. The shell registers that response. In cycle 2, BVALID and BREADY complete the write response. The device-side step is inferred from the RTL. The trace shows the master-side handshakes.

The next AW and W transfers start at 21,203 ps. The spacing is (21,203 − 21,187) / 2 = 8 cycles, matching the loop measurement. The B response starts at 21,207 ps, again two cycles after AW and W.

## Why VGA costs one extra cycle

The crossbar routes AW and W to the selected slave and returns B to the requesting master without adding a registered stage. With RAM_WAIT=0, Axi4LiteRam returns B one cycle after accepting AW and W. The VGA path through MemPortSlave takes two cycles. The extra cycle explains the measured difference between the two otherwise identical loops. The loop totals alone do not independently verify the predicted breakdown of branch and fetch penalties.

## Reproduction from the repository root

```sh
make -C software storeq3 ARCH=rv32im_zicsr
make -C 5-soc sim VARIANT=Forward RAM_WAIT=0 SYNC_READ=1 \
  DIV_LATENCY=34 TICK_DIVISOR=1 \
  ELF=../build/sw/mycpu/rv32im_zicsr/storeq3.elf \
  SIM_ARGS="+trace=q3.fst +trace-start=0"
```
