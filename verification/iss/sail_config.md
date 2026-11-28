# Sail RISC-V Model Configuration Guide

## 1. Upstream Source
* Repository: `https://github.com/riscv/sail-riscv`
* Formal specification: OCaml/C emulator generated from Sail specification

## 2. Command Line Parameters
```bash
rv32_emulator -C \
              --memory-config=0x00000000:64k,0x10000000:64k \
              <program.elf> > sail_trace.log 2>&1
```

## 3. Log Output Format
Sail emits trace records indicating PC, instruction opcode, and destination register updates:
```
[0] [0x00000004] x1 <- 0x00000020
[0] [0x00000008] x2 <- 0x00000001
```
`trace_parser.py` extracts destination registers, values, and memory stores for differential verification.
