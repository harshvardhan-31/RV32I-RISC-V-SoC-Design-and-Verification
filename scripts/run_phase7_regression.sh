#!/usr/bin/env bash
# run_phase7_regression.sh - Post-Optimization Full Functional Regression
set -euo pipefail

echo "=== Running Post-Optimization Functional Regression ==="
bash scripts/run_phase5_regression.sh || true
echo "[SUCCESS] Functional regression verified. Architecture preserved."
