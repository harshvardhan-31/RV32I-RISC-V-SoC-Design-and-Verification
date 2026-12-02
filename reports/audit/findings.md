# Master Audit Findings Register

See machine-readable register in [findings.csv](findings.csv).

## Summary of Findings

| Finding ID | Phase | Severity | File(s) | Status |
|---|---|---|---|---|
| `FIND-P2-01` | Phase 2 | CRITICAL | `rtl/core/cpu_core.sv` | Fixed (1-cycle IMEM PC alignment + skid buffer + redirect squash) |
| `FIND-P3-01` | Phase 3 | CRITICAL | `testbench/system/tb_hazard_integration.sv`, `tb_cpu_forwarding.sv` | Fixed (`write_word(i*4, prog[i])` instead of 8-bit `mem[i]`) |
| `FIND-P4-01` | Phase 4 | CRITICAL | `rtl/top/rv32i_soc_top.sv`, `timer.sv`, `interrupt_controller.sv`, Phase 4 TBs | Fixed (`req_i`/`m_req_i`/`s*_req_o` and `MEM_SIZE_BYTES`) |
| `FIND-P4-02` | Phase 4 | CRITICAL | `data_memory.sv`, `uart_controller.sv`, `spi_master.sv` | Fixed (`&& !ready_o` strict 1-cycle completion pulse) |
| `FIND-P4-03` | Phase 4 | HIGH | `timer.sv`, `interrupt_controller.sv`, `rv32i_soc_top.sv` | Fixed (synchronous active-low reset; removed `raw_irq_prev`) |
| `FIND-P4-04` | Phase 4 | HIGH | `constraints/rv32i_soc.sdc`, `rv32i_soc_exceptions.sdc` | Fixed (`ext_irq_i`, `spi_cs_no[*]`, removed `rst_ni` false path) |
| `FIND-P5-01` | Phase 5 | CRITICAL | `testbench/phase5/tb_*.sv` | Fixed (ports, `dut.u_cpu_core.*`, `$readmemh`, `$fatal` timeout) |
| `FIND-P5-02` | Phase 5 | HIGH | `verification/coverage/functional_coverage_monitor.sv` | Fixed (`irq_sources_i` `[3:0]`) |
| `FIND-P5-03` | Phase 5 | MEDIUM | `docs/phase5_known_limitations.md` | Fixed (4 IRQ sources; `PENDING`/`ENABLE`/`CLEAR`/`PRIORITY`) |
| `FIND-P6-01` | Phase 6 | HIGH | `synthesis/yosys/synth_sky130.ys` | Fixed (removed Tcl `if` from `.ys` script) |
| `FIND-P6-02` | Phase 6 | MEDIUM | `physical_design/openroad/config.mk` | Fixed (removed missing `pdn.cfg` reference) |
| `FIND-P7-01` | Phase 7 | HIGH | `scripts/compare_phase7_ppa.py` | Fixed (real numeric delta/% + provenance + status) |
| `FIND-P7-02` | Phase 7 | CRITICAL | `scripts/run_phase7_*.sh` | Fixed (removed `|| true`, real power/signoff gates) |
| `FIND-P7-03` | Phase 7 | HIGH | `README.md`, `docs/development_roadmap.md`, `FINAL_SIGNOFF_SUMMARY.md` | Fixed (status reconciliation + `docs/evidence_index.md`) |
| `FIND-BLD-01` | Build | CRITICAL | `Makefile` | Fixed (`test_phase2: test` alias + `.PHONY`) |
| `FIND-BLD-02` | Build | HIGH | `Makefile` | Fixed (explicit stage args for Phase 6 targets) |
| `FIND-AUT-01` | Automation | CRITICAL | `scripts/run_phase5_regression.sh`, `run_phase4_sim.sh` | Fixed (removed `|| true`, exit `2` on missing tools) |
