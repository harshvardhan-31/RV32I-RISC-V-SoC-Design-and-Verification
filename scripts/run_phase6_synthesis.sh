#!/usr/bin/env bash
# run_phase6_synthesis.sh - Executes Yosys Logic Synthesis and Tech Mapping
# Usage: bash scripts/run_phase6_synthesis.sh [generic|sky130|all]
set -euo pipefail

STAGE="${1:-all}"
mkdir -p build/synthesis reports/synthesis/{generic,sky130}

if ! command -v yosys &> /dev/null; then
    echo "[BLOCKED] Synthesis NOT RUN (Yosys unavailable in host environment)"
    exit 2
fi

run_generic() {
    echo "=== Running Generic Synthesis ==="
    yosys -s synthesis/yosys/synth_generic.ys 2>&1 | tee reports/synthesis/generic/synth.log
    test -f build/synthesis/rv32i_soc_top_generic.v
}

run_sky130() {
    echo "=== Running SKY130 Technology Mapping ==="
    PDK_DIR="${PDK_ROOT:-/usr/local/share/pdk}/sky130A"
    LIB_PATH="${SKY130_LIB:-$PDK_DIR/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}"
    if [ ! -f "$LIB_PATH" ]; then
        echo "[BLOCKED] SKY130 Liberty missing at: $LIB_PATH"
        exit 2
    fi
    if [ ! -d "physical_design/macros" ] || [ ! -f "physical_design/macros/sky130_sram_2kbyte_1rw1r_32x512_8.lib" ]; then
        echo "[BLOCKED] OpenRAM 2 KiB SRAM macro Liberty missing from physical_design/macros/."
        echo "          Full-SoC SKY130 synthesis with SRAM macros is BLOCKED."
        exit 2
    fi
    yosys -s synthesis/yosys/synth_sky130.ys 2>&1 | tee reports/synthesis/sky130/synth.log
    test -f build/synthesis/rv32i_soc_top_sky130.v
}

case "$STAGE" in
    generic) run_generic ;;
    sky130)  run_sky130 ;;
    all)     run_generic; run_sky130 ;;
    *)
        echo "[ERROR] Unknown synthesis stage: $STAGE (expected: generic|sky130|all)"
        exit 1
        ;;
esac
