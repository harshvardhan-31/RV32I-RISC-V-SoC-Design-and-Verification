#!/usr/bin/env bash
# run_phase5_coverage.sh - Collects and Summarizes Coverage Metrics
set -euo pipefail

echo "=== Running Phase 5 Coverage Extraction ==="
mkdir -p reports/coverage/phase5

PYTHON_CMD="python3"
if ! command -v python3 &> /dev/null; then PYTHON_CMD="python"; fi

if command -v $PYTHON_CMD &> /dev/null; then
    $PYTHON_CMD verification/coverage/coverage_summary.py --output-dir reports/coverage/phase5/
else
    echo "[STATUS] Not run (python unavailable in host environment)"
fi
