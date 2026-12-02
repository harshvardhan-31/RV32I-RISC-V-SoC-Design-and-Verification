# Patch Manifest — `repair/phase1-to-phase7-audit`

- **Original Baseline Branch**: `origin/main` (`ce7116a`) / `feat/phase7` (`e48143c`)
- **Repair Branch**: `repair/phase1-to-phase7-audit`

## Modified Files
- `Makefile` — Added `test_phase2: test`, `.PHONY` entries, `audit` target, and Phase 6 stage arguments.
- `README.md` — Reconciled phase statuses to `SPECIFIED`, `IMPLEMENTED`, `NOT RUN`, `BLOCKED`.
- `FINAL_SIGNOFF_SUMMARY.md` — Reconciled lifecycle table and `BLOCKED` sign-off status.
- `docs/development_roadmap.md` — Reconciled Phases 1–7 statuses and unchecked unexecuted log/macro gates.
- `docs/phase5_known_limitations.md` — Fixed 4-source INTC and register names (`PENDING`, `ENABLE`, `CLEAR`, `PRIORITY`).
- `rtl/core/cpu_core.sv` — Fixed 1-cycle IMEM PC alignment, skid buffer, and redirect squash.
- `rtl/top/rv32i_soc_top.sv` — Fixed port/parameter mismatches and synchronous synchronizer reset.
- `rtl/memory/data_memory.sv` — Added `&& !ready_o` single-cycle handshake guard.
- `rtl/peripherals/uart_controller.sv` — Added `&& !ready_o` single-cycle handshake guard.
- `rtl/peripherals/spi_master.sv` — Added `&& !ready_o` single-cycle handshake guard.
- `rtl/peripherals/timer.sv` — Renamed `valid_i` -> `req_i`; synchronous active-low reset.
- `rtl/peripherals/interrupt_controller.sv` — Renamed `valid_i` -> `req_i`; synchronous reset; removed `raw_irq_prev`.
- `constraints/rv32i_soc.sdc` — Fixed `ext_irq_i` and `spi_cs_no[*]`.
- `constraints/rv32i_soc_exceptions.sdc` — Fixed `ext_irq_i` and removed `rst_ni` false path.
- `synthesis/yosys/synth_sky130.ys` — Removed invalid Tcl `if` syntax.
- `physical_design/openroad/config.mk` — Removed nonexistent `pdn.cfg` export.
- `testbench/system/tb_hazard_integration.sv`, `tb_cpu_forwarding.sv` — Fixed `write_word(i*4, prog[i])`.
- `testbench/system/tb_soc_bus_integration.sv`, `testbench/unit/tb_*.sv` — Canonicalized `req_i`/`m_req_i`/`s*_req_o`/`MEM_SIZE_BYTES`.
- `testbench/phase5/tb_arch_test.sv`, `tb_differential.sv`, `tb_random_regression.sv` — Fixed ports, hierarchy, `$readmemh`, `$fatal`.
- `verification/coverage/functional_coverage_monitor.sv` — Fixed `irq_sources_i` width `[3:0]`.
- `scripts/compare_phase7_ppa.py`, `scripts/run_phase4_sim.sh`, `scripts/run_phase5_regression.sh`, `scripts/run_phase6_*.sh`, `scripts/run_phase7_*.sh` — Removed `|| true`, added stage dispatch and honest exit codes.
- `reports/optimization/ppa_comparison.csv`, `reports/optimization/ppa_comparison.md` — Updated to 7-column numeric/provenance schema.

## Newly Created Files
- `.github/workflows/rtl-regression.yml`
- `CHANGELOG.md`, `PATCH_MANIFEST.md`, `FINAL_REPAIR_SUMMARY.md`
- `docs/evidence_index.md`
- `scripts/audit_repository.py`, `scripts/check_rtl_interfaces.py`, `scripts/check_sdc_ports.py`, `scripts/check_documentation_links.py`, `scripts/check_make_targets.sh`, `scripts/check_script_error_handling.sh`
- `reports/audit/*.md`, `reports/audit/findings.csv`
