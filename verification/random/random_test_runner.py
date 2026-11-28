#!/usr/bin/env python3
"""
Random Test Runner
Executes batch regressions using seeds defined in seed_manifest.json.
"""

import sys
import os
import json
import argparse
from random_program_generator import generate_random_program

def run_regression(manifest_path, output_dir, count=10):
    if not os.path.isfile(manifest_path):
        print(f"Manifest not found: {manifest_path}")
        return

    with open(manifest_path, 'r') as f:
        manifest = json.load(f)

    seeds = manifest.get("seeds", [])[:count]
    print(f"[RAND_RUNNER] Running {len(seeds)} random seeds from {manifest_path}")

    summary = []
    for s in seeds:
        asm_out = os.path.join(output_dir, f"rand_seed_{s}.s")
        generate_random_program(s, 200, asm_out)
        summary.append({"seed": s, "status": "GENERATED", "asm": asm_out})

    summary_file = os.path.join(output_dir, "regression_manifest.json")
    with open(summary_file, 'w') as f:
        json.dump(summary, f, indent=2)
    print(f"[RAND_RUNNER] Generated test manifests in {output_dir}")

def main():
    parser = argparse.ArgumentParser(description="Batch Runner for Random Tests")
    parser.add_argument("--manifest", default="verification/random/seed_manifest.json")
    parser.add_argument("--output-dir", default="reports/verification/phase5/random")
    parser.add_argument("--count", type=int, default=10, help="Number of seeds to run")
    args = parser.parse_args()

    run_regression(args.manifest, args.output_dir, args.count)

if __name__ == "__main__":
    main()
