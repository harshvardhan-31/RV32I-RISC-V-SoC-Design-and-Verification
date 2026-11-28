# Code and Functional Coverage Infrastructure

## 1. Overview
This directory implements coverage collection, monitoring, and analysis for the RV32I SoC.
It tracks:
* **Structural RTL Coverage**: Line, Branch, Toggle, and FSM condition coverage via Verilator coverage options.
* **Functional Coverage**: SystemVerilog covergroups implemented in `functional_coverage_monitor.sv`.

## 2. Directory Structure
```
verification/coverage/
|-- README.md
|-- coverage_config.yaml          # Tool invocation options and metrics enabled
|-- coverage_targets.yaml         # Target coverage percentages and criteria
|-- coverage_exclusions.md        # Formally justified signal and branch exclusions
|-- functional_coverage_monitor.sv# SystemVerilog covergroups & assertions
|-- coverage_summary.py           # Summarizes coverage database into Markdown & CSV
`-- merge_coverage.py             # Merges coverage data across multiple test runs
```

## 3. Workflow
1. Run simulations with coverage enabled:
   ```bash
   verilator --coverage --coverage-toggle -f verilator_files.f --exe tb_rv32i_soc_top.cpp
   ./obj_dir/Vrv32i_soc_top
   ```
2. Merge coverage databases:
   ```bash
   python verification/coverage/merge_coverage.py --inputs logs/cov_*.dat --output merged_cov.dat
   ```
3. Generate reports:
   ```bash
   python verification/coverage/coverage_summary.py --input merged_cov.dat --output-dir reports/coverage/phase5/
   ```
