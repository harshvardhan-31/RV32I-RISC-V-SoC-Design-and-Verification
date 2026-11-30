#!/usr/bin/env bash
# run_phase7_baseline.sh - Extracts and Records Phase 6 PPA Baseline
set -euo pipefail

echo "=== Extracting Phase 6 PPA Baseline Metrics ==="
mkdir -p reports/optimization/baseline

if ! command -v yosys &> /dev/null || ! command -v sta &> /dev/null; then
    echo "[STATUS] PPA Baseline Not run (EDA tools unavailable in host environment)"
    echo "[STATUS] Logging baseline configuration parameters to reports/optimization/baseline/"
    cat << 'EOF' > reports/optimization/baseline/baseline_summary.md
# Phase 6 Baseline Configuration
- Target Frequency: 50.0 MHz (20.0 ns)
- PDK: SkyWater SKY130 (sky130_fd_sc_hd)
- Core Utilization: 45%
- Clock Slew: 0.20 ns
- Clock Uncertainty: 0.50 ns setup, 0.25 ns hold
- Memory Architecture: 64 KiB IMEM + 64 KiB DMEM (128 KiB total)
- Execution Status: Awaiting EDA tool invocation inside Linux container
EOF
    exit 0
fi

# Run synthesis and timing to generate baseline reports if tools exist
bash scripts/run_phase6_synthesis.sh
bash scripts/run_phase6_sta.sh
echo "[SUCCESS] Baseline metrics extracted to reports/optimization/baseline/"
