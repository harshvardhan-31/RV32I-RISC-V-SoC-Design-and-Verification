# Synthesis and Physical Design Architecture

> **Implementation Baseline (Phase 6)**: Configured targeting the **SkyWater SKY130 (130nm)** process with high-density cells (`sky130_fd_sc_hd`). Complete tool scripts, SDC constraints, and OpenROAD flow automation implemented. In environments without local EDA installations, runs are marked as `Not run (toolchain unavailable in host environment)` without fabricated numbers.

## Flow
```mermaid
flowchart TD
  S[Specification - Phase 1] --> RTL[SystemVerilog RTL - Phase 2-4]
  RTL --> LINT[Lint - Verilator --lint-only]
  LINT --> SIM[Simulation + self-checking TB - Phase 5]
  SIM --> COV[Coverage + regression]
  COV --> SYN[Yosys synthesis - Phase 6]
  SDC[SDC constraints @ 50 MHz] --> SYN
  PDK[SkyWater SKY130 PDK sky130_fd_sc_hd] --> SYN
  SYN --> STA1[Post-synthesis STA - OpenSTA]
  STA1 --> FP[OpenROAD floorplan 45% util]
  FP --> PL[Placement] --> CTS[TritonCTS] --> RT[TritonRoute]
  RT --> STA2[Post-route STA with SPEF]
  STA2 --> DRC[DRC / LVS - Magic, Netgen, KLayout]
  DRC --> GDS[GDSII Layout]
  STA2 -. timing fail .-> SYN
```

## 1. RTL Simulation & Readiness Gate
- Tools: Icarus Verilog (`iverilog -g2012`), Verilator.
- Readiness report: `reports/physical_design/phase5_readiness.md`.

## 2. Yosys Synthesis
- Scripts: `synthesis/yosys/synth_generic.ys` (technology-independent) and `synthesis/yosys/synth_sky130.ys` (SkyWater 130nm mapped).
- Manifest: `synthesis/yosys/rtl_sources.f`.
- Outputs: Gate-level netlist and cell statistics written to `reports/synthesis/`.

## 3. Timing Constraints (SDC)
- File: `constraints/rv32i_soc.sdc` (50 MHz / 20.0 ns main clock target).
- Exceptions: `constraints/rv32i_soc_exceptions.sdc` isolating asynchronous boundaries (`uart_rx_i`, `spi_miso_i`, `ext_irq_i`).

## 4. OpenROAD Physical Design
- Platform: `sky130hd` (OpenROAD-flow-scripts configuration in `physical_design/openroad/config.mk`).
- Scripts: `floorplan.tcl` → `placement.tcl` → `cts.tcl` → `routing.tcl` → `final_reports.tcl`.

## 5. Memory Macro Strategy
- Inferred 128 KiB memory space requires multi-banked SRAM macros (e.g. OpenRAM `sky130_sram_2kbyte_1rw1r_32x512_8`). Detailed in `docs/phase6_memory_implementation.md`.
