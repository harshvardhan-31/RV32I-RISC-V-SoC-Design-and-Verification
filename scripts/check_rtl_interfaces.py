#!/usr/bin/env python3
"""
check_rtl_interfaces.py
Static RTL hierarchy, port, parameter, and reset-policy checker for SystemVerilog files.
"""

import os
import re
import sys

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
RTL_DIR = os.path.join(REPO_ROOT, "rtl")


def strip_comments(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    text = re.sub(r"//.*", "", text)
    return text


def parse_modules(sv_files):
    modules = {}
    duplicates = []
    for path in sv_files:
        with open(path, "r", encoding="utf-8", errors="replace") as f:
            raw = strip_comments(f.read())

        for m in re.finditer(
            r"\bmodule\s+(\w+)\s*(?:#\s*\((.*?)\))?\s*\((.*?)\)\s*;",
            raw,
            flags=re.DOTALL,
        ):
            mod_name = m.group(1)
            param_block = m.group(2) or ""
            port_block = m.group(3) or ""

            params = set(re.findall(r"\bparameter\b(?:\s+\w+|\s*\[[^\]]+\])*\s+(\w+)\s*=", param_block))
            ports = {}
            for line in port_block.split(","):
                line = line.strip()
                if not line:
                    continue
                pm = re.match(r"^(input|output|inout)\b(.*)$", line, flags=re.DOTALL)
                if pm:
                    direction = pm.group(1)
                    rest = pm.group(2).strip()
                    name_m = re.search(r"(\w+)\s*(?:\[[^\]]*\])?\s*$", rest)
                    if name_m:
                        ports[name_m.group(1)] = direction

            if mod_name in modules:
                duplicates.append((mod_name, path))
            modules[mod_name] = {
                "path": os.path.relpath(path, REPO_ROOT),
                "params": params,
                "ports": ports,
                "raw": raw,
            }
    return modules, duplicates


def check_instantiations(modules):
    errors = []
    for mod_name, info in modules.items():
        raw = info["raw"]
        # Match module instantiations: <target_mod> [#(...)] <inst_name> (...);
        pattern = re.compile(
            r"\b(\w+)\s*(?:#\s*\((.*?)\))?\s+(\w+)\s*\((.*?)\)\s*;",
            flags=re.DOTALL,
        )
        for m in pattern.finditer(raw):
            target = m.group(1)
            if target in ("module", "always_ff", "always_comb", "if", "else", "case", "for", "assign", "function", "task"):
                continue
            if target not in modules:
                continue
            param_ovr = m.group(2) or ""
            inst_name = m.group(3)
            conn_block = m.group(4) or ""

            # Check parameter overrides
            for pm in re.finditer(r"\.(\w+)\s*\(", param_ovr):
                pname = pm.group(1)
                if pname not in modules[target]["params"]:
                    errors.append(
                        f"{info['path']}: {inst_name} ({target}) invalid parameter override .{pname}"
                    )

            # Check named port connections
            for cm in re.finditer(r"\.(\w+)\s*\(", conn_block):
                port = cm.group(1)
                if port not in modules[target]["ports"]:
                    errors.append(
                        f"{info['path']}: {inst_name} ({target}) invalid port .{port}"
                    )
    return errors


def check_reset_polarity(sv_files):
    warnings = []
    for path in sv_files:
        with open(path, "r", encoding="utf-8", errors="replace") as f:
            raw = strip_comments(f.read())
        if re.search(r"always_ff\s*@\s*\([^)]*negedge\s+rst_ni", raw):
            warnings.append(
                f"{os.path.relpath(path, REPO_ROOT)}: uses asynchronous negedge rst_ni (baseline is synchronous active-low)"
            )
    return warnings


def main():
    sv_files = []
    for root, _, files in os.walk(RTL_DIR):
        for fn in sorted(files):
            if fn.endswith(".sv"):
                sv_files.append(os.path.join(root, fn))

    modules, duplicates = parse_modules(sv_files)
    inst_errors = check_instantiations(modules)
    reset_warnings = check_reset_polarity(sv_files)

    print(f"[RTL_CHECK] Parsed {len(modules)} modules across {len(sv_files)} files.")
    for mod_name, path in duplicates:
        print(f"[FAIL] Duplicate module declaration: {mod_name} in {path}")
    for err in inst_errors:
        print(f"[FAIL] {err}")
    for warn in reset_warnings:
        print(f"[WARN] {warn}")

    if duplicates or inst_errors or reset_warnings:
        sys.exit(1)
    print("[PASS] All RTL module interfaces, parameter overrides, and reset policies are consistent.")
    sys.exit(0)


if __name__ == "__main__":
    main()
