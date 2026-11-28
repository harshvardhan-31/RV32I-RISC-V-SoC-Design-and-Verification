#!/usr/bin/env python3
"""
Merge Coverage
Merges multiple coverage databases across test regression runs.
"""

import sys
import os
import argparse
import glob

def merge_coverage_files(inputs, output_file):
    print(f"[MERGE_COV] Merging {len(inputs)} coverage files -> {output_file}")
    total_lines = 0
    with open(output_file, 'w', encoding='utf-8') as out_f:
        for inp in inputs:
            if os.path.isfile(inp):
                with open(inp, 'r', encoding='utf-8', errors='ignore') as in_f:
                    for line in in_f:
                        out_f.write(line)
                        total_lines += 1
    print(f"[MERGE_COV] Merge complete. Total records: {total_lines}")

def main():
    parser = argparse.ArgumentParser(description="Merge Verilator/Simulation coverage databases.")
    parser.add_argument("--inputs", nargs="+", default=["logs/*.dat"])
    parser.add_argument("--output", default="merged_coverage.dat")
    args = parser.parse_args()

    matched = []
    for pattern in args.inputs:
        matched.extend(glob.glob(pattern))

    merge_coverage_files(matched, args.output)

if __name__ == "__main__":
    main()
