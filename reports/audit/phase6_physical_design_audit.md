# Phase 6 Synthesis and Physical Design Audit Report

- **Target Files**: `synthesis/yosys/*`, `constraints/*`, `physical_design/openroad/*`, `physical_design/sta/*`, `scripts/run_phase6_*.sh`
- **Status**: `BLOCKED` (Yosys, OpenSTA, OpenROAD, SKY130 PDK, and 64× OpenRAM 2 KiB macros unavailable)

## Findings & Fixes
1. **FIND-P6-01 (HIGH — Fixed)**: `synthesis/yosys/synth_sky130.ys` contained Tcl `if {![info exists env(PDK_ROOT)]}` syntax inside a `.ys` Yosys script (not Tcl mode), which causes a syntax error under `yosys -s`.
   - **Fix**: Converted `synth_sky130.ys` to valid pure Yosys script syntax.
2. **FIND-P6-02 (MEDIUM — Fixed)**: `physical_design/openroad/config.mk` exported `PDN_CFG = $(CURDIR)/physical_design/openroad/pdn.cfg`, referencing a nonexistent file.
   - **Fix**: Removed the broken `PDN_CFG` reference and documented default `sky130hd` PDN usage.
3. **FIND-P6-03 (HIGH — Fixed)**: `constraints/rv32i_soc.sdc` and `rv32i_soc_exceptions.sdc` had invalid port names (`ext_irq_i[*]`, `spi_cs_n_o[*]`) and a contradictory `set_false_path -from [get_ports rst_ni]`.
   - **Fix**: Corrected to `ext_irq_i` and `spi_cs_no[*]` and removed the global reset false path.

## Physical Design Execution Matrix (Honest Status)
- Generic Yosys synthesis: `NOT RUN` (Yosys unavailable)
- SKY130 mapping: `BLOCKED` (Yosys/SKY130 PDK & 64× OpenRAM macros missing)
- Pre-route STA / Post-route STA: `NOT RUN` (OpenSTA unavailable)
- Floorplan / Placement / CTS / Routing / GDSII / DRC / LVS: `BLOCKED` (OpenROAD, KLayout/Magic, Netgen, and OpenRAM macros missing)
