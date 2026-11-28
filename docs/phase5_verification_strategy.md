# Phase 5 Verification Strategy

## 1. Overview and Objectives

Phase 5 establishes a multi-tiered Verification and Validation (V&V) environment for the five-stage RV32I pipelined System-on-Chip (SoC). The primary objective is to verify that the synthesizable SystemVerilog RTL conforms to the RISC-V unprivileged base integer specification (RV32I), handles all pipeline data and control hazards without data corruption, interfaces correctly with the memory and peripheral bus subsystem, and achieves high functional coverage.

The verification strategy is structured into five distinct verification pillars:

```
+-----------------------------------------------------------------------------------+
|                        Phase 5 Verification Architecture                          |
+-----------------------------------------------------------------------------------+
| 1. Baseline Regression   | Unit & integration tests from Phases 2, 3, and 4      |
| 2. Architectural Tests   | Official RISC-V Architectural Tests (ACT4)             |
| 3. Differential ISS V&V  | Step-and-compare against Spike reference model        |
| 4. Constrained-Random    | Python random instruction generator (100-1000 seeds)  |
| 5. Code & Functional Cov | SystemVerilog functional coverage monitors & Verilator|
+-----------------------------------------------------------------------------------+
```

---

## 2. Verification Pillars

### Pillar 1: Baseline Regression
Re-executes all previously developed test suites to ensure zero regression across the design:
* **Phase 2 CPU Unit Tests**: ALU, Register File, Instruction Decoder, Immediate Generator, Control Unit, Pipeline Registers, Load-Store Unit.
* **Phase 3 Hazard & Forwarding Tests**: Forwarding priority (EX vs. MEM), load-use stalls, branch-forwarding, JALR base address forwarding.
* **Phase 4 SoC Integration Tests**: Instruction memory, byte-enabled data memory, 5-slave bus interconnect, UART, SPI, 64-bit Timer, Interrupt Controller, and full SoC top.

### Pillar 2: Official RISC-V Architectural Tests (ACT4)
Integrates the official RISC-V Architectural Certification Test framework (`riscv-arch-test` ACT4):
* **Target Profile**: `rv32i_soc`
* **Supported Ext**: Base Integer (`I`)
* **Excluded Tests**: Privileged architecture tests (`csr`, `m-mode`, `trap`) are formally excluded due to ratified scope decisions (`docs/phase5_scope_decisions.md`).
* **Harness**: `testbench/phase5/tb_arch_test.sv` loads compiled test hex images into the 64 KiB instruction memory, monitors execution until `<write_tohost>` or signature dump, and compares against reference golden signatures.

### Pillar 3: Differential Instruction-Set Simulator (ISS) Verification
Employs an independent, golden instruction-set simulator (Spike or Sail) in lockstep/differential mode:
* **Execution Flow**:
  1. The same binary/hex program is executed on both the RTL DUT and Spike (configured as `rv32i`).
  2. The RTL DUT emits retirement trace records via `testbench/phase5/tb_differential.sv`.
  3. `verification/iss/differential_checker.py` parses both execution traces instruction-by-instruction and compares:
     - Program Counter (`PC`)
     - Instruction word (`INSTR`)
     - Destination register and writeback value (`rd`, `data`)
     - Memory store address, data, and byte enables
  4. Any discrepancy immediately halts the regression and generates a detailed failure report with instruction disassembly and register diff.

### Pillar 4: Constrained-Random Instruction Generation
A custom, deterministic Python-based random instruction generator (`verification/random/random_program_generator.py`):
* **Features**:
  - Emits legal RV32I assembly sequences targeting all 40 instructions.
  - Generates controlled data dependencies (RAW, consecutive writes, back-to-back load-use hazards, store-to-load forwarding).
  - Generates bounded forward and backward branches with loop iterators to prevent infinite loops.
  - Generates aligned loads and stores within valid data memory ranges (`0x1000_0000 - 0x1000_3FFF`).
  - Self-checking or paired with differential ISS checking.
  - Reproducible with deterministic integer seeds (`--seed <uint>`).

### Pillar 5: Code and Functional Coverage
Tracks RTL code coverage (Line, Branch, Toggle) and architectural functional coverage:
* **Functional Coverage Monitor (`verification/coverage/functional_coverage_monitor.sv`)**:
  - Implements SystemVerilog covergroups and assertion checkers.
  - Tracks cross-coverage:
    - Opcode x Hazard condition (Forward-EX, Forward-MEM, Load-Use Stall, Flush)
    - Branch condition x Taken/Not-Taken outcome
    - Memory operation width (Byte, Halfword, Word) x Byte enable combinations
    - Peripheral register access x Bus wait states
    - Interrupt source assertion x Enable mask state

---

## 3. Regression Automation

A unified regression suite is provided via `scripts/run_phase5_regression.sh` and root `Makefile`:
* `make test_phase2`: Run Phase 2 unit and integration tests.
* `make test_phase3`: Run Phase 3 hazard and forwarding tests.
* `make test_phase4`: Run Phase 4 peripheral and SoC tests.
* `make test_phase5_arch`: Run ACT4 architectural compliance tests.
* `make test_phase5_iss`: Run differential Spike/Sail test suite.
* `make test_phase5_random`: Run constrained-random test regressions.
* `make coverage_phase5`: Merge and report coverage metrics.
* `make test_all`: Execute complete regression pipeline.
