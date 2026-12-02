#!/usr/bin/env python3
"""
check_rtl_interfaces.py

Checks duplicate SystemVerilog module declarations and the repository reset
policy, then uses a real HDL frontend (Icarus Verilog preferred) to elaborate
the complete rv32i_soc_top hierarchy.

Port/parameter connectivity is deliberately NOT inferred with regexes:
SystemVerilog syntax (ANSI ports, parameter lists, interfaces, macros and
expressions) is too rich for a reliable regular-expression instantiation
parser. The compiler elaboration is the authoritative check for named ports,
parameter overrides and unresolved modules.
"""

from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
RTL_DIR = REPO_ROOT / "rtl"
TOP_MODULE = "rv32i_soc_top"


def strip_comments(text: str) -> str:
    """Remove block and line comments for lightweight declaration checks."""
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    text = re.sub(r"//[^\n]*", "", text)
    return text


def discover_sv_files() -> list[Path]:
    return sorted(p for p in RTL_DIR.rglob("*.sv") if p.is_file())


def check_module_declarations(sv_files: list[Path]) -> list[str]:
    """Detect missing RTL, malformed module termination and duplicate names."""
    errors: list[str] = []
    declarations: dict[str, list[str]] = defaultdict(list)

    if not sv_files:
        return [f"No SystemVerilog source files found under {RTL_DIR}"]

    for path in sv_files:
        raw = path.read_text(encoding="utf-8", errors="replace")
        text = strip_comments(raw)
        rel = path.relative_to(REPO_ROOT).as_posix()

        module_names = re.findall(
            r"\bmodule\s+(?:(?:automatic|static)\s+)?([A-Za-z_][A-Za-z0-9_$]*)",
            text,
        )
        endmodule_count = len(re.findall(r"\bendmodule\b", text))

        for name in module_names:
            declarations[name].append(rel)

        if len(module_names) != endmodule_count:
            errors.append(
                f"{rel}: found {len(module_names)} module declaration(s) "
                f"but {endmodule_count} endmodule token(s)"
            )

    for name, paths in sorted(declarations.items()):
        if len(paths) > 1:
            errors.append(
                f"Duplicate module '{name}' declared in: {', '.join(paths)}"
            )

    if TOP_MODULE not in declarations:
        errors.append(f"Required top module '{TOP_MODULE}' was not found")

    return errors


def check_reset_policy(sv_files: list[Path]) -> list[str]:
    """Enforce the documented synchronous active-low rst_ni convention."""
    errors: list[str] = []
    async_reset_pattern = re.compile(
        r"always_ff\s*@\s*\([^)]*\bnegedge\s+rst_ni\b",
        flags=re.IGNORECASE,
    )

    for path in sv_files:
        text = strip_comments(path.read_text(encoding="utf-8", errors="replace"))
        if async_reset_pattern.search(text):
            rel = path.relative_to(REPO_ROOT).as_posix()
            errors.append(
                f"{rel}: asynchronous 'negedge rst_ni' found; "
                "the project baseline specifies synchronous active-low reset"
            )

    return errors


def run_iverilog_elaboration(sv_files: list[Path]) -> tuple[bool | None, str]:
    """Elaborate the complete SoC and let Icarus validate real module ports."""
    iverilog = shutil.which("iverilog")
    if not iverilog:
        return None, (
            "Icarus Verilog is not installed; compiler-based port/parameter "
            "elaboration was skipped. CI installs Icarus before this check."
        )

    include_dirs = [
        RTL_DIR / "core",
        RTL_DIR / "memory",
        RTL_DIR / "bus",
        RTL_DIR / "peripherals",
        RTL_DIR / "top",
    ]

    cmd = [
        iverilog,
        "-g2012",
        "-Wall",
        "-tnull",
        "-s",
        TOP_MODULE,
    ]
    for include_dir in include_dirs:
        if include_dir.is_dir():
            cmd.append(f"-I{include_dir}")
    cmd.extend(str(path) for path in sv_files)

    proc = subprocess.run(
        cmd,
        cwd=REPO_ROOT,
        capture_output=True,
        text=True,
        check=False,
    )
    output = (proc.stdout or "") + (proc.stderr or "")

    if proc.returncode != 0:
        return False, (
            "Icarus Verilog elaboration FAILED "
            f"(exit {proc.returncode}).\n"
            f"Command: {' '.join(cmd)}\n{output}"
        )

    return True, (
        "Icarus Verilog elaboration PASSED for "
        f"{TOP_MODULE} ({len(sv_files)} RTL source files).\n{output}"
    )


def main() -> int:
    sv_files = discover_sv_files()
    module_errors = check_module_declarations(sv_files)
    reset_errors = check_reset_policy(sv_files)
    elaboration_ok, elaboration_message = run_iverilog_elaboration(sv_files)

    print(
        f"[RTL_CHECK] Discovered {len(sv_files)} SystemVerilog files "
        f"under {RTL_DIR.relative_to(REPO_ROOT)}."
    )

    errors = module_errors + reset_errors
    for error in errors:
        print(f"[FAIL] {error}")

    if module_errors:
        print("[RTL_CHECK] Module declaration checks FAILED.")
    else:
        print("[PASS] No duplicate modules; required top module is present.")

    if reset_errors:
        print("[RTL_CHECK] Reset-policy checks FAILED.")
    else:
        print("[PASS] No asynchronous negedge rst_ni reset blocks found.")

    print(f"[RTL_CHECK] Elaboration: {elaboration_message}")
    if elaboration_ok is True:
        print("[PASS] Compiler-based top-level port/parameter elaboration passed.")
    elif elaboration_ok is None:
        print("[SKIP] Compiler-based elaboration not run in this environment.")
    else:
        errors.append("Compiler-based elaboration failed.")
        print("[FAIL] Compiler-based elaboration failed.")

    if errors:
        print(f"[FAIL] RTL interface audit found {len(errors)} issue(s).")
        return 1

    print("[PASS] RTL declaration and reset-policy audit passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
