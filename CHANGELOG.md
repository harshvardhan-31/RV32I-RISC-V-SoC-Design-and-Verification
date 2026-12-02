# Changelog — Master Project Audit and Repair (`repair/phase1-to-phase7-audit`)

## [Audit & Repair] — 2026-12-02

### Fixed (RTL)
- `rtl/core/cpu_core.sv`: Fixed 1-cycle synchronous IMEM PC+4 skew and added 1-entry IF skid buffer + post-redirect squash (`FIND-P2-01`).
- `rtl/top/rv32i_soc_top.sv`: Fixed `m_req_i`/`s*_req_o`/`req_i`/`MEM_SIZE_BYTES` port and parameter mismatches; unified synchronizer reset to synchronous active-low (`FIND-P4-01`, `FIND-P4-03`).
- `rtl/memory/data_memory.sv`, `rtl/peripherals/uart_controller.sv`, `rtl/peripherals/spi_master.sv`: Gated bus acceptance with `&& !ready_o` for strict 1-cycle completion pulses (`FIND-P4-02`).
- `rtl/peripherals/timer.sv`, `rtl/peripherals/interrupt_controller.sv`: Canonicalized `valid_i` -> `req_i`, converted to synchronous active-low reset, removed unused `raw_irq_prev` (`FIND-P4-01`, `FIND-P4-03`).

### Fixed (Testbenches, Constraints, Build & Scripts)
- `testbench/system/tb_hazard_integration.sv`, `tb_cpu_forwarding.sv`: Fixed `load_imem` to use `u_imem.write_word(i * 4, prog[i])` (`FIND-P3-01`).
- `testbench/system/tb_soc_bus_integration.sv` & `testbench/unit/tb_*.sv`: Canonicalized `req_i`/`m_req_i`/`s*_req_o`/`MEM_SIZE_BYTES` (`FIND-P4-01`).
- `testbench/phase5/tb_arch_test.sv`, `tb_differential.sv`, `tb_random_regression.sv`, `verification/coverage/functional_coverage_monitor.sv`: Fixed `rv32i_soc_top` ports, `dut.u_cpu_core.*` hierarchy, `$readmemh` loading, `$fatal` timeout, and 4-bit `irq_sources_i` (`FIND-P5-01`, `FIND-P5-02`).
- `constraints/rv32i_soc.sdc`, `constraints/rv32i_soc_exceptions.sdc`: Fixed `ext_irq_i` and `spi_cs_no[*]` ports; removed `rst_ni` false path (`FIND-P4-04`).
- `synthesis/yosys/synth_sky130.ys`, `physical_design/openroad/config.mk`: Removed Tcl `if` from `.ys` script and nonexistent `pdn.cfg` reference (`FIND-P6-01`, `FIND-P6-02`).
- `Makefile`, `scripts/run_phase*.sh`, `scripts/compare_phase7_ppa.py`: Added `test_phase2` alias, stage arguments, numeric PPA delta/% calculation, and removed all `|| true` / false `exit 0` success reporting (`FIND-BLD-01`, `FIND-BLD-02`, `FIND-AUT-01`, `FIND-P7-01`, `FIND-P7-02`).

### Added
- Static audit tools: `scripts/audit_repository.py`, `check_rtl_interfaces.py`, `check_sdc_ports.py`, `check_documentation_links.py`, `check_make_targets.sh`, `check_script_error_handling.sh`.
- GitHub Actions CI: `.github/workflows/rtl-regression.yml`.
- Evidence & audit reports: `docs/evidence_index.md` and 12 files under `reports/audit/`.
