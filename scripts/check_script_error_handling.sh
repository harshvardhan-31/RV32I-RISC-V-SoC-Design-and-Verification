#!/usr/bin/env bash
# check_script_error_handling.sh - Audits shell scripts for strict error handling
set -euo pipefail

FAIL=0
echo "=== Auditing shell scripts for error handling & || true suppression ==="

for sh_file in scripts/*.sh; do
    if ! grep -q "set -euo pipefail" "$sh_file"; then
        echo "[FAIL] $sh_file missing 'set -euo pipefail'"
        FAIL=1
    fi
    if grep -E 'bash\s+.*\|\|\s*true' "$sh_file"; then
        echo "[FAIL] $sh_file suppresses mandatory sub-script failure with '|| true'"
        FAIL=1
    fi
done

if [ "$FAIL" -ne 0 ]; then
    exit 1
fi
echo "[PASS] All shell scripts enforce strict error propagation."
