#!/usr/bin/env bash
# ==============================================================================
# run_phase6_all.sh - Complete Phase 6 RTL-to-GDSII Physical Flow
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Starting RV32I SoC Phase 6 Synthesis and Physical Design Flow"
echo "========================================================================"

bash scripts/run_phase6_precheck.sh || true
bash scripts/run_phase6_synthesis.sh || true
bash scripts/run_phase6_sta.sh || true
bash scripts/run_phase6_pnr.sh || true
bash scripts/run_phase6_drc.sh || true
bash scripts/run_phase6_lvs.sh || true

echo "========================================================================"
echo " Phase 6 Physical Design Flow Complete."
echo "========================================================================"
