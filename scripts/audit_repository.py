#!/usr/bin/env python3
"""
audit_repository.py
Master static repository audit runner for RV32I RISC-V SoC.
Executes RTL interface, SDC port, and documentation link checks, streams output,
and records the complete audit log to reports/audit/static_audit.log.
"""

import os
import subprocess
import sys

SCRIPTS_DIR = os.path.dirname(os.path.abspath(__file__))
REPO_ROOT = os.path.abspath(os.path.join(SCRIPTS_DIR, ".."))
AUDIT_LOG = os.path.join(REPO_ROOT, "reports", "audit", "static_audit.log")


def run_check(name, script_name, log_fp):
    script_path = os.path.join(SCRIPTS_DIR, script_name)
    header = f"=== Sub-Check: {name} ({script_name}) ==="
    print(header, flush=True)
    log_fp.write(header + "\n")

    proc = subprocess.run(
        [sys.executable, script_path],
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        check=False,
    )
    if proc.stdout:
        print(proc.stdout, end="", flush=True)
        log_fp.write(proc.stdout)

    status = "PASS" if proc.returncode == 0 else f"FAIL (exit {proc.returncode})"
    footer = f"--- Result [{script_name}]: {status} ---\n"
    print(footer, flush=True)
    log_fp.write(footer + "\n")
    return proc.returncode


def main():
    os.makedirs(os.path.dirname(AUDIT_LOG), exist_ok=True)
    checks = [
        ("RTL Interface & Reset Check", "check_rtl_interfaces.py"),
        ("SDC Port Validation", "check_sdc_ports.py"),
        ("Documentation Link & Path Check", "check_documentation_links.py"),
    ]

    failures = []
    with open(AUDIT_LOG, "w", encoding="utf-8") as log_fp:
        for name, script in checks:
            rc = run_check(name, script, log_fp)
            if rc != 0:
                failures.append((name, script, rc))

        if failures:
            summary = f"[FAIL] Repository audit failed ({len(failures)} failing check(s)): " + ", ".join(
                f"{s} (exit {rc})" for _, s, rc in failures
            )
            print(summary, flush=True)
            log_fp.write(summary + "\n")
            sys.exit(1)

        summary = "[PASS] All automated static repository audit checks passed."
        print(summary, flush=True)
        log_fp.write(summary + "\n")
        sys.exit(0)


if __name__ == "__main__":
    main()
