# PPA Optimization Comparison Report

- **Baseline Source**: `reports/optimization/baseline/metrics.csv` (not yet generated — EDA tools unavailable on Windows host)
- **Optimized Source**: `reports/optimization/optimized/metrics.csv` (not yet generated — EDA tools unavailable on Windows host)
- **Measured Metrics Compared**: 0 / 15

| Metric | Baseline (Phase 6) | Optimized (Phase 7) | Status | Absolute Delta | % Change | Provenance |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Target Clock Period (ns) | 20.0 | Not run | Not run | N/A | N/A | Baseline: constraints/rv32i_soc.sdc; Optimized: Awaiting OpenSTA sweep |
| Target Frequency (MHz) | 50.0 | Not run | Not run | N/A | N/A | Baseline: constraints/rv32i_soc.sdc; Optimized: Awaiting OpenSTA sweep |
| Worst Negative Slack (WNS, ns) | Not run | Not run | Not run | N/A | N/A | Awaiting OpenSTA execution |
| Total Negative Slack (TNS, ns) | Not run | Not run | Not run | N/A | N/A | Awaiting OpenSTA execution |
| Total Standard Cell Count | Not run | Not run | Not run | N/A | N/A | Awaiting Yosys SKY130 synthesis |
| Standard Cell Area (um^2) | Not run | Not run | Not run | N/A | N/A | Awaiting Yosys SKY130 synthesis |
| SRAM Macro Area (um^2) | Blocked | Blocked | Blocked | N/A | N/A | Blocked: 64x OpenRAM 2 KiB macros not compiled |
| Total Core Area (um^2) | Blocked | Blocked | Blocked | N/A | N/A | Blocked: Dependent on OpenRAM macros & OpenROAD floorplan |
| Placement Core Utilization (%) | 45.0 | Not run | Not run | N/A | N/A | Baseline: physical_design/openroad/config.mk; Optimized: Awaiting OpenROAD |
| Internal Power (mW) | Not run | Not run | Not run | N/A | N/A | Awaiting OpenSTA + VCD activity |
| Switching Power (mW) | Not run | Not run | Not run | N/A | N/A | Awaiting OpenSTA + VCD activity |
| Leakage Power (uW) | Not run | Not run | Not run | N/A | N/A | Awaiting OpenSTA + VCD activity |
| Total Power (mW) | Not run | Not run | Not run | N/A | N/A | Awaiting OpenSTA + VCD activity |
| DRC Clean Status | Blocked | Blocked | Blocked | N/A | N/A | Blocked: Awaiting GDSII & KLayout/Magic execution |
| LVS Clean Status | Blocked | Blocked | Blocked | N/A | N/A | Blocked: Awaiting GDSII & Netgen execution |
