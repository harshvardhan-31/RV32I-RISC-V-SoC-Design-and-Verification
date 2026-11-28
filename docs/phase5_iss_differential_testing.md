# Phase 5 ISS Differential Testing Methodology

## 1. Principles of Differential Verification
Differential verification compares the cycle-by-cycle or instruction-by-instruction execution of the synthesizable RTL DUT against a golden instruction-set simulator (ISS) executing the same binary image.

```
       +-----------------------+
       |   Compiled RV32I ELF   |
       +-----------------------+
             /           \
            /             \
   +----------------+   +-------------------+
   |   RTL DUT      |   |  Golden ISS       |
   | (rv32i_soc_top)|   | (Spike / Sail)    |
   +----------------+   +-------------------+
            |                     |
   Retirement Trace     Instruction Trace
   (PC, rd, data, mem)  (PC, rd, data, mem)
            \                     /
             \                   /
          +-------------------------+
          |   Differential Checker  |
          |  (differential_checker) |
          +-------------------------+
                     |
            PASS / MISMATCH REPORT
```

## 2. Reference Model: Spike
* **Simulator**: Spike RISC-V ISA Simulator (`riscv-isa-sim`)
* **Configuration Command**: `spike --isa=rv32i -m0x00000000:0x10000,0x10000000:0x10000 <elf>`
* **Trace Format**: Spike log output with `--log-commits` emitting retired PC and destination register updates:
  ```
  core   0: 0x00000010 (0x00500093) x1 0x00000005
  core   0: 0x00000014 (0x00a00113) x2 0x0000000a
  ```

## 3. DUT Retirement Trace Instrumentation
`testbench/phase5/tb_differential.sv` monitors the WB stage of the pipeline (`cpu_core.mem_wb_reg` and writeback multiplexer) and emits JSON-formatted or CSV trace entries on every clock cycle where `wb_reg_write_i == 1 && wb_rd_i != 5'b00000`:
* `cycle`: Simulation timestamp
* `pc`: Architectural PC of retired instruction
* `instr`: 32-bit instruction word
* `rd`: Destination register index (0-31)
* `data`: 32-bit value committed to register file
* `mem_valid`: Memory store committed flag
* `mem_addr`: Memory store destination address
* `mem_data`: Memory store 32-bit data

Pipeline flushes, stalls, and invalid bubbles do not emit retirement records, ensuring a 1:1 correspondence with the ISS architectural trace.
