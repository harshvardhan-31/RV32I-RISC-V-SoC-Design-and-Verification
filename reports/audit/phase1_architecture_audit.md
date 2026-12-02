# Phase 1 Architecture Audit Report

- **Original Baseline**: `origin/main` (`ce7116a`) / `feat/phase7` (`e48143c`)
- **Repair Branch**: `repair/phase1-to-phase7-audit`
- **Status**: `SPECIFIED`

## Audit Checklist & Findings

| # | Check | Result | Notes |
|---|---|---|---|
| 1 | RV32I architecture consistency | PASS | Unprivileged RV32I v2.2; no CSR/M-mode trap unit invented |
| 2 | Five-stage pipeline consistency | PASS | IF, ID, EX, MEM, WB documented and implemented in `rtl/core/` |
| 3 | Module inventory vs actual RTL | PASS | 12 core + 2 memory + 1 bus + 4 peripheral + 1 top = 20 RTL modules + 2 TB models (22 total) |
| 4 | Module I/O vs implementations | FIXED | Reconciled `req_i` / `MEM_SIZE_BYTES` across Phase 4 modules and top-level |
| 5 | Instruction definitions vs decoder | PASS | Matches `instruction_decoder.sv` and `control_unit.sv` |
| 6 | Memory map vs address decoder | PASS | IMEM `0x0000_0000`, DMEM `0x1000_0000`, UART `0x2000_0000`, SPI `0x2000_1000`, Timer `0x2000_2000`, INTC `0x2000_3000` |
| 7 | Bus protocol vs RTL | FIXED | Unified single-cycle `req_i` / `ready_o` pulse handshake |
| 8 | Reset policy consistency | FIXED | Synchronous active-low `rst_ni` across all RTL modules (`timer.sv`, `interrupt_controller.sv`, `rv32i_soc_top.sv` fixed) |
| 9 | Interrupt controller spec vs RTL | FIXED | 4 sources (UART, SPI, Timer, External); registers `PENDING`, `ENABLE`, `CLEAR`, `PRIORITY` (`docs/phase5_known_limitations.md` corrected) |
| 10 | Unresolved decisions documented | PASS | OpenRAM macro compilation & ASIC execution documented as `BLOCKED` |
