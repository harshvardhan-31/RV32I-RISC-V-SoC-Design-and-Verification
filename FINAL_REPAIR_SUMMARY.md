# Final Repair Summary — RV32I RISC-V SoC (Phase 1 – Phase 7)

## Repository & Branch Record
- **Repository**: `https://github.com/harshvardhan-31/RV32I-RISC-V-SoC-Design-and-Verification`
- **Original Baseline**: `origin/main` (`ce7116a`) / `feat/phase7` (`e48143c`)
- **Repair Branch**: `repair/phase1-to-phase7-audit`

## What Was Repaired
1. **CPU Fetch Alignment & Redirect Squash (`cpu_core.sv`)**: Resolved the +4 PC skew caused by 1-cycle synchronous IMEM latency and added a 1-entry IF skid buffer with redirect squash.
2. **SoC Elaboration & Bus Protocol (`rv32i_soc_top.sv`, `data_memory.sv`, `uart_controller.sv`, `spi_master.sv`, `timer.sv`, `interrupt_controller.sv`)**: Canonicalized all bus slaves and top-level instantiations to `req_i`/`m_req_i`/`s*_req_o` and `MEM_SIZE_BYTES`, fixed 2-cycle `ready_o` hold bugs, and unified synchronous active-low reset across all RTL.
3. **Testbenches (Phases 3, 4, 5)**: Fixed 8-bit `mem[i]` truncation in Phase 3 TBs, canonicalized Phase 4 TBs, and fixed Phase 5 TB ports, `dut.u_cpu_core.*` hierarchy, `$readmemh`, and `$fatal` timeouts.
4. **SDC, Yosys & OpenROAD Configs**: Fixed `ext_irq_i` and `spi_cs_no[*]` in SDC, removed `rst_ni` false path, fixed `synth_sky130.ys` syntax, and removed missing `pdn.cfg` in `config.mk`.
5. **Makefile, Scripts & PPA Engine**: Fixed `test_all` -> `test_phase2`, removed all `|| true` error suppression, enforced `exit 1`/`exit 2` on `FAIL`/`BLOCKED`, and implemented numeric delta/% comparison in `compare_phase7_ppa.py`.
6. **Documentation & CI**: Reconciled `README.md`, `docs/development_roadmap.md`, `FINAL_SIGNOFF_SUMMARY.md`, and `docs/phase5_known_limitations.md`; added `docs/evidence_index.md`, `reports/audit/*`, static audit scripts, and `.github/workflows/rtl-regression.yml`.

## Honest Remaining Blockers
- Simulation (`iverilog`, `verilator`), Phase 5 (`spike`, `riscv32-unknown-elf-gcc`, ACT4), and ASIC EDA (`yosys`, `sta`, `openroad`, `klayout`/`magic`, `netgen`, SKY130 PDK, 64× OpenRAM 2 KiB macros) are not installed on this Windows host and remain `NOT RUN` / `BLOCKED` locally.
