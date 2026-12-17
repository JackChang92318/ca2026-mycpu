# T1 Q1 - Second Prediction

## Experimental Parameters

- Original UART_DIVIDER = 24
- New UART_DIVIDER = 48

## Previous Experimental Results

| Configuration | Cycles | Instret | Stall Cycles |
|---|---:|---:|---:|
| SimCtrl | 33624 | 33624 | 0 |
| UART_DIVIDER = 24 | 72094 | 72094 | 0 |

## Prediction and Reasoning

When UART_DIVIDER increases from 24 to 48, the UART transmission speed decreases to half of its original speed.

Based on the previous experimental results, the additional execution cycles introduced by the UART console are calculated as follows.

72094 - 33624 = 38470 cycles

Assuming that the original execution cost remains unchanged and the additional execution cycles are proportional to UART_DIVIDER, the estimated number of cycles is calculated as follows.

33624 + 38470 × (48 / 24) = 110564 cycles

Since the CPU performs busy waiting, it continues to execute and retire polling instructions while waiting for the transmit FIFO to become available.

Therefore, both cycles and instret increase equally, resulting in 0 stall cycles.

## Predicted Results

| Metric | Predicted Value |
|---|---:|
| Cycles | 110564 |
| Instret | 110564 |
| Stall cycles | 0 |
| CPI | 1 |
