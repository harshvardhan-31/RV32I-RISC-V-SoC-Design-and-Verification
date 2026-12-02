#!/usr/bin/env bash
# check_make_targets.sh - Validates Makefile targets and referenced scripts
set -euo pipefail

MAKEFILE="Makefile"
FAIL=0

echo "=== Checking Makefile targets and script references ==="

if ! grep -q "^test_phase2:" "$MAKEFILE"; then
    echo "[FAIL] Missing test_phase2 target in Makefile"
    FAIL=1
fi

if ! grep -q "^test_all:" "$MAKEFILE"; then
    echo "[FAIL] Missing test_all target in Makefile"
    FAIL=1
fi

while IFS= read -r script_ref; do
    if [ ! -f "$script_ref" ]; then
        echo "[FAIL] Makefile references missing script: $script_ref"
        FAIL=1
    fi
done < <(grep -oE 'scripts/[A-Za-z0-9_.-]+\.(sh|py)' "$MAKEFILE" | sort -u)

if [ "$FAIL" -ne 0 ]; then
    exit 1
fi
echo "[PASS] Makefile targets and script references verified."
