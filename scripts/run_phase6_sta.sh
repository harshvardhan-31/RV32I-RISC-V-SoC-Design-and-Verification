#!/usr/bin/env bash
# run_phase6_sta.sh - Executes OpenSTA Static Timing Analysis
set -euo pipefail

mkdir -p reports/timing/{pre_route,post_route}

if ! command -v sta &> /dev/null; then
    echo "[STATUS] OpenSTA Not run (OpenSTA unavailable in host environment)"
    exit 0
fi

echo "=== Running Pre-Route STA ==="
sta physical_design/sta/sta_pre_route.tcl | tee reports/timing/pre_route/sta.log

if [ -f "build/pnr/rv32i_soc_top_routed.v" ]; then
    echo "=== Running Post-Route STA ==="
    sta physical_design/sta/sta_post_route.tcl | tee reports/timing/post_route/sta.log
fi
