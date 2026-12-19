# T3 mutant test output

Student ID P76151068. These seven logs come from the student's runs on December 19, 2026. Every command is an intentional negative test and ends in failure. The baseline passed RV32UI 40/40, RV32UM 8/8 and t3mi 9/9.

| Mutant | RV32UI passed | RV32UM passed | t3mi passed | Result |
|---|---:|---:|---:|---|
| csr-always-writes | 0/40 | 0/8 | 0/9 | Detected |
| mret-no-mpie | 40/40 | 8/8 | 7/9 | Detected |
| mtip-bit5 | 40/40 | 8/8 | 7/9 | Detected |
| mtval-zero | 40/40 | 8/8 | 6/9 | Detected |
| no-illegal-csr | 40/40 | 8/8 | 8/9 | Detected |
| no-sign-fix | 40/40 | 6/8 | 9/9 | Detected |
| sra | 37/40 | 8/8 | 9/9 | Detected |

Each section below retains every supplied output line. Trailing spaces were removed for Markdown formatting; no diagnostic or trace record was omitted.

## csr-always-writes

```text
cd /home/jack/ca2026-mycpu && MUTANT=csr-always-writes sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant csr-always-writes: must fail) *** FAILED ***
[info]   List("rv32ui-add: instruction 432 (cycle 433):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000524  0ff0000f  fence
[info]       80000528  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000052c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000530  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-addi: instruction 209 (cycle 210):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002cc  0ff0000f  fence
[info]       800002d0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-and: instruction 452 (cycle 453):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004fc  0ff0000f  fence
[info]       80000500  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000504  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000508  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-andi: instruction 165 (cycle 166):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000204  0ff0000f  fence
[info]       80000208  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000020c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000210  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-auipc: instruction 25 (cycle 26):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000088  0ff0000f  fence
[info]       8000008c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000090  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000094  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-beq: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bge: instruction 276 (cycle 277):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000364  0ff0000f  fence
[info]       80000368  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000036c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000370  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bgeu: instruction 301 (cycle 302):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000398  0ff0000f  fence
[info]       8000039c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800003a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800003a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-blt: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bltu: instruction 283 (cycle 284):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000338  0ff0000f  fence
[info]       8000033c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000340  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000344  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bne: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000308  0ff0000f  fence
[info]       8000030c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000310  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000314  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-jal: instruction 22 (cycle 23):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000098  0ff0000f  fence
[info]       8000009c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-jalr: instruction 82 (cycle 83):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000138  0ff0000f  fence
[info]       8000013c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000140  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000144  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lb: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lbu: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-ld_st: instruction 930 (cycle 931):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000eac  0ff0000f  fence
[info]       80000eb0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000eb4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000eb8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lh: instruction 236 (cycle 237):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e0  0ff0000f  fence
[info]       800002e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lhu: instruction 245 (cycle 246):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lui: instruction 32 (cycle 33):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800000a4  0ff0000f  fence
[info]       800000a8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000ac  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000b0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lw: instruction 250 (cycle 251):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000310  0ff0000f  fence
[info]       80000314  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000318  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000031c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-or: instruction 455 (cycle 456):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000508  0ff0000f  fence
[info]       8000050c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000510  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000514  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-ori: instruction 172 (cycle 173):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000220  0ff0000f  fence
[info]       80000224  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000228  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000022c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sb: instruction 421 (cycle 422):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004b8  0ff0000f  fence
[info]       800004bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800004c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800004c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sh: instruction 474 (cycle 475):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000053c  0ff0000f  fence
[info]       80000540  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000544  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000548  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-simple: instruction 8 (cycle 9):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000002c  0ff0000f  fence
[info]       80000030  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000034  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000038  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sll: instruction 460 (cycle 461):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000594  0ff0000f  fence
[info]       80000598  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000059c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005a0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-slli: instruction 208 (cycle 209):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002c8  0ff0000f  fence
[info]       800002cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-slt: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-slti: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sltiu: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sltu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sra: instruction 479 (cycle 480):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005e0  0ff0000f  fence
[info]       800005e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-srai: instruction 223 (cycle 224):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-srl: instruction 473 (cycle 474):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005c8  0ff0000f  fence
[info]       800005cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-srli: instruction 217 (cycle 218):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e4  0ff0000f  fence
[info]       800002e8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002ec  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002f0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-st_ld: instruction 450 (cycle 451):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000072c  0ff0000f  fence
[info]       80000730  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000734  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000738  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sub: instruction 424 (cycle 425):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sw: instruction 481 (cycle 482):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000548  0ff0000f  fence
[info]       8000054c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000550  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000554  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-xor: instruction 454 (cycle 455):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-xori: instruction 174 (cycle 175):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000228  0ff0000f  fence
[info]       8000022c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000230  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000234  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-div: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-divu: instruction 64 (cycle 272):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000124  0ff0000f  fence
[info]       80000128  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000012c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000130  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mul: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mulh: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mulhsu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mulhu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-rem: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-remu: instruction 63 (cycle 271):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "t3mi-ecall: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080", "t3mi-ebreak: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003, mcause <- 0x00000003
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080", "t3mi-illegal: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002, mcause <- 0x00000002
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080", "t3mi-misaligned: instruction 7 (cycle 8):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004, mcause <- 0x00000004
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000597  auipc a1, 0x0            a1 <- 0x80000010
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0", "t3mi-mret: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080", "t3mi-mtip: instruction 14 (cycle 15):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000, mip <- 0x00000000
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000028  0003a303  lw t1, 0(t2)             t1 <- 0x0000000a, mem[0x0200bff8] -> 0xa (4 bytes)
[info]       8000002c  02830313  addi t1, t1, 40          t1 <- 0x00000032
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x32 (4 bytes)
[info]       80000034  3e800693  addi a3, zero, 1000      a3 <- 0x000003e8", "t3mi-msip-meip: instruction 10 (cycle 11):
[info]     core:  80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808, mip <- 0x00000808
[info]     model: 80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x808
[info]     before it:
[info]       80000018  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000001c  100012b7  lui t0, 0x10001          t0 <- 0x10001000
[info]       80000020  01c28293  addi t0, t0, 28          t0 <- 0x1000101c
[info]       80000024  0062a023  sw t1, 0(t0)             mem[0x1000101c] <- 0x1 (4 bytes)", "t3mi-vectored: instruction 9 (cycle 10):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  0b028293  addi t0, t0, 176         t0 <- 0x800000c0
[info]       80000018  0012e293  ori t0, t0, 1            t0 <- 0x800000c1
[info]       8000001c  30529073  csrrw zero, mtvec, t0    mtvec <- 0x800000c1
[info]       80000020  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x800000c0", "t3mi-wfi: instruction 16 (cycle 112):
[info]     core:  80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080, mip <- 0x00000080
[info]     model: 80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x080 and (sampled) mip 0x080
[info]     before it:
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x6e (4 bytes)
[info]       80000034  08000293  addi t0, zero, 128       t0 <- 0x00000080
[info]       80000038  30429073  csrrw zero, mie, t0      mie <- 0x00000080
[info]       8000003c  10500073  wfi") was not empty
[info]   rv32ui-add: instruction 432 (cycle 433):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000524  0ff0000f  fence
[info]       80000528  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000052c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000530  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-addi: instruction 209 (cycle 210):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002cc  0ff0000f  fence
[info]       800002d0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-and: instruction 452 (cycle 453):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004fc  0ff0000f  fence
[info]       80000500  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000504  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000508  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-andi: instruction 165 (cycle 166):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000204  0ff0000f  fence
[info]       80000208  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000020c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000210  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-auipc: instruction 25 (cycle 26):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000088  0ff0000f  fence
[info]       8000008c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000090  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000094  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-beq: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bge: instruction 276 (cycle 277):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000364  0ff0000f  fence
[info]       80000368  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000036c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000370  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bgeu: instruction 301 (cycle 302):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000398  0ff0000f  fence
[info]       8000039c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800003a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800003a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-blt: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bltu: instruction 283 (cycle 284):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000338  0ff0000f  fence
[info]       8000033c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000340  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000344  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bne: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000308  0ff0000f  fence
[info]       8000030c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000310  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000314  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-jal: instruction 22 (cycle 23):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000098  0ff0000f  fence
[info]       8000009c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-jalr: instruction 82 (cycle 83):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000138  0ff0000f  fence
[info]       8000013c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000140  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000144  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lb: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lbu: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-ld_st: instruction 930 (cycle 931):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000eac  0ff0000f  fence
[info]       80000eb0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000eb4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000eb8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lh: instruction 236 (cycle 237):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e0  0ff0000f  fence
[info]       800002e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lhu: instruction 245 (cycle 246):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lui: instruction 32 (cycle 33):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800000a4  0ff0000f  fence
[info]       800000a8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000ac  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000b0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lw: instruction 250 (cycle 251):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000310  0ff0000f  fence
[info]       80000314  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000318  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000031c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-or: instruction 455 (cycle 456):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000508  0ff0000f  fence
[info]       8000050c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000510  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000514  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-ori: instruction 172 (cycle 173):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000220  0ff0000f  fence
[info]       80000224  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000228  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000022c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sb: instruction 421 (cycle 422):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004b8  0ff0000f  fence
[info]       800004bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800004c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800004c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sh: instruction 474 (cycle 475):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000053c  0ff0000f  fence
[info]       80000540  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000544  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000548  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-simple: instruction 8 (cycle 9):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000002c  0ff0000f  fence
[info]       80000030  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000034  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000038  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sll: instruction 460 (cycle 461):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000594  0ff0000f  fence
[info]       80000598  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000059c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005a0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-slli: instruction 208 (cycle 209):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002c8  0ff0000f  fence
[info]       800002cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-slt: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-slti: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sltiu: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sltu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sra: instruction 479 (cycle 480):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005e0  0ff0000f  fence
[info]       800005e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-srai: instruction 223 (cycle 224):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-srl: instruction 473 (cycle 474):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005c8  0ff0000f  fence
[info]       800005cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-srli: instruction 217 (cycle 218):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e4  0ff0000f  fence
[info]       800002e8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002ec  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002f0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-st_ld: instruction 450 (cycle 451):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000072c  0ff0000f  fence
[info]       80000730  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000734  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000738  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sub: instruction 424 (cycle 425):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sw: instruction 481 (cycle 482):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000548  0ff0000f  fence
[info]       8000054c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000550  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000554  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-xor: instruction 454 (cycle 455):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-xori: instruction 174 (cycle 175):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000228  0ff0000f  fence
[info]       8000022c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000230  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000234  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-div: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-divu: instruction 64 (cycle 272):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000124  0ff0000f  fence
[info]       80000128  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000012c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000130  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mul: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mulh: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mulhsu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mulhu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-rem: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-remu: instruction 63 (cycle 271):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   t3mi-ecall: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080
[info]   t3mi-ebreak: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003, mcause <- 0x00000003
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080
[info]   t3mi-illegal: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002, mcause <- 0x00000002
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080
[info]   t3mi-misaligned: instruction 7 (cycle 8):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004, mcause <- 0x00000004
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000597  auipc a1, 0x0            a1 <- 0x80000010
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0
[info]   t3mi-mret: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080
[info]   t3mi-mtip: instruction 14 (cycle 15):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000, mip <- 0x00000000
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000028  0003a303  lw t1, 0(t2)             t1 <- 0x0000000a, mem[0x0200bff8] -> 0xa (4 bytes)
[info]       8000002c  02830313  addi t1, t1, 40          t1 <- 0x00000032
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x32 (4 bytes)
[info]       80000034  3e800693  addi a3, zero, 1000      a3 <- 0x000003e8
[info]   t3mi-msip-meip: instruction 10 (cycle 11):
[info]     core:  80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808, mip <- 0x00000808
[info]     model: 80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x808
[info]     before it:
[info]       80000018  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000001c  100012b7  lui t0, 0x10001          t0 <- 0x10001000
[info]       80000020  01c28293  addi t0, t0, 28          t0 <- 0x1000101c
[info]       80000024  0062a023  sw t1, 0(t0)             mem[0x1000101c] <- 0x1 (4 bytes)
[info]   t3mi-vectored: instruction 9 (cycle 10):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  0b028293  addi t0, t0, 176         t0 <- 0x800000c0
[info]       80000018  0012e293  ori t0, t0, 1            t0 <- 0x800000c1
[info]       8000001c  30529073  csrrw zero, mtvec, t0    mtvec <- 0x800000c1
[info]       80000020  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x800000c0
[info]   t3mi-wfi: instruction 16 (cycle 112):
[info]     core:  80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080, mip <- 0x00000080
[info]     model: 80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x080 and (sampled) mip 0x080
[info]     before it:
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x6e (4 bytes)
[info]       80000034  08000293  addi t0, zero, 128       t0 <- 0x00000080
[info]       80000038  30429073  csrrw zero, mie, t0      mie <- 0x00000080
[info]       8000003c  10500073  wfi (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 0 of 40 passed
[info]   + rv32um: 0 of 8 passed
[info]   + t3mi: 0 of 9 passed
[info] Run completed in 12 seconds, 400 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 13 s, completed Dec 19, 2026, 9:45:18 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## mret-no-mpie

```text
cd /home/jack/ca2026-mycpu && MUTANT=mret-no-mpie sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mret-no-mpie: must fail) *** FAILED ***
[info]   List("t3mi-mret: instruction 18 (cycle 19):
[info]     core:  80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001800
[info]     model: 80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001880
[info]     fields that differ:
[info]       rdValue: core 0x00001800, model 0x00001880
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  000022b7  lui t0, 0x2              t0 <- 0x00002000
[info]       80000018  80028293  addi t0, t0, -2048       t0 <- 0x00001800
[info]       8000001c  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000020  045a9a63  bne s5, t0, 0x80000074", "t3mi-vectored: instruction 30 (cycle 31):
[info]     core:  80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001808
[info]     model: 80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001888
[info]     fields that differ:
[info]       csr.wdata: core 0x00001808, model 0x00001888
[info]     the model had mstatus 0x1880, mie 0x008 and (sampled) mip 0x008
[info]     before it:
[info]       80000044  00100313  addi t1, zero, 1         t1 <- 0x00000001
[info]       80000048  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000004c  00800293  addi t0, zero, 8         t0 <- 0x00000008
[info]       80000050  30429073  csrrw zero, mie, t0      mie <- 0x00000008") was not empty
[info]   t3mi-mret: instruction 18 (cycle 19):
[info]     core:  80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001800
[info]     model: 80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001880
[info]     fields that differ:
[info]       rdValue: core 0x00001800, model 0x00001880
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  000022b7  lui t0, 0x2              t0 <- 0x00002000
[info]       80000018  80028293  addi t0, t0, -2048       t0 <- 0x00001800
[info]       8000001c  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000020  045a9a63  bne s5, t0, 0x80000074
[info]   t3mi-vectored: instruction 30 (cycle 31):
[info]     core:  80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001808
[info]     model: 80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001888
[info]     fields that differ:
[info]       csr.wdata: core 0x00001808, model 0x00001888
[info]     the model had mstatus 0x1880, mie 0x008 and (sampled) mip 0x008
[info]     before it:
[info]       80000044  00100313  addi t1, zero, 1         t1 <- 0x00000001
[info]       80000048  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000004c  00800293  addi t0, zero, 8         t0 <- 0x00000008
[info]       80000050  30429073  csrrw zero, mie, t0      mie <- 0x00000008 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 12 seconds, 843 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 14 s, completed Dec 19, 2026, 9:44:46 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## mtip-bit5

```text
cd /home/jack/ca2026-mycpu && MUTANT=mtip-bit5 sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
[info]   List("t3mi-mtip: instruction 54 (cycle 55):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e0
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038", "t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records)") was not empty
[info]   t3mi-mtip: instruction 54 (cycle 55):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e0
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038
[info]   t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records) (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 39 seconds, 616 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 40 s, completed Dec 19, 2026, 9:44:29 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## mtval-zero

```text
cd /home/jack/ca2026-mycpu && MUTANT=mtval-zero sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtval-zero: must fail) *** FAILED ***
[info]   List("t3mi-ebreak: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000010
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000010
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010", "t3mi-illegal: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0xffffffff
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0xffffffff
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010", "t3mi-misaligned: instruction 9 (cycle 10):
[info]     core:  800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000072
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000072
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0
[info]       800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]       800000c4  34102973  csrrs s2, mepc, zero     s2 <- 0x80000018") was not empty
[info]   t3mi-ebreak: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000010
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000010
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010
[info]   t3mi-illegal: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0xffffffff
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0xffffffff
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010
[info]   t3mi-misaligned: instruction 9 (cycle 10):
[info]     core:  800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000072
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000072
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0
[info]       800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]       800000c4  34102973  csrrs s2, mepc, zero     s2 <- 0x80000018 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 6 of 9 passed
[info] Run completed in 12 seconds, 647 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 14 s, completed Dec 19, 2026, 9:45:35 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## no-illegal-csr

```text
cd /home/jack/ca2026-mycpu && MUTANT=no-illegal-csr sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-illegal-csr: must fail) *** FAILED ***
[info]   List("t3mi-illegal: instruction 20 (cycle 21):
[info]     core:  8000002c  f1401073  csrrw zero, mhartid, zero mhartid <- 0x00000000
[info]     model: 8000002c  f1401073  csrrw zero, mhartid, zero trap: mcause 0x00000002 mtval 0xf1401073, pc <- 0x80000080
[info]     fields that differ:
[info]       nextPc: core 0x80000030, model 0x80000080
[info]       trap.valid: core false, model true
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000001c  06549063  bne s1, t0, 0x8000007c
[info]       80000020  fff00293  addi t0, zero, -1        t0 <- 0xffffffff
[info]       80000024  00300513  addi a0, zero, 3         a0 <- 0x00000003
[info]       80000028  04599a63  bne s3, t0, 0x8000007c") was not empty
[info]   t3mi-illegal: instruction 20 (cycle 21):
[info]     core:  8000002c  f1401073  csrrw zero, mhartid, zero mhartid <- 0x00000000
[info]     model: 8000002c  f1401073  csrrw zero, mhartid, zero trap: mcause 0x00000002 mtval 0xf1401073, pc <- 0x80000080
[info]     fields that differ:
[info]       nextPc: core 0x80000030, model 0x80000080
[info]       trap.valid: core false, model true
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000001c  06549063  bne s1, t0, 0x8000007c
[info]       80000020  fff00293  addi t0, zero, -1        t0 <- 0xffffffff
[info]       80000024  00300513  addi a0, zero, 3         a0 <- 0x00000003
[info]       80000028  04599a63  bne s3, t0, 0x8000007c (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 8 of 9 passed
[info] Run completed in 12 seconds, 680 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 14 s, completed Dec 19, 2026, 9:45:02 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## no-sign-fix

```text
cd /home/jack/ca2026-mycpu && MUTANT=no-sign-fix sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-sign-fix: must fail) *** FAILED ***
[info]   List("rv32um-div: instruction 13 (cycle 82):
[info]     core:  80000050  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000050  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006", "rv32um-rem: instruction 13 (cycle 82):
[info]     core:  80000050  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000050  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006") was not empty
[info]   rv32um-div: instruction 13 (cycle 82):
[info]     core:  80000050  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000050  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006
[info]   rv32um-rem: instruction 13 (cycle 82):
[info]     core:  80000050  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000050  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 6 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 12 seconds, 843 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 14 s, completed Dec 19, 2026, 9:43:45 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## sra

```text
cd /home/jack/ca2026-mycpu && MUTANT=sra sbt -Dmycpu.testJobs=1 -batch -Dmycpu.build=/home/jack/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/jack/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/jack/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 10 (cycle 11):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 13 (cycle 14):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 11 (cycle 12):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000") was not empty
[info]   rv32ui-lui: instruction 10 (cycle 11):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]   rv32ui-sra: instruction 13 (cycle 14):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001
[info]   rv32ui-srai: instruction 11 (cycle 12):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 12 seconds, 779 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 14 s, completed Dec 19, 2026, 9:43:29 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
