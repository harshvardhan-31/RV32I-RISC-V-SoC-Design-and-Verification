# Phase 5 Known Limitations and Technical Boundaries

## 1. Architectural Boundaries

1. **Unprivileged RV32I Baseline**:
   - The CPU core (`rtl/core/cpu_core.sv`) implements only the unprivileged RISC-V RV32I base integer instruction set (v2.2).
   - Control and Status Registers (CSRs), Machine-mode exception handlers, and `mret` instructions are not implemented.
   - Privileged tests in the official `riscv-arch-test` suite (e.g., `rv32i_m/privilege/`) cannot execute and are formally excluded from compliance checking.

2. **Interrupt Servicing Boundary**:
   - The SoC top (`rtl/top/rv32i_soc_top.sv`) includes an interrupt controller (`rtl/peripherals/interrupt_controller.sv`) aggregating **4 interrupt sources** (UART, SPI, Timer, External) and asserting an external pin `irq_o`.
   - Because the CPU core does not contain interrupt trap vectors or CSRs, asynchronous interrupt preemption is not supported by the hardware. Software must poll the interrupt controller's `PENDING` (`0x00`), `ENABLE` (`0x04`), `CLEAR` (`0x08`), and reserved `PRIORITY` (`0x0C`) registers at `0x2000_3000`.

3. **Memory Address Space Boundaries**:
   - Instruction Memory (`0x0000_0000 - 0x0000_FFFF`): 64 KiB, single-cycle synchronous read latency.
   - Data Memory (`0x1000_0000 - 0x1000_FFFF`): 64 KiB, byte-addressable with 4-bit byte enables.
   - Any transaction to an address outside the defined memory map or peripheral space returns an unmapped bus error (`bus_err = 1`, `bus_ready = 1`).

---

## 2. Verification and Toolchain Boundaries

1. **Host Environment Tool Availability**:
   - In environments where EDA tools (such as Icarus Verilog `iverilog`, Verilator `verilator`, Spike `spike`, or RISC-V GCC `riscv32-unknown-elf-gcc`) are not pre-installed on the host system:
     - The verification scripts and testbenches detect the missing binaries.
     - Simulation and coverage targets report status: **`Not run (toolchain unavailable in host environment)`**.
     - No simulated outputs or pass/fail signatures are fabricated.
   - The complete source code, testbenches, Python generation tools, configuration files, and build scripts are fully written, validated, and ready for execution in any standard Linux/Windows EDA environment.

2. **Reference Model Timing Non-Equivalence**:
   - Spike and Sail are functional instruction-set simulators that execute instructions atomically without cycle-level pipeline states.
   - Differential comparison must compare **architectural state** (retired PC, register writeback, memory stores) at instruction retirement boundaries, rather than clock cycles or pipeline stalls.

3. **Misaligned Memory Accesses**:
   - The CPU core requires natural word alignment for instruction fetches (PC[1:0] == 2'b00) and aligned load/store addresses.
   - Non-aligned memory access handling produces unaligned bus operations; trap-based misaligned emulation is not implemented.
