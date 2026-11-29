#!/usr/bin/env bash
# run_phase6_floorplan.sh - Executes Floorplan and Pin Placement
set -euo pipefail

mkdir -p build/pnr reports/physical_design

if ! command -v openroad &> /dev/null; then
    echo "[STATUS] Floorplanning Not run (OpenROAD unavailable in host environment)"
    exit 0
fi

openroad physical_design/openroad/scripts/floorplan.tcl | tee reports/physical_design/floorplan.log
