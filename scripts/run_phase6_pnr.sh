#!/usr/bin/env bash
# run_phase6_pnr.sh - Executes OpenROAD P&R Flow (Floorplan, Placement, CTS, Route)
# Usage: bash scripts/run_phase6_pnr.sh [floorplan|place|cts|route|all]
set -euo pipefail

STAGE="${1:-all}"
mkdir -p build/pnr reports/physical_design reports/drc reports/lvs

if ! command -v openroad &> /dev/null; then
    echo "[BLOCKED] OpenROAD P&R NOT RUN (openroad binary unavailable in host environment)"
    exit 2
fi

if [ ! -f "build/synthesis/rv32i_soc_top_sky130.v" ]; then
    echo "[BLOCKED] OpenROAD P&R requires synthesized netlist build/synthesis/rv32i_soc_top_sky130.v"
    exit 2
fi

case "$STAGE" in
    floorplan)
        openroad physical_design/openroad/scripts/floorplan.tcl 2>&1 | tee reports/physical_design/floorplan.log
        ;;
    place)
        openroad physical_design/openroad/scripts/placement.tcl 2>&1 | tee reports/physical_design/placement.log
        ;;
    cts)
        openroad physical_design/openroad/scripts/cts.tcl 2>&1 | tee reports/physical_design/cts.log
        ;;
    route)
        openroad physical_design/openroad/scripts/routing.tcl 2>&1 | tee reports/physical_design/routing.log
        ;;
    all)
        openroad physical_design/openroad/scripts/floorplan.tcl 2>&1 | tee reports/physical_design/floorplan.log
        openroad physical_design/openroad/scripts/placement.tcl 2>&1 | tee reports/physical_design/placement.log
        openroad physical_design/openroad/scripts/cts.tcl 2>&1 | tee reports/physical_design/cts.log
        openroad physical_design/openroad/scripts/routing.tcl 2>&1 | tee reports/physical_design/routing.log
        openroad physical_design/openroad/scripts/final_reports.tcl 2>&1 | tee reports/physical_design/final_reports.log
        ;;
    *)
        echo "[ERROR] Unknown P&R stage: $STAGE (expected: floorplan|place|cts|route|all)"
        exit 1
        ;;
esac
