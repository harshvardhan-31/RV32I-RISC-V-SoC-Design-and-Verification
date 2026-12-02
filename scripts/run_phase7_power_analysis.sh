#!/usr/bin/env bash
# run_phase7_power_analysis.sh - Activity-Based and Vectorless Power Analysis
set -euo pipefail

echo "=== Running Power Estimation and Activity Analysis ==="
mkdir -p reports/optimization/power

if ! command -v sta &> /dev/null; then
    echo "[BLOCKED] Power Analysis NOT RUN (OpenSTA unavailable in host environment)"
    exit 2
fi

NETLIST="build/synthesis/rv32i_soc_top_sky130.v"
if [ ! -f "$NETLIST" ]; then
    echo "[BLOCKED] Power Analysis requires synthesized netlist $NETLIST"
    exit 2
fi

PDK_DIR="${PDK_ROOT:-/usr/local/share/pdk}/sky130A"
LIB_FILE="${SKY130_LIB:-$PDK_DIR/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}"
VCD_FILE="${VCD_FILE:-sim_out/tb_rv32i_soc_top.vcd}"

if [ ! -f "$LIB_FILE" ]; then
    echo "[BLOCKED] SKY130 Liberty missing at $LIB_FILE"
    exit 2
fi

if [ ! -f "$VCD_FILE" ]; then
    echo "[BLOCKED] Activity-based power requires VCD/SAIF file (missing: $VCD_FILE)."
    echo "          Run vectorless estimation explicitly or generate VCD via simulation first."
    exit 2
fi

cat << EOF > build/synthesis/power_run.tcl
read_liberty $LIB_FILE
read_verilog $NETLIST
link_design rv32i_soc_top
source constraints/rv32i_soc.sdc
read_vcd -scope tb_rv32i_soc_top/dut $VCD_FILE
report_power -digits 6
exit
EOF

sta build/synthesis/power_run.tcl 2>&1 | tee reports/optimization/power/sta_power.log
echo "[PASS] Activity-based power analysis completed (see reports/optimization/power/sta_power.log)."
