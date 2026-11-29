# ==============================================================================
# OpenSTA Pre-Route Timing Analysis (Post-Synthesis)
# ==============================================================================

# Environment paths
if {![info exists env(PDK_ROOT)]} { set env(PDK_ROOT) "/usr/local/share/pdk" }
set LIB_FILE "$env(PDK_ROOT)/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
set NETLIST  "build/synthesis/rv32i_soc_top_sky130.v"
set SDC_FILE "constraints/rv32i_soc.sdc"
set OUT_DIR  "reports/timing/pre_route"

# 1. Read Liberty
read_liberty $LIB_FILE

# 2. Read Netlist
read_verilog $NETLIST
link_design rv32i_soc_top

# 3. Read Timing Constraints
source $SDC_FILE

# 4. Load Reporting Helper
source "physical_design/sta/sta_reports.tcl"

# 5. Run STA and Output Reports
generate_sta_reports $OUT_DIR "pre_route"
exit
