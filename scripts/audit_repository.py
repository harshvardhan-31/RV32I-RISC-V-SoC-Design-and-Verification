#!/usr/bin/env python3
"""
audit_repository.py
Master static repository audit runner for RV32I RISC-V SoC.
Executes RTL interface, SDC port, and documentation link checks.
"""

import os
import subprocess
import sys

SCRIPTS_DIR = os.path.dirname(os.path.abspath(__file__))


def run_check(name, script_name):
    script_path = os.path.join(SCRIPTS_DIR, script_name)
    print(f"--- Running {name} ({script_name}) ---")
    proc = subprocess.run([sys.executable, script_path], check=False)
    return proc.returncode


def main():
    checks = [
        ("RTL Interface & Reset Check", "check_rtl_interfaces.py"),
        ("SDC Port Validation", "check_sdc_ports.py"),
        ("Documentation Link & Path Check", "check_documentation_links.py"),
    ]
    failures = 0
    for name, script in checks:
        rc = run_check(name, script)
        if rc != 0:
            failures += 1
        print()

    if failures:
        print(f"[FAIL] Repository audit completed with {failures} failing check(s).")
        sys.exit(1)
    print("[PASS] All automated static repository audit checks passed.")
    sys.exit(0)


if __name__ == "__main__":
    main()
