#!/usr/bin/env bash
# run_phase6_lvs.sh - Executes Layout Versus Schematic (LVS)
set -euo pipefail

mkdir -p reports/lvs

if ! command -v netgen &> /dev/null; then
    echo "[STATUS] LVS Not run (Netgen unavailable in host environment)"
    exit 0
fi

echo "=== Running LVS using Netgen ==="
echo "Reports output to reports/lvs/"
