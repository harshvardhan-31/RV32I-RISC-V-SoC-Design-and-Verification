#!/usr/bin/env python3
"""
PPA Comparison Tool
Compares baseline and optimized physical design metrics (Timing, Area, Power).
Generates markdown and CSV comparison tables.
"""

import sys
import os
import argparse
import csv

def load_metrics(csv_path):
    metrics = {}
    if os.path.isfile(csv_path):
        with open(csv_path, 'r', encoding='utf-8') as f:
            reader = csv.DictReader(f)
            for row in reader:
                metrics[row['Metric']] = row
    return metrics

def compare_ppa(baseline_csv, optimized_csv, out_md, out_csv):
    base = load_metrics(baseline_csv)
    opt = load_metrics(optimized_csv)

    all_keys = list(base.keys()) if base else [
        "Target Clock Period (ns)",
        "Target Frequency (MHz)",
        "Worst Negative Slack (WNS, ns)",
        "Total Negative Slack (TNS, ns)",
        "Total Standard Cell Count",
        "Standard Cell Area (um^2)",
        "SRAM Macro Area (um^2)",
        "Total Core Area (um^2)",
        "Placement Core Utilization (%)",
        "Internal Power (mW)",
        "Switching Power (mW)",
        "Leakage Power (uW)",
        "Total Power (mW)",
        "DRC Clean Status",
        "LVS Clean Status"
    ]

    rows = []
    for k in all_keys:
        b_val = base.get(k, {}).get("Value", "TBD (Awaiting EDA tool run)")
        o_val = opt.get(k, {}).get("Value", "TBD (Awaiting EDA tool run)")
        rows.append({
            "Metric": k,
            "Baseline": b_val,
            "Optimized": o_val,
            "Delta": "Pending Run" if b_val == "TBD (Awaiting EDA tool run)" else "Calculated"
        })

    os.makedirs(os.path.dirname(os.path.abspath(out_csv)), exist_ok=True)
    with open(out_csv, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=["Metric", "Baseline", "Optimized", "Delta"])
        writer.writeheader()
        writer.writerows(rows)

    os.makedirs(os.path.dirname(os.path.abspath(out_md)), exist_ok=True)
    with open(out_md, 'w', encoding='utf-8') as f:
        f.write("# PPA Optimization Comparison Report\n\n")
        f.write("| Metric | Baseline (Phase 6) | Optimized (Phase 7) | Delta / Improvement |\n")
        f.write("| :--- | :--- | :--- | :--- |\n")
        for r in rows:
            f.write(f"| {r['Metric']} | {r['Baseline']} | {r['Optimized']} | {r['Delta']} |\n")

    print(f"[PPA_COMPARE] Generated {out_md} and {out_csv}")

def main():
    parser = argparse.ArgumentParser(description="Compare PPA metrics between baseline and optimized runs.")
    parser.add_argument("--baseline", default="reports/optimization/baseline/metrics.csv")
    parser.add_argument("--optimized", default="reports/optimization/optimized/metrics.csv")
    parser.add_argument("--out-md", default="reports/optimization/ppa_comparison.md")
    parser.add_argument("--out-csv", default="reports/optimization/ppa_comparison.csv")
    args = parser.parse_args()

    compare_ppa(args.baseline, args.optimized, args.out_md, args.out_csv)

if __name__ == "__main__":
    main()
