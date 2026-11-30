#!/usr/bin/env bash
# ==============================================================================
# run_phase6_all.sh - Complete Phase 6 RTL-to-GDSII Physical Flow
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Starting RV32I SoC Phase 6 Synthesis and Physical Design Flow"
echo "========================================================================"

STAGE_FAIL=0

run_stage() {
    local stage_name="$1"
    local script_cmd="$2"
    local is_mandatory="$3"

    echo "--- Executing Stage: $stage_name ---"
    if ! bash "$script_cmd"; then
        echo "[ERROR] Stage '$stage_name' failed with non-zero exit code."
        if [ "$is_mandatory" = "mandatory" ]; then
            echo "[FATAL] Prerequisite stage failed. Halting physical design flow."
            exit 1
        fi
        STAGE_FAIL=1
    else
        echo "[SUCCESS] Stage '$stage_name' completed."
    fi
    echo ""
}

# 1. Preflight environment and toolchain check
run_stage "Environment Precheck" "scripts/run_phase6_precheck.sh" "mandatory"

# 2. Logic Synthesis
run_stage "Logic Synthesis" "scripts/run_phase6_synthesis.sh" "mandatory"

# 3. Static Timing Analysis (Pre-Route)
run_stage "Pre-Route STA" "scripts/run_phase6_sta.sh" "mandatory"

# 4. OpenROAD P&R Flow (Floorplan -> Placement -> CTS -> Route)
run_stage "Place and Route" "scripts/run_phase6_pnr.sh" "mandatory"

# 5. Physical Verification (DRC & LVS)
run_stage "Design Rule Check (DRC)" "scripts/run_phase6_drc.sh" "optional"
run_stage "Layout vs Schematic (LVS)" "scripts/run_phase6_lvs.sh" "optional"

if [ "$STAGE_FAIL" -ne 0 ]; then
    echo "========================================================================"
    echo " WARNING: Flow finished with warnings or optional verification failures."
    echo "========================================================================"
    exit 2
fi

echo "========================================================================"
echo " Phase 6 Physical Design Flow Completed Successfully."
echo "========================================================================"
exit 0
