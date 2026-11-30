# Phase 7 Multi-Objective Optimization Trade-Offs

## 1. Trade-Off Analysis Matrix

In ASIC physical design targeting SkyWater 130nm, primary metrics compete directly:

```
                  Performance (Frequency)
                       /          \
                      /            \
                     /   Trade-Off  \
                    /    Balance     \
            Area  -------------------  Power
```

| Optimization Action | Timing Impact | Area Impact | Power Impact | Resolution Strategy |
| :--- | :--- | :--- | :--- | :--- |
| **High-Drive Buffer Insertion** | Reduces net delays; closes setup slack | Increases standard cell area | Increases dynamic switching power | Restricted to high-fanout clock nets and critical EX stage paths. |
| **SRAM Hard Macro Banking** | Low access latency (1 cycle); structured routing | Dramatically reduces cell count (>1M DFFs -> 64 macros) | Lower active power than 1M flip-flops | Essential for full-chip ASIC feasibility. |
| **Placement Density (45% vs 65%)** | 45% leaves ample routing tracks; avoids congestion | Requires slightly larger die outline | Neutral | Adopted 45% target utilization to ensure routability. |
| **Pipelined Operand Forwarding** | Resolves RAW hazards in single cycle | Adds 32-bit mux trees in EX stage | Slight increase in combinational toggle power | Crucial for IPC (Instructions Per Cycle) performance. |

---

## 2. Optimization Priority Order
For this educational/prototyping RV32I RISC-V SoC:
1. **Architectural & Functional Correctness** (Non-negotiable).
2. **Timing Closure at 50 MHz Target Baseline**.
3. **Physical Routability & DRC/LVS Cleanliness**.
4. **Area and Power Minimization**.
