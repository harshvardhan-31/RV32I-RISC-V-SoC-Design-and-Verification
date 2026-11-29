# Phase 6: Synthesis and Physical Design Package

## 1. Executive Summary
Phase 6 establishes a complete, reproducible open-source ASIC synthesis and physical-design engineering baseline targeting the **SkyWater SKY130 (130nm)** process using the `sky130_fd_sc_hd` high-density standard-cell library.

```
========================================================================================
                     PHASE 6 RTL-TO-GDSII ASIC FLOW PIPELINE
========================================================================================
   [SystemVerilog RTL] (rv32i_soc_top + Submodules)
           |
           v
   [Yosys Logic Synthesis] (synth_generic.ys -> synth_sky130.ys)
           |
           v
   [OpenSTA Pre-Route Timing] (rv32i_soc.sdc @ 50 MHz / 20 ns target)
           |
           v
   [OpenROAD Floorplanning] (45% Core Utilization, PDN VDD/VSS met1/met4/met5)
           |
           v
   [OpenROAD Placement] (Global RePLace + Detailed Legalization)
           |
           v
   [OpenROAD CTS] (TritonCTS Clock Tree Synthesis with clkbuf_*)
           |
           v
   [OpenROAD Routing] (Global FastRoute + Detailed TritonRoute)
           |
           v
   [OpenROAD Extraction & Post-Route STA] (SPEF RC Parasitics)
           |
           v
   [Physical Verification] (KLayout/Magic DRC & Netgen LVS)
           |
           v
   [GDSII Layout Export]
========================================================================================
```

## 2. Directory Structure of Phase 6 Deliverables
* **Timing Constraints (`constraints/`)**:
  * [rv32i_soc.sdc](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/constraints/rv32i_soc.sdc): 50 MHz (20.0 ns) main clock, clock uncertainty (0.50 ns setup, 0.25 ns hold), input/output delays (4.0 ns), 20 fF output load.
  * [rv32i_soc_exceptions.sdc](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/constraints/rv32i_soc_exceptions.sdc): Cuts timing paths from external asynchronous pads to 1st synchronizer stage flip-flops (`uart_rx_i`, `spi_miso_i`, `ext_irq_i`).
* **Logic Synthesis (`synthesis/yosys/`)**:
  * [rtl_sources.f](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/synthesis/yosys/rtl_sources.f): Explicit source manifest.
  * [synth_generic.ys](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/synthesis/yosys/synth_generic.ys): Technology-independent synthesis and memory inference check.
  * [synth_sky130.ys](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/synthesis/yosys/synth_sky130.ys): SkyWater 130nm mapping via ABC and Liberty.
  * [memory_mapping.md](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/synthesis/yosys/memory_mapping.md): Analysis of 128 KiB memory footprint.
* **Static Timing Analysis (`physical_design/sta/`)**:
  * [sta_pre_route.tcl](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/physical_design/sta/sta_pre_route.tcl) & [sta_post_route.tcl](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/physical_design/sta/sta_post_route.tcl): Pre- and post-route timing analysis.
  * [sta_reports.tcl](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/physical_design/sta/sta_reports.tcl): Automated setup, hold, WNS, TNS, and clock skew reporting procedures.
* **Physical Design Flow (`physical_design/openroad/`)**:
  * [config.mk](file:///C:/Users/Harshvardhan/Downloads/rv32i-riscv-soc-phase1/rv32i-riscv-soc/physical_design/openroad/config.mk): Flow parameters for OpenROAD-flow-scripts.
  * `scripts/`: Modular TCL scripts for floorplanning, placement, CTS, routing, and final export.
* **Automation Scripts (`scripts/`)**:
  * `run_phase6_precheck.sh`, `run_phase6_synthesis.sh`, `run_phase6_sta.sh`, `run_phase6_floorplan.sh`, `run_phase6_pnr.sh`, `run_phase6_drc.sh`, `run_phase6_lvs.sh`, `run_phase6_all.sh`.

## 3. Quickstart Commands
```bash
# Preflight environment check
make phase6_precheck

# Run synthesis
make synth_generic
make synth_sky130

# Run timing analysis
make sta_pre_route

# Run physical design
make floorplan
make place
make cts
make route
make sta_post_route

# Run complete physical flow
make phase6_all
```
