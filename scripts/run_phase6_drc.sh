#!/usr/bin/env bash
# run_phase6_drc.sh - Executes Physical Design Rule Checking (DRC)
set -euo pipefail

mkdir -p reports/drc

if ! command -v klayout &> /dev/null && ! command -v magic &> /dev/null; then
    echo "[BLOCKED] DRC NOT RUN (KLayout/Magic unavailable in host environment)"
    exit 2
fi

GDS_FILE="build/pnr/rv32i_soc_top.gds"
if [ ! -f "$GDS_FILE" ]; then
    echo "[BLOCKED] DRC NOT RUN (GDSII layout $GDS_FILE not generated)"
    exit 2
fi

PDK_DIR="${PDK_ROOT:-/usr/local/share/pdk}/sky130A"
DRC_DECK="$PDK_DIR/libs.tech/klayout/drc/sky130A_mr.drc"
if command -v klayout &> /dev/null && [ -f "$DRC_DECK" ]; then
    echo "=== Running KLayout DRC ==="
    klayout -b -r "$DRC_DECK" -rd input="$GDS_FILE" -rd report="reports/drc/drc_report.lyrdb" 2>&1 | tee reports/drc/drc.log
else
    echo "[BLOCKED] DRC rule deck missing at: $DRC_DECK"
    exit 2
fi
