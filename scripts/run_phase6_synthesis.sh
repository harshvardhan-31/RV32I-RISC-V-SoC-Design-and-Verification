#!/usr/bin/env bash
# run_phase6_synthesis.sh - Executes Yosys Logic Synthesis and Tech Mapping
set -euo pipefail

mkdir -p build/synthesis reports/synthesis/{generic,sky130}

if ! command -v yosys &> /dev/null; then
    echo "[STATUS] Synthesis Not run (Yosys unavailable in host environment)"
    exit 0
fi

echo "=== Running Generic Synthesis ==="
yosys -s synthesis/yosys/synth_generic.ys | tee reports/synthesis/generic/synth.log

echo "=== Running SKY130 Technology Mapping ==="
yosys -s synthesis/yosys/synth_sky130.ys | tee reports/synthesis/sky130/synth.log
