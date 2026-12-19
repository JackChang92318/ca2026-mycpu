# T3 Q1 - Experimental Results

## Measurements and comparison

The prediction and program were pushed in [d3e674f](https://github.com/JackChang92318/ca2026-mycpu/commit/d3e674f5908bf747359c58d731903ee5cf59c724) before this run. The original prediction is retained above.

### Configuration and command

I used PERIOD=1000, TICKS=6, DIV_LATENCY=34 and TICK_DIVISOR=1. The checksum loop executes 3,000 unsigned divisions by a volatile divisor whose value is 7.

```bash
cd ~/ca2026-mycpu/3-csr-trap
set -o pipefail
make sim DIV_LATENCY=34 TICK_DIVISOR=1 \
SBT="sbt -Dmycpu.testJobs=1" \
ELF=../build/sw/mycpu/rv32im_zicsr/irqdiv.elf \
SIM_ARGS="+retire-log=t3-q1.log +trace=t3-q1.fst" \
2>&1 | tee ../build/t3-q1.out
echo "Test exit code=$?"
```

```text
checksum: 88080046
ticks: 6
wfi: 2 more ticks, woken at least twice
mie: 00000000, mip.MTIP: 1, bad causes: 0
perf: 6 of 8 ticks landed in the checksum
cycles=145553 instret=40554
Test exit code=0
```

### Three timer interrupts

I reconstructed cycle numbers from the retire log, starting the first instruction at cycle 0. Each instruction or trap record consumes one cycle, and an `idle N` record consumes N cycles. This gives exactly 145,553 cycles and 40,554 retired instructions.

The low-half mtime reads independently confirm this numbering. At cycles 59, 1098 and 2137, they return 59, 1098 and 2137. The program does not write mtime. With TICK_DIVISOR=1, mtime advances once per cycle.

| Interrupt | Cycle compare was set | mtimecmp | Cycle mtime reached mtimecmp | Interrupt cycle | Log line | Instruction interrupted |
|---|---:|---:|---:|---:|---:|---|
| 1 | 69 | 1059 | 1059 | 1059 | 367 | 0x80000248, divu a4,a5,a4 |
| 2 | 1108 | 2098 | 2098 | 2098 | 710 | 0x80000248, divu a4,a5,a4 |
| 3 | 2147 | 3137 | 3137 | 3137 | 1053 | 0x80000248, divu a4,a5,a4 |

The following are the exact interrupt records, in the same order as the table.

```text
pc=80000248 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
pc=80000248 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
pc=80000248 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
```

The interrupt records contain inst=00000000 because they describe trap entry. The actual instruction at that PC is 02e7d733, or `divu a4,a5,a4`, as shown by its later retirement. Each interrupt has cause 0x80000007, mtval=0 and handler PC 0x80000044. The interrupted DIVU does not retire or write its result in the trap cycle.

### Exercise 3.9 — canceling and restarting a division

For the first interrupt, the instruction at 0x80000244 retires at cycle 1057. The DIVU request starts at cycle 1058. At cycle 1059, the timer interrupt cancels that attempt and saves the DIVU PC in mepc. Therefore, one waiting cycle of that attempt is lost. The trap-entry cycle is counted separately.

```text
pc=80000244 inst=011787b3 next=80000248 rd=15 val=5a1900eb mem=- csr=- trap=- halt=0 mip=-
idle 1
pc=80000248 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
```

The handler's mret retires at cycle 1127 and returns to 0x80000248. A fresh division starts at cycle 1128 and retires at cycle 1162 with result 0x0cdf0021. Its response delay is 1162 - 1128 = 34 cycles. Counting both the request cycle and retirement cycle, the instruction occupies 35 cycles and contributes 34 cycles to cycles minus instret.

```text
pc=800000d0 inst=30200073 next=80000248 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
idle 34
pc=80000248 inst=02e7d733 next=8000024c rd=14 val=0cdf0021 mem=- csr=- trap=- halt=0 mip=-
pc=8000024c inst=0097d693 next=80000250 rd=13 val=002d0c80 mem=- csr=- trap=- halt=0 mip=-
```

All six interrupts during the checksum cancel a division in progress.

| Interrupt | Original request cycle | Interrupt cycle | Lost waiting cycles | mret cycle | New request cycle | DIVU retirement cycle | Response delay |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1058 | 1059 | 1 | 1127 | 1128 | 1162 | 34 |
| 2 | 2094 | 2098 | 4 | 2166 | 2167 | 2201 | 34 |
| 3 | 3133 | 3137 | 4 | 3205 | 3206 | 3240 | 34 |
| 4 | 4172 | 4176 | 4 | 4244 | 4245 | 4279 | 34 |
| 5 | 5211 | 5215 | 4 | 5283 | 5284 | 5318 | 34 |
| 6 | 6250 | 6254 | 4 | 6313 | 6314 | 6348 | 34 |

The six canceled attempts lose 1 + 4 + 4 + 4 + 4 + 4 = 21 waiting cycles. Every restarted DIVU has the full 34-cycle response delay. This matches the prediction that interruption discards the in-progress division and mret restarts the same instruction.

### Exercise 3.10 — WFI wait and wake-up

After the checksum, the program clears mstatus.MIE and waits with MTIE still enabled. The first WFI starts at cycle 140018. Its 985 idle cycles end when mtime reaches mtimecmp=141003, and the WFI retires at cycle 141003. The instruction at 0x800002e8 then enables MIE at cycle 141004. The pending interrupt is taken at cycle 141005, before the instruction at 0x800002ec.

```text
pc=800002e0 inst=00800693 next=800002e4 rd=13 val=00000008 mem=- csr=- trap=- halt=0 mip=-
idle 985
pc=800002e4 inst=10500073 next=800002e8 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=800002e8 inst=3006a073 next=800002ec rd=0 val=00000000 mem=- csr=300:00001888 trap=- halt=0 mip=00000080
pc=800002ec inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
```

The WFI record's mip field is the saved value from before the wait. Its "-" therefore does not mean the timer is still clear at wake-up.

| WFI | First waiting cycle | Cycle mtime reached mtimecmp | WFI retirement cycle | Idle cycles | MIE enable cycle | Interrupt cycle |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 140018 | 141003 | 141003 | 985 | 141004 | 141005 |
| 2 | 141076 | 142041 | 142041 | 965 | 142042 | 142043 |

The two WFIs contribute 985 + 965 = 1,950 waiting cycles. WFI can wake with global MIE clear, but the handler begins only after the program enables MIE. Each WFI itself retires once.

### Whole-run cycle accounting

I decoded all completed DIV, DIVU, REM and REMU records and reconstructed their operands from register writes. There are 3,030 completed operations, all ordinary cases. None divides by zero or triggers signed overflow. Every completed operation is preceded by exactly 34 idle cycles.

| Completed operation | PC | Count |
|---|---|---:|
| Checksum DIVU | 0x80000248 | 3000 |
| Formatting REMU | 0x80000c7c | 15 |
| Formatting DIVU | 0x80000c94 | 15 |
| Total | | 3030 |

| Cause of cycles without retirement | Calculation | Cycles |
|---|---|---:|
| Completed ordinary divisions and remainders | 3030 × 34 | 103020 |
| Completed special cases | 0 × 1 | 0 |
| Canceled division attempts | 1 + 5 × 4 | 21 |
| WFI waits | 985 + 965 | 1950 |
| Trap entry | 8 × 1 | 8 |
| Total | | 104999 |

```text
cycles - instret
= 145553 - 40554
= 104999
= 103020 + 21 + 1950 + 8
```

The log contains 40,562 instruction-or-trap records, including eight interrupt records, and 104,991 idle cycles. Thus 40,562 + 104,991 = 145,553 cycles and 40,562 - 8 = 40,554 retired instructions. All idle intervals belong to the categories above.

The prediction's 102,000 waiting cycles for the 3,000 checksum divisions are confirmed. The remaining 2,999 cycles consist of 1,020 waiting cycles from formatting divisions and remainders, 21 lost division cycles, 1,950 WFI wait cycles and eight trap cycles. The checksum and the predicted six interrupts during computation and eight in total also match. The final printed pending MTIP occurs with interrupts disabled and does not add a ninth trap.
