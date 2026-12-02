# Phase 4 Memory, Bus, Peripherals & SoC Top Audit Report

- **Target Files**: `rtl/top/rv32i_soc_top.sv`, `rtl/bus/bus_interconnect.sv`, `rtl/memory/*.sv`, `rtl/peripherals/*.sv`, `constraints/rv32i_soc*.sdc`, `testbench/unit/tb_*.sv`, `testbench/system/tb_soc_bus_integration.sv`
- **Status**: `IMPLEMENTED` (Static interface/reset/SDC checks `PASS`; simulation `NOT RUN` on Windows host)

## Audit Findings & Fixes
1. **FIND-P4-01 (CRITICAL — Fixed)**: `rv32i_soc_top.sv` connected `.m_valid_i` / `.s0_valid_o`..`.s4_valid_o` to `bus_interconnect` (which declares `m_req_i` / `s0_req_o`..`s4_req_o`) and `.SIZE_BYTES` / `.valid_i` to `data_memory` & `instruction_memory` (which declare `MEM_SIZE_BYTES` and `req_i`), and `.valid_i` to `uart_controller` & `spi_master` (which declare `req_i`).
   - **Fix**: Canonicalized `timer.sv` and `interrupt_controller.sv` to `req_i`, updated `rv32i_soc_top.sv` and all Phase 4 unit/system testbenches to use `m_req_i`, `s*_req_o`, `req_i`, and `MEM_SIZE_BYTES`.
2. **FIND-P4-02 (CRITICAL — Fixed)**: `data_memory.sv`, `uart_controller.sv`, and `spi_master.sv` gated bus transactions on `if (req_i)` without `&& !ready_o`, causing `ready_o` to remain high for an extra cycle when `lsu_busy` cleared and allowing duplicate writes/reads or stale `ready_o` on back-to-back accesses.
   - **Fix**: Added `&& !ready_o` to transaction acceptance in `data_memory.sv`, `uart_controller.sv`, and `spi_master.sv` so `ready_o` is a strict 1-cycle completion pulse (matching `timer.sv` and `interrupt_controller.sv`).
3. **FIND-P4-03 (HIGH — Fixed)**: Reset policy inconsistency — `timer.sv`, `interrupt_controller.sv`, and `rv32i_soc_top.sv` synchronizers used `negedge rst_ni` asynchronous reset while the project baseline and all other RTL modules use synchronous active-low reset (`always_ff @(posedge clk_i)`). Unused `raw_irq_prev` existed in `interrupt_controller.sv`.
   - **Fix**: Converted `timer.sv`, `interrupt_controller.sv`, and `rv32i_soc_top.sv` synchronizers to synchronous active-low reset; removed unused `raw_irq_prev`.
4. **FIND-P4-04 (HIGH — Fixed)**: `constraints/rv32i_soc.sdc` and `rv32i_soc_exceptions.sdc` referenced nonexistent `ext_irq_i[*]` and `spi_cs_n_o[*]` instead of `ext_irq_i` and `spi_cs_no[*]`, and `rv32i_soc_exceptions.sdc` applied a broad `set_false_path -from [get_ports rst_ni]` contradicting synchronous reset timing checks.
   - **Fix**: Corrected port names and removed the global reset false path.
