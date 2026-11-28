# Spike ISS Configuration Guide

## 1. Upstream Source
* Repository: `https://github.com/riscv-software-src/riscv-isa-sim`
* Target architecture: RV32I base integer (User-level ISA 2.2)

## 2. Command Line Parameters
To match the memory layout and architecture of the RV32I SoC:
```bash
spike --isa=rv32i \
      -m0x00000000:0x10000,0x10000000:0x10000 \
      --log-commits \
      --log=spike_trace.log \
      <program.elf>
```

## 3. Commit Trace Syntax
When invoked with `--log-commits`, Spike produces line-by-line architectural commits:
```
core   0: 0x00000000 (0x00000013) nop
core   0: 0x00000004 (0x02000093) x1 0x00000020
core   0: 0x00000008 (0x00100113) x2 0x00000001
core   0: 0x0000000c (0x002081b3) x3 0x00000021
```
`trace_parser.py` parses these records and converts them into standardized JSON comparison records.
