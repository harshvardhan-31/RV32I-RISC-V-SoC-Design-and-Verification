# Phase 7 Standard Cell and Area Optimization Analysis

## 1. Area Optimization Objectives
* **Target Standard Cell Library**: `sky130_fd_sc_hd`
* **Target Core Utilization**: 45% (to prevent routing congestion around memory banks and clock buffers)
* **Goal**: Minimize redundant gate overhead while strictly preserving single-cycle pipeline behavior and RV32I specification compliance.

---

## 2. Subsystem Area Breakdown and Analysis

1. **CPU Core (`cpu_core.sv`)**:
   * `register_file.sv`: 32x32-bit registers = 1,024 flip-flops. Port x0 hardwired to zero, saving 32 flip-flops and write multiplexers.
   * `alu.sv`: Shared 32-bit adder/subtractor for arithmetic and comparisons (`SLT`/`SLTU`), eliminating duplicate adders.
   * `pipeline_registers`: Synchronous reset with clock-enabled flip-flops, minimizing clock tree buffer overhead.

2. **Peripherals (`rtl/peripherals/`)**:
   * UART, SPI, Timer, and Interrupt Controller share common 32-bit bus slave interfaces and address decoders.
   * Register fields sized strictly to needed bit widths (e.g., 16-bit baud divider, 8-bit SPI data buffer).

3. **Memory Footprint**:
   * As documented in `docs/phase7_memory_readiness.md`, standard-cell area is dominated by memory when synthesized as flip-flops.
   * True area optimization requires offloading the 128 KiB storage to 64 OpenRAM hard macros.
