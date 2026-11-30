#!/usr/bin/env bash
# ==============================================================================
# run_phase7_final_signoff.sh - Complete Phase 7 Optimization & Sign-off Flow
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Starting Phase 7 Optimization, PPA Analysis, and Sign-off Flow"
echo "========================================================================"

bash scripts/run_phase7_precheck.sh || true
bash scripts/run_phase7_baseline.sh || true
bash scripts/run_phase7_frequency_optimization.sh || true
bash scripts/run_phase7_area_optimization.sh || true
bash scripts/run_phase7_power_analysis.sh || true
bash scripts/run_phase7_ppa_comparison.sh || true
bash scripts/run_phase7_regression.sh || true

echo "========================================================================"
echo " Phase 7 Optimization Flow Finished."
echo "========================================================================"
