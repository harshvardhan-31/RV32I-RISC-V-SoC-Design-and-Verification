#!/usr/bin/env python3
"""
check_sdc_ports.py
Validates that every port referenced in constraints/*.sdc exists on rv32i_soc_top
with matching scalar vs vector form.
"""

import os
import re
import sys

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
TOP_SV = os.path.join(REPO_ROOT, "rtl", "top", "rv32i_soc_top.sv")
SDC_FILES = [
    os.path.join(REPO_ROOT, "constraints", "rv32i_soc.sdc"),
    os.path.join(REPO_ROOT, "constraints", "rv32i_soc_exceptions.sdc"),
]


def parse_top_ports():
    with open(TOP_SV, "r", encoding="utf-8", errors="replace") as f:
        text = re.sub(r"//.*", "", f.read())
    m = re.search(r"module\s+rv32i_soc_top\b.*?\((.*?)\)\s*;", text, flags=re.DOTALL)
    if not m:
        raise RuntimeError("Could not parse rv32i_soc_top port list")
    ports = {}
    for line in m.group(1).split(","):
        line = line.strip()
        if not line:
            continue
        is_vec = bool(re.search(r"\[\s*\d+\s*:\s*\d+\s*\]", line))
        nm = re.search(r"(\w+)\s*$", line)
        if nm:
            ports[nm.group(1)] = is_vec
    return ports


def main():
    ports = parse_top_ports()
    errors = []
    for sdc in SDC_FILES:
        if not os.path.isfile(sdc):
            errors.append(f"Missing SDC file: {sdc}")
            continue
        with open(sdc, "r", encoding="utf-8", errors="replace") as f:
            for lineno, line in enumerate(f, 1):
                stripped = line.strip()
                if stripped.startswith("#"):
                    continue
                for gm in re.finditer(r"\[get_ports\s+(\{[^}]+\}|[^\]]+)\]", stripped):
                    tokens = gm.group(1).strip("{}").split()
                    for tok in tokens:
                        has_idx = "[" in tok
                        base = tok.split("[")[0]
                        if base not in ports:
                            errors.append(f"{os.path.relpath(sdc, REPO_ROOT)}:{lineno}: unknown port '{tok}'")
                        elif has_idx and not ports[base]:
                            errors.append(
                                f"{os.path.relpath(sdc, REPO_ROOT)}:{lineno}: scalar port '{base}' indexed as '{tok}'"
                            )
    if errors:
        for e in errors:
            print(f"[FAIL] {e}")
        sys.exit(1)
    print(f"[PASS] All SDC port references match rv32i_soc_top ({len(ports)} ports verified).")
    sys.exit(0)


if __name__ == "__main__":
    main()
