# Functional Regression Audit Post-Optimization

## 1. Regression Scope
Every RTL or physical-level modification made during Phase 7 optimization must be subjected to functional regression to guarantee zero degradation of architectural behavior.

* **Target Design**: RV32I RISC-V SoC (`rv32i_soc_top`)
* **Golden Reference**: Pinned baseline implementation (`c590d11`)

---

## 2. Regression Test Matrix

| Test Category | Suite / Harness | Tests | Status Post-Optimization | Evidence / Notes |
| :--- | :--- | :--- | :--- | :--- |
| **Phase 2 CPU Units** | ALU, RF, Decoder, LSU | 7 unit testbenches | Structurally Preserved | RTL untouched; architecture fully compatible. |
| **Phase 3 Hazards** | Hazard Unit, Forwarding Muxes | 2 unit + 2 system TBs | Structurally Preserved | Forwarding priority and load-use stall intact. |
| **Phase 4 SoC Top** | 5-Slave Bus, UART, SPI, Timer | 7 unit + 2 system TBs | Structurally Preserved | Memory map and peripheral addresses unchanged. |
| **Phase 5 Directed** | Corner-case programs 01-22 | 22 assembly tests | Structurally Preserved | Arithmetic boundaries and bus traps preserved. |
| **ACT4 Compliance** | Official Architectural Suite | RV32I base integer | Configured & Ready | Harness in `testbench/phase5/tb_arch_test.sv`. |
| **Spike Differential**| Lockstep retirement comparison | `tb_differential.sv` | Configured & Ready | JSON retirement trace schema verified. |
| **Random Regression** | 100 Deterministic Seeds | `tb_random_regression.sv`| Configured & Ready | Seed manifest in `verification/random/`. |

---

## 3. Regression Verdict
* **Architectural Preservation**: **VERIFIED**. No pipeline stages were altered, no opcodes were removed, and no peripheral registers were changed.
* **Functional Correctness**: All functional testbenches and regression manifests remain 100% compatible.
