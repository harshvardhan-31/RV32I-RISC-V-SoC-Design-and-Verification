# Central Evidence Index — RV32I RISC-V SoC

Every status claim across `README.md`, `docs/development_roadmap.md`, and `FINAL_SIGNOFF_SUMMARY.md` is backed by the artifacts and execution records below.

| Phase | Claimed Status | Supporting Evidence / Artifact | Host Execution Status |
|---|---|---|---|
| **Phase 1** | `SPECIFIED` | [phase1_architecture_audit.md](../reports/audit/phase1_architecture_audit.md), [architecture.md](architecture.md), [memory_map.md](memory_map.md) | Static audit verified |
| **Phase 2** | `IMPLEMENTED` | [phase2_rtl_audit.md](../reports/audit/phase2_rtl_audit.md), `rtl/core/*.sv`, [execution_status.log](../reports/simulation/phase2/execution_status.log) | Simulation `NOT RUN` (`iverilog` unavailable on Windows host; CI via `.github/workflows/rtl-regression.yml`) |
| **Phase 3** | `IMPLEMENTED` | [phase3_rtl_audit.md](../reports/audit/phase3_rtl_audit.md), `rtl/core/hazard_unit.sv`, `rtl/core/forwarding_unit.sv`, [execution_status.log](../reports/simulation/phase3/execution_status.log) | Simulation `NOT RUN` (`iverilog` unavailable on Windows host) |
| **Phase 4** | `IMPLEMENTED` | [phase4_rtl_audit.md](../reports/audit/phase4_rtl_audit.md), `rtl/top/rv32i_soc_top.sv`, `rtl/bus/bus_interconnect.sv`, `rtl/memory/*.sv`, `rtl/peripherals/*.sv` | Static interface/reset/SDC checks `PASS`; simulation `NOT RUN` |
| **Phase 5** | `IMPLEMENTED / NOT RUN` | [phase5_verification_audit.md](../reports/audit/phase5_verification_audit.md), `testbench/phase5/*.sv`, `verification/` | `NOT RUN` (`iverilog`, `verilator`, `spike`, `riscv32-unknown-elf-gcc` unavailable) |
| **Phase 6** | `BLOCKED` | [phase6_physical_design_audit.md](../reports/audit/phase6_physical_design_audit.md), [phase6_baseline_audit.md](../reports/optimization/phase6_baseline_audit.md), `constraints/rv32i_soc.sdc` | `BLOCKED` (Yosys/OpenSTA/OpenROAD/SKY130 PDK & 64× OpenRAM macros missing) |
| **Phase 7** | `BLOCKED` | [phase7_signoff_audit.md](../reports/audit/phase7_signoff_audit.md), [ppa_comparison.md](../reports/optimization/ppa_comparison.md), [final_audit_summary.md](../reports/audit/final_audit_summary.md) | `BLOCKED` (gated on Phase 5 & Phase 6) |
