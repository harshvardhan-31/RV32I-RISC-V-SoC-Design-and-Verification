#!/usr/bin/env bash
# run_phase5_random.sh - Executes Constrained-Random Instruction Regression
set -euo pipefail

echo "=== Running Phase 5 Constrained-Random Regression ==="
mkdir -p reports/verification/phase5/random build/phase5

if ! command -v python3 &> /dev/null && ! command -v python &> /dev/null; then
    echo "[STATUS] Not run (python unavailable in host environment)"
    exit 0
fi

PYTHON_CMD="python3"
if ! command -v python3 &> /dev/null; then PYTHON_CMD="python"; fi

$PYTHON_CMD verification/random/random_test_runner.py --count 10 --output-dir reports/verification/phase5/random
$PYTHON_CMD verification/random/random_test_checker.py --results-dir reports/verification/phase5/random
