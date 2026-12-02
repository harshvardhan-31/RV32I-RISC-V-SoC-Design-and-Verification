# Phase 5 Verification and Validation Audit Report

- **Target Files**: `testbench/phase5/*.sv`, `verification/`, `docs/phase5_known_limitations.md`, `scripts/run_phase5_*.sh`
- **Status**: `IMPLEMENTED / NOT RUN` (Host lacks `iverilog`, `verilator`, `spike`, `riscv32-unknown-elf-gcc`)

## Findings & Fixes
1. **FIND-P5-01 (CRITICAL — Fixed)**: `testbench/phase5/tb_arch_test.sv`, `tb_differential.sv`, and `tb_random_regression.sv` instantiated `rv32i_soc_top` with wrong port `.spi_cs_n_o` (actual: `spi_cs_no`) and 4-bit `ext_irq_i` (actual: scalar 1-bit), referenced nonexistent hierarchical instance `dut.u_core.*` (actual: `dut.u_cpu_core.*`) and nonexistent internal signal names (`if_id_pc_q`, `pc_q`, `wb_reg_write_i`, etc.), never called `$readmemh(hex_file, dut.u_instruction_memory.mem)`, and exited 0 on timeout.
   - **Fix**: Corrected all port connections, hierarchical paths, `$readmemh` loading, and `$fatal(1, ...)` on timeout.
2. **FIND-P5-02 (HIGH — Fixed)**: `verification/coverage/functional_coverage_monitor.sv` declared `input logic [7:0] irq_sources_i` (8 bits) instead of 4 bits (`[3:0]`).
   - **Fix**: Updated `irq_sources_i` to `[3:0]`.
3. **FIND-P5-03 (MEDIUM — Fixed)**: `docs/phase5_known_limitations.md` claimed 8 interrupt sources and nonexistent `INT_PENDING` / `INT_STATUS` registers.
   - **Fix**: Updated to 4 interrupt sources (UART, SPI, Timer, External) and actual registers (`PENDING`, `ENABLE`, `CLEAR`, `PRIORITY`).
4. **FIND-P5-04 (HIGH — Fixed)**: `scripts/run_phase5_regression.sh` suppressed all sub-stage failures with `|| true` and exited 0 when `iverilog`/`verilator` were missing.
   - **Fix**: Removed `|| true`, propagated `FAIL` (`exit 1`) and `BLOCKED` (`exit 2`).

## Remaining Blockers
- ACT4, Spike differential, random regression, and Verilator coverage have **NOT RUN** on the Windows host due to missing `iverilog`, `verilator`, `spike`, and `riscv32-unknown-elf-gcc`.
