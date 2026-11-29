# Phase 6 Pinned Tool and PDK Versions

## 1. Baseline Target Versions

| Component | Repository / Upstream | Target Version / Commit | Notes |
| :--- | :--- | :--- | :--- |
| **Logic Synthesis** | [YosysHQ/yosys](https://github.com/YosysHQ/yosys) | `v0.36` or latest release | Generic synthesis, memory inference, ABC mapping |
| **Static Timing Analysis**| [The-OpenROAD-Project/OpenSTA](https://github.com/The-OpenROAD-Project/OpenSTA) | `v2.4.0` | SDC parsing, setup/hold slack, unconstrained checks |
| **P&R Flow** | [The-OpenROAD-Project/OpenROAD](https://github.com/The-OpenROAD-Project/OpenROAD) | `2023-11-20` | Floorplan, detailed placement, CTS, TritonRoute |
| **Flow Integration** | [The-OpenROAD-Project/OpenROAD-flow-scripts](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts) | `v3.0` | Makefile-driven flow wrapper |
| **PDK** | [google/skywater-pdk](https://github.com/google/skywater-pdk) | Volare commit `0fe599b` | SkyWater SKY130 130nm process |
| **Standard Cells** | `sky130_fd_sc_hd` | Volare commit `0fe599b` | 7-track High Density cells |
| **DRC / LVS** | [KLayout](https://www.klayout.de/) / Magic / Netgen | KLayout 0.28+, Netgen 1.5.250 | Physical rule check and netlist comparison |
