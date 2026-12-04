#!/usr/bin/env python3
"""
Reference Runner
Invokes Spike or Sail on a compiled RISC-V ELF and saves commit logs.
"""

import sys
import os
import argparse
import subprocess
import shutil

def run_spike(elf_path, log_path, max_instructions=100000):
    spike_bin = shutil.which("spike")
    if not spike_bin:
        print("[ISS_RUNNER] Warning: spike binary not found in PATH.")
        return False

    cmd = [
        spike_bin,
        "--isa=rv32i",
        "--pc=0x80000000",
        "-m0x7fff0000:0x20000",
        f"--instructions={max_instructions}",
        "--log-commits",
        f"--log={log_path}",
        elf_path
    ]
    print(f"[ISS_RUNNER] Running: {' '.join(cmd)}")
    try:
        proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=60)
        return proc.returncode == 0
    except Exception as e:
        print(f"[ISS_RUNNER] Error invoking Spike: {e}")
        return False

def main():
    parser = argparse.ArgumentParser(description="Execute Reference Instruction Set Simulator.")
    parser.add_argument("--iss", choices=["spike", "sail"], default="spike", help="Reference ISS selection")
    parser.add_argument("--elf", required=True, help="Input ELF file")
    parser.add_argument("--log", default="spike.log", help="Output commit log path")
    args = parser.parse_args()

    if args.iss == "spike":
        success = run_spike(args.elf, args.log)
        sys.exit(0 if success else 1)
    else:
        print("[ISS_RUNNER] Sail model execution not configured in this environment.")
        sys.exit(1)

if __name__ == "__main__":
    main()
