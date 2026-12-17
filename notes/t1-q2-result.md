# T1 Q2 - Experimental Results

## Original Linker Configuration

- RAM_BYTES = 524288
- PC = 0x80000194
- Instruction = sw s1, 20(sp)
- Target address = 0x803FFFF4
- Halt cause = BadAddress (5)
- Harness exit code = 69
- Cycles = 820
- Instret = 819

## Corrected Linker Configuration

- RAM length = 512 KiB
- Stack top = 0x80080000
- Cycles = 31237
- Instret = 31237
- Sorted = 1
- Checksum = 0xbbb77bac
