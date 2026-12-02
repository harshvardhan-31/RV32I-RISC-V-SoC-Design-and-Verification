#!/usr/bin/env bash
# ==============================================================================
# run_phase7_final_signoff.sh - Complete Phase 7 Optimization & Sign-off Gate
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Starting Phase 7 Optimization, PPA Analysis, and Sign-off Flow"
echo "========================================================================"

mkdir -p reports/optimization
FAIL=0
BLOCKED=0

run_gate() {
    local name="$1"
    local script="$2"
    echo "--- Gate: $name ---"
    set +e
    bash "$script"
    local rc=$?
    set -e
    if [ "$rc" -eq 0 ]; then
        echo "[PASS] $name"
    elif [ "$rc" -eq 2 ]; then
        echo "[BLOCKED] $name (exit 2)"
        BLOCKED=1
    else
        echo "[FAIL] $name (exit $rc)"
        FAIL=1
    fi
    echo ""
}

run_gate "Environment & SRAM Macro Precheck" "scripts/run_phase7_precheck.sh"
run_gate "Phase 6 Baseline PPA Extraction"   "scripts/run_phase7_baseline.sh"
run_gate "Frequency Optimization Sweep"      "scripts/run_phase7_frequency_optimization.sh"
run_gate "Area & Memory Optimization"        "scripts/run_phase7_area_optimization.sh"
run_gate "Power Analysis"                    "scripts/run_phase7_power_analysis.sh"
run_gate "PPA Comparison"                    "scripts/run_phase7_ppa_comparison.sh"
run_gate "Functional Regression"             "scripts/run_phase7_regression.sh"

echo "========================================================================"
if [ "$FAIL" -ne 0 ]; then
    echo " FINAL SIGN-OFF STATUS: FAILED (one or more mandatory gates failed)"
    echo "========================================================================"
    exit 1
elif [ "$BLOCKED" -ne 0 ]; then
    echo " FINAL SIGN-OFF STATUS: BLOCKED (mandatory EDA/SRAM/verification gates incomplete)"
    echo "========================================================================"
    exit 2
else
    echo " FINAL SIGN-OFF STATUS: PASSED (all mandatory gates verified)"
    echo "========================================================================"
    exit 0
fi
