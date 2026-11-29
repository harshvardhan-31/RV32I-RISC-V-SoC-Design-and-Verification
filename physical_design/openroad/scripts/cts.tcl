# ==============================================================================
# OpenROAD Stage: Clock Tree Synthesis (TritonCTS)
# ==============================================================================

read_db build/pnr/2_placement.odb

# Configure CTS Buffers and Inverters
set_wire_rc -signal -layer met2
set_wire_rc -clock  -layer met3

clock_tree_synthesis -root_buf sky130_fd_sc_hd__clkbuf_16 \
                     -buf_list "sky130_fd_sc_hd__clkbuf_4 sky130_fd_sc_hd__clkbuf_8 sky130_fd_sc_hd__clkbuf_16" \
                     -sink_clustering_enable

# Legalize clock tree buffers
detailed_placement

# Write out CTS DEF and ODB
write_db build/pnr/3_cts.odb
write_def build/pnr/3_cts.def
puts "\[OpenROAD\] CTS complete."
