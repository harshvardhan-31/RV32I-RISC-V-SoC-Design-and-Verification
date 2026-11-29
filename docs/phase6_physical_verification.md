# Phase 6 Physical Verification: DRC and LVS

## 1. Design Rule Checking (DRC)
* **Engine**: KLayout / Magic VLSI
* **Technology Deck**: SkyWater SKY130A tech rules (`sky130A.magicrc`)
* **Checks Performed**:
  * Metal minimum width and spacing
  * Via enclosure and overlap
  * Minimum area rules
  * Diffusion, polysilicon, and well contact spacing
  * Antenna ratio violations

## 2. Layout Versus Schematic (LVS)
* **Engine**: Netgen
* **Deck**: `sky130A_setup.tcl`
* **Verification Scope**:
  * Compares extracted SPICE netlist from layout against synthesized gate-level Verilog netlist (`rv32i_soc_top_sky130.v`).
  * Verifies power (`VDD`) and ground (`VSS`) continuity across all standard cells.
