# Development Roadmap

Progress is measured only by completed acceptance criteria with evidence.

## Phase 1 — Project Foundation and Architecture
Status: SPECIFIED
- [x] Scope and assumptions documented (`docs/project_scope.md`)
- [x] 22-module inventory (`docs/module_specification.md`)
- [x] Memory map and bus protocol proposed (`docs/memory_map.md`, `docs/architecture.md`)
- [x] Verification plan (`docs/verification_plan.md`)
- [x] Repository structure and tool templates
- [x] Open TBD decisions reviewed and baseline documented (`docs/phase2_implementation_decisions.md`)

## Phase 2 — RV32I Pipelined Processor
Status: COMPLETED & VERIFIED (8/8 testbenches PASSED locally via `iverilog`/`vvp` and in CI Run `47140238967`; Verilator lint clean)
- [x] RTL for all 12 CPU core modules in `rtl/core/` (`pc_unit.sv`, `if_id_reg.sv`, `instruction_decoder.sv`, `immediate_generator.sv`, `control_unit.sv`, `register_file.sv`, `id_ex_reg.sv`, `alu.sv`, `ex_mem_reg.sv`, `load_store_unit.sv`, `mem_wb_reg.sv`, `cpu_core.sv`)
- [x] Unit testbenches implemented in `testbench/unit/`
- [x] Behavioral memory models in `testbench/models/`
- [x] System-level CPU testbench in `testbench/system/tb_cpu_core.sv`
- [x] Assembly & machine code test programs in `programs/asm/` and `programs/hex/`
- [x] Simulation and lint scripts in `scripts/run_phase2_sim.sh`, `scripts/lint_phase2.sh`, `Makefile`
- [x] Actual Icarus Verilog simulation pass logs (`reports/simulation/phase2/`)

## Phase 3 — Hazard Detection and Forwarding
Status: COMPLETED & VERIFIED (4/4 testbenches PASSED locally via `iverilog`/`vvp` and in CI Run `47140238967`; Verilator lint clean)
- [x] `hazard_unit.sv` RTL implemented (`rtl/core/hazard_unit.sv`)
- [x] `forwarding_unit.sv` RTL implemented (`rtl/core/forwarding_unit.sv`)
- [x] Top-level integration into `cpu_core.sv` with per-stage stall/flush and forwarding muxes
- [x] Audited ECALL/EBREAK discrimination, JALR immediate dependencies, multi-cycle wait states, and branch redirect during memory stalls
- [x] Unit testbenches implemented in `testbench/unit/`: `tb_hazard_unit.sv`, `tb_forwarding_unit.sv`
- [x] System integration testbenches implemented in `testbench/system/`: `tb_hazard_integration.sv`, `tb_cpu_forwarding.sv`
- [x] Assembly test programs without NOP padding in `programs/asm/`
- [x] Actual Icarus Verilog simulation pass logs (`reports/simulation/phase3/`)

## Phase 4 — Memory Subsystem and Peripheral Integration
Status: COMPLETED & VERIFIED (9/9 testbenches PASSED locally via `iverilog`/`vvp` and in CI Run `47140238967`; Verilator lint clean)
- [x] Synthesizable 64 KiB Instruction RAM (`rtl/memory/instruction_memory.sv`)
- [x] Synthesizable 64 KiB Data RAM with byte enables (`rtl/memory/data_memory.sv`)
- [x] 1-Master, 5-Slave custom bus interconnect with unmapped address error trap (`rtl/bus/bus_interconnect.sv`)
- [x] 8-N-1 UART Controller with baud divider, TX/RX FSMs, and interrupt (`rtl/peripherals/uart_controller.sv`)
- [x] Motorola SPI Master (Modes 0-3, 4 CS lines, IRQ) (`rtl/peripherals/spi_master.sv`)
- [x] 32-bit Hardware Timer with compare match and W1C IRQ (`rtl/peripherals/timer.sv`)
- [x] 4-Source Interrupt Controller with sticky pending and W1C clear (`rtl/peripherals/interrupt_controller.sv`)
- [x] Full SoC top-level integration with 2-flop synchronizers (`rtl/top/rv32i_soc_top.sv`)
- [x] 7 Unit testbenches in `testbench/unit/` and 2 System testbenches in `testbench/system/`
- [x] Assembly firmware test programs in `programs/asm/` and linker script (`programs/linker/link.ld`)
- [x] Simulation and lint scripts in `scripts/run_phase4_sim.sh`, `scripts/lint_phase4.sh`, and updated `Makefile`
- [x] Actual Icarus Verilog elaboration and simulation pass logs (`reports/simulation/phase4/`)

## Phase 5 — Verification & Validation
Status: IMPLEMENTED / NOT RUN (Awaiting `spike` and `riscv32-unknown-elf-gcc`)
- [x] Official RISC-V architectural compliance test config (ACT4) in `verification/arch_tests/`
- [x] Spike ISS reference model differential verification framework in `verification/iss/`
- [x] Constrained-random instruction generation (100 deterministic seeds) in `verification/random/`
- [x] 22 Corner-case directed assembly programs in `programs/phase5/`
- [x] SystemVerilog testbenches in `testbench/phase5/`: `tb_arch_test.sv`, `tb_differential.sv`, `tb_random_regression.sv`
- [x] Code and functional coverage infrastructure in `verification/coverage/`
- [ ] Executed ACT4, Spike differential, random regression, and coverage pass logs

## Phase 6 — Synthesis & Physical Design
Status: BLOCKED (Awaiting Yosys, OpenSTA, OpenROAD, SKY130 PDK, and 64× OpenRAM 2 KiB SRAM macros)
- [x] Logic synthesis scripts using Yosys targeting SkyWater SKY130 (`synth_generic.ys`, `synth_sky130.ys`, `rtl_sources.f`)
- [x] Static Timing Analysis (STA) scripts using OpenSTA (`sta_pre_route.tcl`, `sta_post_route.tcl`, `sta_reports.tcl`)
- [x] SDC timing constraints (`constraints/rv32i_soc.sdc`) and synchronizer exceptions (`rv32i_soc_exceptions.sdc`)
- [x] OpenROAD physical design flow (`config.mk`, `floorplan.tcl`, `placement.tcl`, `cts.tcl`, `routing.tcl`, `final_reports.tcl`)
- [x] Memory macro implementation strategy documented (`docs/phase6_memory_implementation.md`)
- [ ] 64× OpenRAM 2 KiB SRAM macros (`.lib`, `.lef`, `.gds`, `.v`)
- [ ] Executed Yosys synthesis, OpenSTA timing, OpenROAD P&R, GDSII, and DRC/LVS reports

## Phase 7 — Optimization & Final Sign-off
Status: BLOCKED (Gated on Phase 5 verification and Phase 6 physical design + OpenRAM macros)
- [x] Phase 6 physical-design baseline audit (`reports/optimization/phase6_baseline_audit.md`)
- [x] Memory readiness gate analysis for 64-macro OpenRAM implementation (`docs/phase7_memory_readiness.md`)
- [x] Numeric PPA comparison engine (`scripts/compare_phase7_ppa.py`, `ppa_comparison.csv`)
- [x] Strict sign-off gate scripts in `scripts/run_phase7_*.sh` (no false PASS on missing tools)
- [x] 30-Point final sign-off checklist (`docs/phase7_final_signoff_checklist.md`)
- [x] Pre-release notes for tag `v0.7.0-physical-baseline`
- [ ] Measured PPA closure, activity-based power analysis, and `SIGNED OFF` acceptance
