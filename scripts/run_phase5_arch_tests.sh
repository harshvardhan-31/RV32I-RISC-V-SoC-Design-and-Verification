#!/usr/bin/env bash
# run_phase5_arch_tests.sh - Executes ACT4 compliance test suite
set -euo pipefail

echo "=== Running Phase 5 Architectural Compliance Tests ==="
mkdir -p reports/verification/phase5/arch_tests build/phase5

if ! command -v iverilog &> /dev/null; then
    echo "[STATUS] Not run (iverilog unavailable in host environment)"
    exit 0
fi

iverilog -g2012 -Wall \
    -I rtl/core -I rtl/memory -I rtl/bus -I rtl/peripherals -I rtl/top \
    -o build/phase5/tb_arch_test.vvp \
    testbench/phase5/tb_arch_test.sv \
    rtl/core/*.sv rtl/memory/*.sv rtl/bus/*.sv rtl/peripherals/*.sv rtl/top/rv32i_soc_top.sv

vvp build/phase5/tb_arch_test.vvp +HEX_FILE=programs/hex/arch_test_default.hex | tee reports/verification/phase5/arch_tests/act_sim.log
