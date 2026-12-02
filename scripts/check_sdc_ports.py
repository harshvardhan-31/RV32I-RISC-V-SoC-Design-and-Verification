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


def extract_paren_block(text, open_idx):
    depth = 0
    for i in range(open_idx, len(text)):
        if text[i] == "(":
            depth += 1
        elif text[i] == ")":
            depth -= 1
            if depth == 0:
                return text[open_idx + 1 : i], i
    return None, -1


def parse_top_ports():
    with open(TOP_SV, "r", encoding="utf-8", errors="replace") as f:
        text = re.sub(r"//.*", "", f.read())
    m = re.search(r"\bmodule\s+rv32i_soc_top\b", text)
    if not m:
        raise RuntimeError("Could not find module rv32i_soc_top")
    cur = m.end()
    while cur < len(text) and text[cur].isspace():
        cur += 1
    if cur < len(text) and text[cur] == "#":
        cur += 1
        while cur < len(text) and text[cur].isspace():
            cur += 1
        if cur < len(text) and text[cur] == "(":
            _, end_p = extract_paren_block(text, cur)
            cur = end_p + 1
            while cur < len(text) and text[cur].isspace():
                cur += 1
    if cur >= len(text) or text[cur] != "(":
        raise RuntimeError("Could not locate rv32i_soc_top port list")
    port_block, _ = extract_paren_block(text, cur)

    ports = {}
    for line in port_block.split(","):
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
    print(f"[PASS] All SDC port references match rv32i_soc_top ({len(ports)} ports verified: {', '.join(sorted(ports))}).")
    sys.exit(0)


if __name__ == "__main__":
    main()
