# Phase 6 Changelog: Synthesis and Physical Design

## Added Files

### Synthesis & Timing Constraints
* `constraints/rv32i_soc.sdc`: 50 MHz (20.0 ns) main clock, clock uncertainty (0.50 ns setup, 0.25 ns hold), input/output delays (4.0 ns), 20 fF output load
* `constraints/rv32i_soc_exceptions.sdc`: False path exceptions for asynchronous pads (`uart_rx_i`, `spi_miso_i`, `ext_irq_i`) to 1st synchronizer stage
* `constraints/README.md`: Timing constraints guide
* `synthesis/yosys/rtl_sources.f`: Explicit RTL manifest for synthesis
* `synthesis/yosys/synth_generic.ys`: Technology-independent synthesis script
* `synthesis/yosys/synth_sky130.ys`: SkyWater 130nm technology mapping script
* `synthesis/yosys/synth.ys`: Default synthesis runner
* `synthesis/yosys/memory_mapping.md`: Memory inference analysis
* `synthesis/yosys/README.md`: Yosys directory manual

### Physical Design & OpenROAD Flow
* `physical_design/openroad/config.mk`: OpenROAD-flow-scripts configuration
* `physical_design/openroad/README.md`: OpenROAD guide
* `physical_design/openroad/scripts/floorplan.tcl`: Floorplanning, pin placement, and PDN generation
* `physical_design/openroad/scripts/placement.tcl`: Global and detailed placement
* `physical_design/openroad/scripts/cts.tcl`: Clock Tree Synthesis (TritonCTS)
* `physical_design/openroad/scripts/routing.tcl`: Global and detailed routing (TritonRoute)
* `physical_design/openroad/scripts/final_reports.tcl`: SPEF extraction and GDSII export
* `physical_design/sta/README.md`: OpenSTA guide
* `physical_design/sta/sta_pre_route.tcl`: Post-synthesis timing script
* `physical_design/sta/sta_post_route.tcl`: Post-route timing script with SPEF
* `physical_design/sta/sta_reports.tcl`: Common timing reporting procedures

### Engineering Documentation
* `docs/phase6_implementation_decisions.md`: Clock frequency, memory strategy, and physical flow decisions
* `docs/phase6_toolchain_setup.md`: Ubuntu/WSL2 toolchain installation guide
* `docs/phase6_pdk_setup.md`: SkyWater SKY130 PDK setup via Volare
* `docs/phase6_tool_versions.md`: Pinned tool and PDK revisions
* `docs/phase6_synthesis_report.md`: Synthesis hierarchy and structural analysis
* `docs/phase6_timing_analysis.md`: STA critical paths and constraints analysis
* `docs/phase6_floorplan.md`: Core dimensions, PDN grid, and pin placement
* `docs/phase6_placement.md`: Global and detailed placement methodology
* `docs/phase6_clock_tree.md`: TritonCTS clock tree distribution
* `docs/phase6_routing.md`: FastRoute and TritonRoute routing flow
* `docs/phase6_memory_implementation.md`: SRAM hard macros vs standard cells
* `docs/phase6_physical_verification.md`: KLayout/Magic DRC and Netgen LVS
* `docs/phase6_known_limitations.md`: Tool availability and memory macro blockers

### Automation & Reports
* `scripts/run_phase6_precheck.sh`: Environment preflight audit script
* `scripts/run_phase6_synthesis.sh`: Synthesis execution script
* `scripts/run_phase6_sta.sh`: Static timing analysis script
* `scripts/run_phase6_floorplan.sh`: Floorplanning execution script
* `scripts/run_phase6_pnr.sh`: Complete OpenROAD P&R execution script
* `scripts/run_phase6_drc.sh`: DRC execution script
* `scripts/run_phase6_lvs.sh`: LVS execution script
* `scripts/run_phase6_all.sh`: Top-level flow script
* `reports/physical_design/phase5_readiness.md`: Phase 5 sign-off gate audit
* `reports/synthesis/README.md`: Synthesis logs directory
* `reports/timing/README.md`: Timing logs directory
* `reports/physical_design/README.md`: P&R logs directory
* `reports/drc/README.md`: DRC logs directory
* `reports/lvs/README.md`: LVS logs directory
* `PHASE6_README.md`: Phase 6 overview and quickstart guide

## Modified Files
* `Makefile`: Added Phase 6 targets (`phase6_precheck`, `synth_generic`, `synth_sky130`, `sta_pre_route`, `floorplan`, `place`, `cts`, `route`, `sta_post_route`, `drc`, `lvs`, `phase6_all`)
* `README.md`: Updated project status to Phase 6
* `docs/development_roadmap.md`: Updated Phase 6 status
* `docs/synthesis_and_physical_design.md`: Updated flow architecture
