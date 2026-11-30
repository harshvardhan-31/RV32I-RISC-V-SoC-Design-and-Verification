#!/usr/bin/env bash
# run_phase7_ppa_comparison.sh - Compares Baseline vs Optimized Metrics
set -euo pipefail

echo "=== Generating PPA Optimization Comparison Report ==="
mkdir -p reports/optimization

PYTHON_CMD="python3"
if ! command -v python3 &> /dev/null; then PYTHON_CMD="python"; fi

if command -v $PYTHON_CMD &> /dev/null; then
    $PYTHON_CMD scripts/compare_phase7_ppa.py \
        --baseline reports/optimization/baseline/metrics.csv \
        --optimized reports/optimization/optimized/metrics.csv \
        --out-md reports/optimization/ppa_comparison.md \
        --out-csv reports/optimization/ppa_comparison.csv
else
    echo "[STATUS] Python unavailable; comparison templates preserved in reports/optimization/"
fi
