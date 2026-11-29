#!/usr/bin/env bash
# run_phase6_pnr.sh - Executes OpenROAD P&R Flow (Floorplan, Placement, CTS, Route)
set -euo pipefail

mkdir -p build/pnr reports/physical_design reports/drc reports/lvs

if ! command -v openroad &> /dev/null; then
    echo "[STATUS] OpenROAD P&R Not run (OpenROAD unavailable in host environment)"
    exit 0
fi

echo "=== Step 1: Floorplanning ==="
openroad physical_design/openroad/scripts/floorplan.tcl | tee reports/physical_design/floorplan.log

echo "=== Step 2: Placement ==="
openroad physical_design/openroad/scripts/placement.tcl | tee reports/physical_design/placement.log

echo "=== Step 3: Clock Tree Synthesis ==="
openroad physical_design/openroad/scripts/cts.tcl | tee reports/physical_design/cts.log

echo "=== Step 4: Routing ==="
openroad physical_design/openroad/scripts/routing.tcl | tee reports/physical_design/routing.log

echo "=== Step 5: Final Reports & Export ==="
openroad physical_design/openroad/scripts/final_reports.tcl | tee reports/physical_design/final_reports.log
