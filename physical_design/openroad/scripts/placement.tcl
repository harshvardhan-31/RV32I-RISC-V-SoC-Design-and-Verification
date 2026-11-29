# ==============================================================================
# OpenROAD Stage: Standard Cell Placement
# ==============================================================================

read_db build/pnr/1_floorplan.odb

# 1. Global Placement
global_placement -density 0.55 -pad_left 2 -pad_right 2

# 2. Timing-Driven Placement Optimization
estimate_parasitics -placement
repair_design
repair_tie_fanout -separation 50 "sky130_fd_sc_hd__conb_1/HI"
repair_tie_fanout -separation 50 "sky130_fd_sc_hd__conb_1/LO"

# 3. Detailed Placement (Legalize cell locations)
detailed_placement
check_placement -verbose

# Write out placement DEF and ODB
write_db build/pnr/2_placement.odb
write_def build/pnr/2_placement.def
puts "\[OpenROAD\] Placement complete."
