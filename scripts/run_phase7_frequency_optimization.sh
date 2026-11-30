#!/usr/bin/env bash
# run_phase7_frequency_optimization.sh - Frequency Sweep and Timing Optimization
set -euo pipefail

echo "=== Running Frequency Sweep and Timing Optimization ==="
mkdir -p reports/optimization/timing_sweep

PERIODS=("25.0" "20.0" "16.66" "15.0" "12.5")
FREQS=("40 MHz" "50 MHz" "60 MHz" "66 MHz" "80 MHz")

if ! command -v sta &> /dev/null; then
    echo "[STATUS] Frequency Sweep Not run (OpenSTA unavailable in host environment)"
    exit 0
fi

for i in "${!PERIODS[@]}"; do
    P="${PERIODS[$i]}"
    F="${FREQS[$i]}"
    echo "--- Testing Period $P ns ($F) ---"
    export CLK_PERIOD_NS="$P"
    sta physical_design/sta/sta_pre_route.tcl | tee "reports/optimization/timing_sweep/sta_${P}ns.log"
done
echo "[SUCCESS] Frequency sweep completed."
