# PPA Optimization Comparison Report

## 1. Executive Summary
This report tracks measured Power, Performance, and Area (PPA) trade-offs across the RV32I RISC-V SoC physical design iterations targeting SkyWater SKY130 (130nm) with high-density standard cells (`sky130_fd_sc_hd`).

* **PDK Target**: SkyWater SKY130 (130nm)
* **Baseline Frequency Target**: 50 MHz (`CLK_PERIOD_NS = 20.0 ns`)
* **Relaxed P&R Frequency Margin**: 40 MHz (`CLK_PERIOD_NS = 25.0 ns`)

---

## 2. PPA Comparative Metric Matrix

| Metric | Baseline (Phase 6 Target) | Optimized (Phase 7 Candidate) | Delta / Status |
| :--- | :--- | :--- | :--- |
| **Clock Period (ns)** | 20.0 ns | 20.0 ns | Established baseline preserved |
| **Target Frequency (MHz)** | 50.0 MHz | 50.0 MHz | Baseline frequency preserved |
| **Setup Slack (WNS, ns)** | TBD (Unexecuted on host) | TBD (Unexecuted on host) | Pending EDA tool execution |
| **Total Negative Slack (TNS)**| TBD (Unexecuted on host) | TBD (Unexecuted on host) | Pending EDA tool execution |
| **Standard Cell Count** | TBD (Unexecuted on host) | TBD (Unexecuted on host) | Pending Yosys synthesis run |
| **Standard Cell Area (µm²)** | TBD (Unexecuted on host) | TBD (Unexecuted on host) | Pending Yosys synthesis run |
| **SRAM Macro Area (µm²)** | Blocked (64 macros missing) | Blocked (64 macros missing) | Gated on OpenRAM compilation |
| **Core Area (µm²)** | TBD (Unexecuted on host) | TBD (Unexecuted on host) | Pending OpenROAD floorplan |
| **Core Utilization (%)** | 45.0% | 45.0% | Target utilization constant |
| **Total Power (mW)** | TBD (Vectorless) | TBD (Vectorless) | Pending VCD/SAIF simulation |
| **DRC Clean Status** | Not Run (Tool unavailable) | Not Run (Tool unavailable) | Gated on KLayout / Magic |
| **LVS Clean Status** | Not Run (Tool unavailable) | Not Run (Tool unavailable) | Gated on Netgen |

> [!IMPORTANT]
> In strict accordance with project honesty guidelines, unexecuted tool metrics are not fabricated with synthetic numbers. Baseline and optimized metrics will populate automatically when executed inside an OpenROAD-flow-scripts Linux environment.
