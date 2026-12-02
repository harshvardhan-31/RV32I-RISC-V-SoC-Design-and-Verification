#!/usr/bin/env bash
# run_phase7_area_optimization.sh - Standard Cell & Memory Area Analysis
set -euo pipefail

echo "=== Running Standard Cell and Memory Area Optimization Analysis ==="
mkdir -p reports/optimization/area

if ! command -v yosys &> /dev/null; then
    echo "[BLOCKED] Area Analysis NOT RUN (Yosys unavailable in host environment)"
    exit 2
fi

PDK_DIR="${PDK_ROOT:-/usr/local/share/pdk}/sky130A"
LIB_PATH="${SKY130_LIB:-$PDK_DIR/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}"
if [ ! -f "$LIB_PATH" ]; then
    echo "[BLOCKED] Area Analysis NOT RUN (SKY130 Liberty missing at $LIB_PATH)"
    exit 2
fi

if [ ! -f "physical_design/macros/sky130_sram_2kbyte_1rw1r_32x512_8.lib" ]; then
    echo "[BLOCKED] Full-SoC Area Analysis BLOCKED (64x OpenRAM 2 KiB SRAM macro Liberty missing)"
    exit 2
fi

yosys -s synthesis/yosys/synth_sky130.ys 2>&1 | tee reports/optimization/area/area_synth.log
