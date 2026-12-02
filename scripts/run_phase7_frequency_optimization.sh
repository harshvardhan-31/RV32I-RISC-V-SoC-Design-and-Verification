#!/usr/bin/env bash
# run_phase7_frequency_optimization.sh - Frequency Sweep and Timing Optimization
set -euo pipefail

echo "=== Running Frequency Sweep and Timing Optimization ==="
mkdir -p reports/optimization/timing_sweep

PERIODS=("25.0" "20.0" "16.66" "15.0" "12.5")
FREQS=("40 MHz" "50 MHz" "60 MHz" "66 MHz" "80 MHz")

if ! command -v sta &> /dev/null; then
    echo "[BLOCKED] Frequency Sweep NOT RUN (OpenSTA unavailable in host environment)"
    exit 2
fi

if [ ! -f "build/synthesis/rv32i_soc_top_sky130.v" ]; then
    echo "[BLOCKED] Frequency Sweep requires synthesized netlist build/synthesis/rv32i_soc_top_sky130.v"
    exit 2
fi

for i in "${!PERIODS[@]}"; do
    P="${PERIODS[$i]}"
    F="${FREQS[$i]}"
    echo "--- Testing Period $P ns ($F) ---"
    export CLK_PERIOD_NS="$P"
    sta physical_design/sta/sta_pre_route.tcl 2>&1 | tee "reports/optimization/timing_sweep/sta_${P}ns.log"
done
echo "[PASS] Frequency sweep completed."
