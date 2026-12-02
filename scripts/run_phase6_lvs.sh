#!/usr/bin/env bash
# run_phase6_lvs.sh - Executes Layout Versus Schematic (LVS)
set -euo pipefail

mkdir -p reports/lvs

if ! command -v netgen &> /dev/null; then
    echo "[BLOCKED] LVS NOT RUN (Netgen unavailable in host environment)"
    exit 2
fi

NETLIST="build/pnr/rv32i_soc_top_routed.v"
SPICE_OUT="build/pnr/rv32i_soc_top_extracted.spice"
PDK_DIR="${PDK_ROOT:-/usr/local/share/pdk}/sky130A"
LVS_SETUP="$PDK_DIR/libs.tech/netgen/sky130A_setup.tcl"

if [ ! -f "$NETLIST" ] || [ ! -f "$SPICE_OUT" ] || [ ! -f "$LVS_SETUP" ]; then
    echo "[BLOCKED] LVS NOT RUN (missing routed netlist, extracted SPICE, or Netgen setup)"
    exit 2
fi

echo "=== Running Netgen LVS ==="
netgen -batch lvs "$SPICE_OUT rv32i_soc_top" "$NETLIST rv32i_soc_top" "$LVS_SETUP" reports/lvs/lvs_report.txt 2>&1 | tee reports/lvs/lvs.log
