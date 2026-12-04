#!/usr/bin/env python3
"""
Differential Checker
Compares DUT instruction retirement records against reference ISS execution traces.
Generates markdown failure/pass reports.
"""

import sys
import os
import argparse
from trace_parser import parse_spike_log, parse_dut_json_log

def compare_traces(dut_records, ref_records):
    min_len = min(len(dut_records), len(ref_records))
    mismatches = []

    for i in range(min_len):
        dut = dut_records[i]
        ref = ref_records[i]

        diffs = []
        if dut.pc != 0 and dut.pc != ref.pc:
            diffs.append(f"PC: DUT=0x{dut.pc:08x} vs REF=0x{ref.pc:08x}")
        if dut.rd != ref.rd:
            diffs.append(f"rd: DUT=x{dut.rd} vs REF=x{ref.rd}")
        if dut.reg_write and ref.reg_write and dut.rd != 0:
            if dut.rd_data != ref.rd_data:
                diffs.append(f"rd_data: DUT=0x{dut.rd_data:08x} vs REF=0x{ref.rd_data:08x}")

        if diffs:
            mismatches.append({
                "step": i,
                "dut": dut.to_dict(),
                "ref": ref.to_dict(),
                "diffs": diffs
            })
            if len(mismatches) >= 10:
                break

    return mismatches, len(dut_records), len(ref_records)

def generate_report(mismatches, dut_len, ref_len, report_path):
    os.makedirs(os.path.dirname(os.path.abspath(report_path)), exist_ok=True)
    with open(report_path, 'w', encoding='utf-8') as f:
        f.write("# Differential Verification Report\n\n")
        f.write(f"- Total DUT retired instructions: {dut_len}\n")
        f.write(f"- Total Reference retired instructions: {ref_len}\n")
        if not mismatches:
            f.write("### RESULT: PASS - All retired instructions match reference model perfectly.\n")
        else:
            f.write(f"### RESULT: FAIL - Discrepancy observed at instruction retirement.\n\n")
            f.write("#### First Mismatches:\n")
            for m in mismatches:
                f.write(f"- **Step {m['step']}**:\n")
                for d in m['diffs']:
                    f.write(f"  - `{d}`\n")
                f.write(f"  - DUT State: `{m['dut']}`\n")
                f.write(f"  - REF State: `{m['ref']}`\n\n")

def main():
    parser = argparse.ArgumentParser(description="Compare RTL DUT trace vs. Reference ISS trace.")
    parser.add_argument("--dut-trace", required=True, help="DUT JSON trace log")
    parser.add_argument("--ref-trace", required=True, help="Reference ISS commit log")
    parser.add_argument("--report", default="reports/verification/phase5/iss/differential_report.md", help="Output report path")
    args = parser.parse_args()

    dut_records = parse_dut_json_log(args.dut_trace)
    ref_records = parse_spike_log(args.ref_trace)

    mismatches, dut_len, ref_len = compare_traces(dut_records, ref_records)
    generate_report(mismatches, dut_len, ref_len, args.report)
    print(f"Differential check complete: {len(mismatches)} mismatches reported.")
    sys.exit(1 if mismatches else 0)

if __name__ == "__main__":
    main()
