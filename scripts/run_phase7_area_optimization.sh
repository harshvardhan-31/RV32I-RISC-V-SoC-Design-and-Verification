#!/usr/bin/env bash
# run_phase7_area_optimization.sh - Standard Cell & Memory Area Analysis
set -euo pipefail

echo "=== Running Standard Cell and Memory Area Optimization Analysis ==="
mkdir -p reports/optimization/area

if ! command -v yosys &> /dev/null; then
    echo "[STATUS] Area Analysis Not run (Yosys unavailable in host environment)"
    exit 0
fi

yosys -s synthesis/yosys/synth_sky130.ys | tee reports/optimization/area/area_synth.log
