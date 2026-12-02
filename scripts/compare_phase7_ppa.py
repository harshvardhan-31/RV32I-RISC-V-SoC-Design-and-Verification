#!/usr/bin/env python3
"""
PPA Comparison Tool (Phase 7)
Compares baseline and optimized physical design metrics (Timing, Area, Power).
Computes exact numeric deltas, percentage changes, and improvement direction
with explicit provenance and status tracking. Never labels missing data as Calculated.
"""

import os
import argparse
import csv
import math

# Metric metadata: (improvement_direction, unit)
# improvement_direction:
#   "lower"  -> lower value is better (period, area, power, TNS magnitude)
#   "higher" -> higher value is better (frequency, WNS)
#   "status" -> boolean/text sign-off status
METRIC_SPECS = {
    "Target Clock Period (ns)": ("lower", "ns"),
    "Target Frequency (MHz)": ("higher", "MHz"),
    "Worst Negative Slack (WNS, ns)": ("higher", "ns"),
    "Total Negative Slack (TNS, ns)": ("higher", "ns"),
    "Total Standard Cell Count": ("lower", "cells"),
    "Standard Cell Area (um^2)": ("lower", "um^2"),
    "SRAM Macro Area (um^2)": ("lower", "um^2"),
    "Total Core Area (um^2)": ("lower", "um^2"),
    "Placement Core Utilization (%)": ("neutral", "%"),
    "Internal Power (mW)": ("lower", "mW"),
    "Switching Power (mW)": ("lower", "mW"),
    "Leakage Power (uW)": ("lower", "uW"),
    "Total Power (mW)": ("lower", "mW"),
    "DRC Clean Status": ("status", ""),
    "LVS Clean Status": ("status", ""),
}

DEFAULT_METRICS = list(METRIC_SPECS.keys())


def load_metrics(csv_path):
    metrics = {}
    if os.path.isfile(csv_path):
        with open(csv_path, "r", encoding="utf-8") as f:
            reader = csv.DictReader(f)
            for row in reader:
                name = row.get("Metric", "").strip()
                if name:
                    metrics[name] = row
    return metrics


def parse_float(val):
    if val is None:
        return None
    s = str(val).strip()
    if not s or s.upper().startswith(("TBD", "NOT RUN", "BLOCKED", "N/A", "PENDING")):
        return None
    try:
        v = float(s)
        return v if math.isfinite(v) else None
    except ValueError:
        return None


def compute_delta(metric_name, b_row, o_row):
    b_val_str = b_row.get("Value", "").strip() if b_row else ""
    o_val_str = o_row.get("Value", "").strip() if o_row else ""
    b_prov = b_row.get("Provenance", "Missing baseline CSV").strip() if b_row else "Missing baseline CSV"
    o_prov = o_row.get("Provenance", "Missing optimized CSV").strip() if o_row else "Missing optimized CSV"

    if not b_val_str and not o_val_str:
        return "Not run", "Not run", "Not run", "N/A", "N/A", f"Baseline: {b_prov}; Optimized: {o_prov}"

    if not b_val_str:
        b_val_str = "Not available"
    if not o_val_str:
        o_val_str = "Not available"

    direction, _ = METRIC_SPECS.get(metric_name, ("neutral", ""))

    if "BLOCKED" in b_val_str.upper() or "BLOCKED" in o_val_str.upper():
        return b_val_str, o_val_str, "Blocked", "N/A", "N/A", f"Baseline: {b_prov}; Optimized: {o_prov}"

    if direction == "status":
        if b_val_str.upper() in ("PASS", "CLEAN") and o_val_str.upper() in ("PASS", "CLEAN"):
            return b_val_str, o_val_str, "Measured", "PASS", "N/A", f"Baseline: {b_prov}; Optimized: {o_prov}"
        return b_val_str, o_val_str, "Not run", "Pending", "N/A", f"Baseline: {b_prov}; Optimized: {o_prov}"

    b_num = parse_float(b_val_str)
    o_num = parse_float(o_val_str)

    if b_num is None or o_num is None:
        status = "Not run" if ("Not" in b_val_str or "Not" in o_val_str or "TBD" in b_val_str or "TBD" in o_val_str) else "Invalid"
        return b_val_str, o_val_str, status, "N/A", "N/A", f"Baseline: {b_prov}; Optimized: {o_prov}"

    abs_diff = o_num - b_num
    if b_num != 0.0:
        pct = (abs_diff / abs(b_num)) * 100.0
        pct_str = f"{pct:+.2f}%"
    else:
        pct_str = "N/A (baseline=0)"

    if direction == "lower":
        tag = "improved" if abs_diff < 0 else ("regressed" if abs_diff > 0 else "unchanged")
    elif direction == "higher":
        tag = "improved" if abs_diff > 0 else ("regressed" if abs_diff < 0 else "unchanged")
    else:
        tag = "changed" if abs_diff != 0 else "unchanged"

    diff_str = f"{abs_diff:+.4f} ({tag})"
    return f"{b_num:.4f}", f"{o_num:.4f}", "Measured", diff_str, pct_str, f"Baseline: {b_prov}; Optimized: {o_prov}"


def compare_ppa(baseline_csv, optimized_csv, out_md, out_csv):
    base = load_metrics(baseline_csv)
    opt = load_metrics(optimized_csv)

    all_keys = list(dict.fromkeys(list(base.keys()) + list(opt.keys()) + DEFAULT_METRICS))

    rows = []
    measured_count = 0
    for k in all_keys:
        b_str, o_str, status, abs_diff, pct, prov = compute_delta(k, base.get(k), opt.get(k))
        if status == "Measured":
            measured_count += 1
        rows.append({
            "Metric": k,
            "Baseline": b_str,
            "Optimized": o_str,
            "Status": status,
            "Absolute_Delta": abs_diff,
            "Percent_Change": pct,
            "Provenance": prov,
        })

    os.makedirs(os.path.dirname(os.path.abspath(out_csv)), exist_ok=True)
    fieldnames = ["Metric", "Baseline", "Optimized", "Status", "Absolute_Delta", "Percent_Change", "Provenance"]
    with open(out_csv, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)

    os.makedirs(os.path.dirname(os.path.abspath(out_md)), exist_ok=True)
    with open(out_md, "w", encoding="utf-8") as f:
        f.write("# PPA Optimization Comparison Report\n\n")
        f.write(f"- **Baseline Source**: `{baseline_csv}` ({'found' if base else 'missing'})\n")
        f.write(f"- **Optimized Source**: `{optimized_csv}` ({'found' if opt else 'missing'})\n")
        f.write(f"- **Measured Metrics Compared**: {measured_count} / {len(rows)}\n\n")
        f.write("| Metric | Baseline (Phase 6) | Optimized (Phase 7) | Status | Absolute Delta | % Change | Provenance |\n")
        f.write("| :--- | :--- | :--- | :--- | :--- | :--- | :--- |\n")
        for r in rows:
            f.write(
                f"| {r['Metric']} | {r['Baseline']} | {r['Optimized']} | "
                f"{r['Status']} | {r['Absolute_Delta']} | {r['Percent_Change']} | {r['Provenance']} |\n"
            )

    print(f"[PPA_COMPARE] Generated {out_md} and {out_csv} ({measured_count}/{len(rows)} measured)")
    return 0 if measured_count > 0 else 2


def main():
    parser = argparse.ArgumentParser(description="Compare PPA metrics between baseline and optimized runs.")
    parser.add_argument("--baseline", default="reports/optimization/baseline/metrics.csv")
    parser.add_argument("--optimized", default="reports/optimization/optimized/metrics.csv")
    parser.add_argument("--out-md", default="reports/optimization/ppa_comparison.md")
    parser.add_argument("--out-csv", default="reports/optimization/ppa_comparison.csv")
    args = parser.parse_args()

    rc = compare_ppa(args.baseline, args.optimized, args.out_md, args.out_csv)
    sys.exit(rc)


if __name__ == "__main__":
    import sys
    main()
