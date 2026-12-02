#!/usr/bin/env bash
# ==============================================================================
# run_phase5_regression.sh - Complete Phase 5 Verification & Validation Regression
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Starting RV32I SoC Phase 5 Verification & Validation Regression"
echo "========================================================================"

mkdir -p reports/verification/phase5/{arch_tests,iss,random,failures}
mkdir -p reports/coverage/phase5
mkdir -p build/phase5

LOG="reports/verification/phase5/regression.log"
: > "$LOG"

# Check mandatory simulation toolchain availability
echo "[CHECK] Verifying installed toolchains..."
TOOLCHAIN_AVAILABLE=1

if ! command -v iverilog &> /dev/null || ! command -v vvp &> /dev/null; then
    echo "[BLOCKED] Icarus Verilog (iverilog/vvp) not found in PATH." | tee -a "$LOG"
    TOOLCHAIN_AVAILABLE=0
fi

if [ "$TOOLCHAIN_AVAILABLE" -eq 0 ]; then
    echo "------------------------------------------------------------------------" | tee -a "$LOG"
    echo " STATUS: BLOCKED / NOT RUN (Icarus Verilog unavailable in host environment)." | tee -a "$LOG"
    echo "------------------------------------------------------------------------" | tee -a "$LOG"
    exit 2
fi

FAIL=0
BLOCKED=0

run_mandatory() {
    local name="$1"
    local cmd="$2"
    echo "[REGRESSION] Running $name..." | tee -a "$LOG"
    set +e
    bash "$cmd" 2>&1 | tee -a "$LOG"
    local rc=${PIPESTATUS[0]}
    set -e
    if [ "$rc" -eq 2 ]; then
        echo "[BLOCKED] $name returned BLOCKED (exit 2)." | tee -a "$LOG"
        BLOCKED=1
    elif [ "$rc" -ne 0 ]; then
        echo "[FAIL] $name failed (exit $rc)." | tee -a "$LOG"
        FAIL=1
    else
        echo "[PASS] $name passed." | tee -a "$LOG"
    fi
}

# Mandatory Baseline Regressions (Phases 2, 3, 4)
run_mandatory "Phase 2 Simulation Suite" "scripts/run_phase2_sim.sh"
run_mandatory "Phase 3 Simulation Suite" "scripts/run_phase3_sim.sh"
run_mandatory "Phase 4 Simulation Suite" "scripts/run_phase4_sim.sh"

# Phase 5 Test Suites (propagate failure / blocked status)
run_mandatory "Phase 5 Architectural Tests (ACT4)" "scripts/run_phase5_arch_tests.sh"
run_mandatory "Phase 5 Differential ISS Tests (Spike)" "scripts/run_phase5_iss.sh"
run_mandatory "Phase 5 Constrained-Random Regression" "scripts/run_phase5_random.sh"
run_mandatory "Phase 5 Coverage Collection" "scripts/run_phase5_coverage.sh"

echo "========================================================================" | tee -a "$LOG"
if [ "$FAIL" -ne 0 ]; then
    echo " RESULT: FAIL - One or more Phase 5 regression stages failed." | tee -a "$LOG"
    exit 1
elif [ "$BLOCKED" -ne 0 ]; then
    echo " RESULT: BLOCKED / PARTIALLY VERIFIED - Optional/external toolchains missing." | tee -a "$LOG"
    exit 2
else
    echo " RESULT: PASS - All Phase 5 Verification Regression Stages Passed." | tee -a "$LOG"
    exit 0
fi
