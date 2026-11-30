#!/usr/bin/env bash
# ==============================================================================
# run_phase7_precheck.sh - Preflight Audit of Optimization Tools & Collateral
# ==============================================================================
set -euo pipefail

echo "========================================================================"
echo " Phase 7 Preflight Check: Optimization and Sign-off Environment"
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
check_cmd "Yosys Logic Synthesis" "yosys"
check_cmd "OpenSTA Timing Engine" "sta"
check_cmd "OpenROAD P&R Engine" "openroad"
check_cmd "Python 3 Interpreter" "python3"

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
echo "--- 3. SRAM Macro Collateral Check ---"
MACRO_DIR="physical_design/macros"
if [ -d "$MACRO_DIR" ] && [ -f "$MACRO_DIR/sky130_sram_2kbyte_1rw1r_32x512_8.lef" ]; then
    echo "[FOUND] OpenRAM 2 KiB macro collateral present."
else
    echo "[BLOCKED] OpenRAM 2 KiB macro collateral (.lef/.gds/.lib) missing from $MACRO_DIR"
    echo "          Full-chip ASIC sign-off gated upon SRAM macro compilation."
fi

echo "========================================================================"
exit $STATUS
