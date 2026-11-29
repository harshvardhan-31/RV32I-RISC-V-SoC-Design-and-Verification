# ==============================================================================
# OpenROAD Stage: Parasitics, Final Reports, and GDSII Export
# ==============================================================================

read_db build/pnr/4_routed.odb

# 1. Parasitic RC Extraction (SPEF)
extract_parasitics -ext_model_file $env(PDK_ROOT)/sky130A/libs.tech/openroad/rcx_rules.rules
write_spef build/pnr/rv32i_soc_top.spef

# 2. Write Routed Verilog Netlist
write_verilog build/pnr/rv32i_soc_top_routed.v

# 3. Write GDSII Layout
# Uses KLayout or OpenROAD gds export with stream-in LEF/GDS collateral
# write_gds -layermap $env(PDK_ROOT)/sky130A/libs.tech/openroad/sky130hd.layermap build/pnr/rv32i_soc_top.gds

puts "\[OpenROAD\] SPEF and routed netlist generated."
