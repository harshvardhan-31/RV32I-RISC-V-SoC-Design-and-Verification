#!/usr/bin/env bash
# run_phase7_baseline.sh - Extracts and Records Phase 6 PPA Baseline
set -euo pipefail

echo "=== Extracting Phase 6 PPA Baseline Metrics ==="
mkdir -p reports/optimization/baseline

if ! command -v yosys &> /dev/null || ! command -v sta &> /dev/null; then
    echo "[BLOCKED] PPA Baseline NOT RUN (Yosys/OpenSTA unavailable in host environment)"
    exit 2
fi

bash scripts/run_phase6_synthesis.sh sky130
bash scripts/run_phase6_sta.sh pre_route
echo "[PASS] Baseline metrics extracted to reports/optimization/baseline/"
