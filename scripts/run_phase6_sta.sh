#!/usr/bin/env bash
# run_phase6_sta.sh - Executes OpenSTA Static Timing Analysis
# Usage: bash scripts/run_phase6_sta.sh [pre_route|post_route|all]
set -euo pipefail

STAGE="${1:-all}"
mkdir -p reports/timing/{pre_route,post_route}

if ! command -v sta &> /dev/null; then
    echo "[BLOCKED] OpenSTA NOT RUN (sta binary unavailable in host environment)"
    exit 2
fi

run_pre_route() {
    if [ ! -f "build/synthesis/rv32i_soc_top_sky130.v" ]; then
        echo "[BLOCKED] Pre-Route STA requires build/synthesis/rv32i_soc_top_sky130.v"
        exit 2
    fi
    echo "=== Running Pre-Route STA ==="
    sta physical_design/sta/sta_pre_route.tcl 2>&1 | tee reports/timing/pre_route/sta.log
}

run_post_route() {
    if [ ! -f "build/pnr/rv32i_soc_top_routed.v" ]; then
        echo "[BLOCKED] Post-Route STA requires build/pnr/rv32i_soc_top_routed.v"
        exit 2
    fi
    echo "=== Running Post-Route STA ==="
    sta physical_design/sta/sta_post_route.tcl 2>&1 | tee reports/timing/post_route/sta.log
}

case "$STAGE" in
    pre_route)  run_pre_route ;;
    post_route) run_post_route ;;
    all)        run_pre_route; run_post_route ;;
    *)
        echo "[ERROR] Unknown STA stage: $STAGE (expected: pre_route|post_route|all)"
        exit 1
        ;;
esac
