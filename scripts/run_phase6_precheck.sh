#!/usr/bin/env bash
# ==============================================================================
# run_phase6_precheck.sh - Preflight Tool and PDK Availability Audit
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Phase 6 Preflight Check: ASIC Physical Design Environment Audit"
echo "========================================================================"

STATUS=0

check_cmd() {
    local name="$1"
    local cmd="$2"
    if command -v "$cmd" &> /dev/null; then
        local ver
        ver=$("$cmd" --version 2>&1 | head -n 1 || echo "installed")
        echo "[FOUND] $name: $ver"
    else
        echo "[MISSING] $name ($cmd) not found in PATH."
        STATUS=1
    fi
}

echo "--- 1. EDA Tool Binaries ---"
check_cmd "Yosys Synthesis" "yosys"
check_cmd "OpenSTA" "sta"
check_cmd "OpenROAD" "openroad"
check_cmd "KLayout" "klayout"
check_cmd "Magic VLSI" "magic"
check_cmd "Netgen LVS" "netgen"

echo ""
echo "--- 2. SkyWater SKY130 PDK Check ---"
PDK_DIR="${PDK_ROOT:-/usr/local/share/pdk}/sky130A"
if [ -d "$PDK_DIR" ]; then
    echo "[FOUND] SKY130 PDK directory: $PDK_DIR"
    LIB_PATH="$PDK_DIR/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
    if [ -f "$LIB_PATH" ]; then
        echo "[FOUND] Standard Cell Liberty: $LIB_PATH"
    else
        echo "[MISSING] Liberty file not found at: $LIB_PATH"
        STATUS=1
    fi
else
    echo "[MISSING] PDK_ROOT not found at: $PDK_DIR"
    STATUS=1
fi

echo ""
if [ "$STATUS" -eq 0 ]; then
    echo ">>> All Phase 6 tools and PDK files are available. Ready for physical design."
else
    echo ">>> Missing tools or PDK collateral detected."
    echo ">>> Phase 6 scripts will report: Not run (toolchain unavailable in host environment)."
fi
echo "========================================================================"
exit $STATUS
