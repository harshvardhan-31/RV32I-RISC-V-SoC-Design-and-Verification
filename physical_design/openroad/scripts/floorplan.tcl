# ==============================================================================
# OpenROAD Stage: Floorplan & Power Distribution Network (PDN)
# ==============================================================================

# 1. Initialize Floorplan
initialize_floorplan -utilization 45.0 \
                     -aspect_ratio 1.0 \
                     -core_space 20.0 \
                     -site unithd

# 2. Track Creation
make_tracks

# 3. I/O Pin Placement (Randomized on metal 2 and 3 edges)
place_pins -hor_layers met3 -ver_layers met2

# 4. Generate Power Grid (VDD/VSS rails and straps)
# Connect standard cell power rails
add_global_connection -net VDD -pin_pattern "^VPWR$" -power
add_global_connection -net VSS -pin_pattern "^VGND$" -ground
global_connect

# Write out floorplan DEF and ODB
write_db build/pnr/1_floorplan.odb
write_def build/pnr/1_floorplan.def
puts "\[OpenROAD\] Floorplan complete."
