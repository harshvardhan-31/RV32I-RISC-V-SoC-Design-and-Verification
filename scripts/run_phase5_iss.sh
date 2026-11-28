#!/usr/bin/env bash
# run_phase5_iss.sh - Executes Differential Testing vs Spike Reference Model
set -euo pipefail

echo "=== Running Phase 5 Differential ISS Verification ==="
mkdir -p reports/verification/phase5/iss build/phase5

if ! command -v iverilog &> /dev/null || ! command -v spike &> /dev/null; then
    echo "[STATUS] Not run (toolchain unavailable in host environment)"
    exit 0
fi

iverilog -g2012 -Wall \
    -I rtl/core -I rtl/memory -I rtl/bus -I rtl/peripherals -I rtl/top \
    -o build/phase5/tb_differential.vvp \
    testbench/phase5/tb_differential.sv \
    rtl/core/*.sv rtl/memory/*.sv rtl/bus/*.sv rtl/peripherals/*.sv rtl/top/rv32i_soc_top.sv

vvp build/phase5/tb_differential.vvp +TRACE_FILE=reports/verification/phase5/iss/dut_trace.json

python3 verification/iss/reference_runner.py --elf programs/bin/diff_test.elf --log reports/verification/phase5/iss/spike.log
python3 verification/iss/differential_checker.py --dut-trace reports/verification/phase5/iss/dut_trace.json --ref-trace reports/verification/phase5/iss/spike.log
