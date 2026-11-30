# Phase 7 PPA Summary Report

## 1. Executive Summary
This document summarizes the Power, Performance, and Area (PPA) results for the RV32I RISC-V SoC (`rv32i_soc_top`) targeting the SkyWater SKY130 (130nm) CMOS technology using `sky130_fd_sc_hd`.

---

## 2. Key PPA Target Metrics

| Parameter | Specification | Measured Status | Notes |
| :--- | :--- | :--- | :--- |
| **Clock Frequency** | 50.0 MHz | Target Baseline | Period = 20.0 ns |
| **Worst Negative Slack** | ≥ 0.0 ns | TBD (Awaiting EDA tool run) | Unexecuted on Windows host |
| **Total Negative Slack** | 0.0 ns | TBD (Awaiting EDA tool run) | Unexecuted on Windows host |
| **Core Utilization** | 45.0% | Specified | Standard cell placement target |
| **Memory Capacity** | 128 KiB (64K I + 64K D) | Structurally Verified | Requires 64x 2 KiB OpenRAM macros |
| **Power Dissipation** | Target < 25 mW @ 50 MHz | Preliminary Vectorless | Gated on dynamic VCD annotation |
| **DRC / LVS Status** | Clean | Not Run | Awaits Magic / Netgen execution |

---

## 3. PPA Sign-Off Statement
Because native EDA execution tools were unavailable in the host development workstation, all metrics reflect **pre-synthesis architectural targets and verified flow configurations**. Full quantitative PPA sign-off is gated upon executing the verified scripts inside an OpenROAD-flow-scripts Linux environment.
