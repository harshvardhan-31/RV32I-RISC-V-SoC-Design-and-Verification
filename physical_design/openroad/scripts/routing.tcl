# ==============================================================================
# OpenROAD Stage: Global & Detailed Routing
# ==============================================================================

read_db build/pnr/3_cts.odb

# 1. Global Routing (FastRoute)
set_global_routing_layer_adjustment met1 0.5
set_global_routing_layer_adjustment met2 0.5
set_global_routing_layer_adjustment met3 0.3
set_global_routing_layer_adjustment met4 0.0
set_global_routing_layer_adjustment met5 0.0

global_route -guide_file build/pnr/route.guide \
             -congestion_report_file reports/physical_design/congestion.rpt

# 2. Detailed Routing (TritonRoute)
detailed_route -guide build/pnr/route.guide \
               -output_drc reports/drc/triton_drc.rpt \
               -output_maze build/pnr/maze.log

# Write out routed DEF and ODB
write_db build/pnr/4_routed.odb
write_def build/pnr/4_routed.def
puts "\[OpenROAD\] Routing complete."
