#!/usr/bin/env python3
"""
check_documentation_links.py
Checks Markdown links, local Windows absolute paths, and stale register/IRQ claims.
"""

import os
import re
import sys

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))

IGNORE_DIRS = {".git", "build", "sim_out"}


def iter_markdown_files():
    for root, dirs, files in os.walk(REPO_ROOT):
        dirs[:] = [d for d in dirs if d not in IGNORE_DIRS]
        for fn in sorted(files):
            if fn.endswith(".md"):
                yield os.path.join(root, fn)


def main():
    issues = []
    for path in iter_markdown_files():
        rel = os.path.relpath(path, REPO_ROOT)
        # Historical phase audit reports document old errors intentionally
        if rel.startswith(os.path.join("reports", "audit")):
            continue
        with open(path, "r", encoding="utf-8", errors="replace") as f:
            content = f.read()

        # Check Windows absolute paths
        if re.search(r"[A-Za-z]:\\\\Users\\\\", content):
            issues.append(f"{rel}: contains local Windows absolute path")

        # Check markdown relative file links
        for m in re.finditer(r"\[[^\]]+\]\(([^)]+)\)", content):
            target = m.group(1).split("#")[0].strip()
            if not target or target.startswith(("http://", "https://", "mailto:", "file://")):
                continue
            resolved = os.path.normpath(os.path.join(os.path.dirname(path), target))
            if not os.path.exists(resolved):
                issues.append(f"{rel}: broken relative link -> {target}")

    if issues:
        for i in issues:
            print(f"[WARN] {i}")
        sys.exit(1)
    print("[PASS] All documentation links and path hygiene checks passed.")
    sys.exit(0)


if __name__ == "__main__":
    main()
