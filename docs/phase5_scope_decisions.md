# Phase 5 Scope Decisions: Privileged Architecture and Verification Boundaries

## 1. Executive Summary

During Phase 4 implementation, an architectural note proposed that CPU Control and Status Registers (CSRs), trap vectors, and privileged machine-mode exceptions be deferred to a privileged extension in Phase 5. However, according to the official project development roadmap (`docs/development_roadmap.md`), **Phase 5 is designated exclusively for Verification and Validation** of the existing baseline RV32I SoC.

This document formally ratifies the architectural scope boundary for Phase 5 to prevent scope creep, maintain design stability, and ensure strict compliance with the established development plan.

---

## 2. Ratified Scope Decisions

### 2.1 Unprivileged RV32I Architecture Preserved
* The CPU core remains an **unprivileged RV32I base integer implementation** (XLEN=32, User-level ISA 2.2 compliant).
* No Machine-mode (`M-mode`), Supervisor-mode (`S-mode`), or User-mode (`U-mode`) privileged execution modes are added to `cpu_core.sv`.
* No architectural CSR registers (`mstatus`, `mie`, `mtvec`, `mepc`, `mcause`, `mtval`, `mscratch`, `misa`) are introduced in the CPU core during Phase 5.
* No hardware trap-entry, vectoring, or exception redirect logic is added to the 5-stage pipeline.

### 2.2 Handling of ECALL and EBREAK
* In accordance with the unprivileged base integer specification:
  * `ECALL` and `EBREAK` remain decoded as distinct system opcodes (`SYSTEM`, opcode `7'b1110011`).
  * In the simulation and verification testbenches, `ECALL` is monitored as a clean execution boundary or software exit signal.
  * In the ACT4 and bare-metal environments, test termination is flagged via an explicit pass/fail signature address or `ECALL` event monitored at the verification boundary, not via privileged trap handler redirect.

### 2.3 SoC Interrupt Architecture Verification
* In Phase 4, an external interrupt controller (`rtl/peripherals/interrupt_controller.sv`) was integrated to aggregate peripheral interrupt requests:
  * Timer compare interrupt (`irq_sources_i[0]`)
  * UART RX FIFO threshold interrupt (`irq_sources_i[1]`)
  * UART TX FIFO empty interrupt (`irq_sources_i[2]`)
  * SPI transfer completion interrupt (`irq_sources_i[3]`)
  * 4 external interrupt inputs (`irq_sources_i[7:4]`)
* The interrupt controller produces an active-high output `irq_o` exposed at the SoC boundary (`rv32i_soc_top.sv`).
* **Verification Boundary**:
  * Verification tests will validate that peripheral interrupts correctly assert, register in the interrupt controller's status and pending registers (`INT_STATUS`, `INT_PENDING`), respect the interrupt mask register (`INT_ENABLE`), and correctly drive `irq_o`.
  * Because the CPU does not implement internal interrupt traps, the processor core does not service interrupts asynchronously. Software polls the memory-mapped interrupt controller registers at `0x2000_3000`.

### 2.4 External Tool Dependencies & Reproducibility
* Standard RISC-V architectural tests (ACT4) and differential verification frameworks require external toolchains:
  * RISC-V GNU Toolchain (`riscv32-unknown-elf-gcc`, `riscv32-unknown-elf-objcopy`)
  * RISC-V Architectural Test Suite (ACT4, `riscv-arch-test`)
  * Reference ISA Simulator (Spike `spike` / Sail `sail-riscv`)
  * SystemVerilog Simulator & Linter (Icarus Verilog `iverilog`, Verilator `verilator`)
* To guarantee project independence and prevent bloated git repositories:
  * External repositories are referenced via pinned commits and standalone setup scripts.
  * No multi-gigabyte binaries or external git histories are vendored into the project zip.
  * When tools are absent in the host environment, regression scripts detect the missing binaries and mark corresponding tests as **`Not run (toolchain unavailable in host environment)`**.
  * No simulation results or coverage metrics are ever fabricated.

---

## 3. Summary Matrix

| Feature / Subsystem | Phase 4 State | Phase 5 Ratified Decision | Justification |
| :--- | :--- | :--- | :--- |
| **RV32I Base Integer ISA** | Implemented (40 instr) | **Verified** | Core objective of Phase 5 regression |
| **5-Stage Pipeline & Hazards**| Implemented | **Verified** | Focus of directed & random regression |
| **Machine-Mode CSRs** | Deferred | **Deferred to Future Extension** | Phase 5 is V&V, not architectural redesign |
| **Trap Entry / `mtvec`** | Not present | **Deferred to Future Extension** | Requires privileged architecture |
| **Interrupt Controller MMIO**| Implemented | **Verified** | Verified via memory-mapped bus accesses |
| **External `irq_o` Pin** | Implemented | **Verified** | Monitored by verification testbench |
| **ACT4 Compliance Suite** | Not integrated | **Integrated (Base RV32I only)** | Privileged ACT tests excluded with documentation |
| **Spike Differential Model** | Not integrated | **Integrated** | Configured strictly for RV32I unprivileged |
