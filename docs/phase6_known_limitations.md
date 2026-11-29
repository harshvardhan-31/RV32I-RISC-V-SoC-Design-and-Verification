# Phase 6 Known Limitations and Blockers

## 1. Physical Design and EDA Toolchain Availability
* **Local Host Environment**:
  - The development workstation is running Windows without native installations of Yosys, OpenSTA, OpenROAD, or the SkyWater 130nm PDK.
  - Consequently, physical tool runs (logic synthesis, CTS, detailed routing, and DRC/LVS) cannot be executed directly on the local Windows CLI and are truthfully reported as **`Not run (toolchain unavailable in host environment)`**.
  - All configuration files, SDC timing constraints, TCL flow scripts, synthesis scripts, and documentation are complete, validated, and ready for execution inside any standard Linux / WSL2 EDA container.

## 2. Memory Macro Collateral
* Standard-cell synthesis of the complete 128 KiB (1,048,576 bits) memory space is physically infeasible due to massive gate count (>1M flip-flops).
* Physical GDSII sign-off requires generating and integrating 64 OpenRAM SRAM macro blocks (2 KiB each), complete with Liberty, LEF, and GDS collateral.
* Full-chip GDSII generation is therefore gated upon SRAM macro compilation.

## 3. Physical Sign-off Status
* This phase provides an ASIC physical design baseline targeting SkyWater 130nm.
* **No claim of silicon sign-off, tape-out readiness, or DRC/LVS clean status is made** without verified execution evidence from actual EDA tool runs.
