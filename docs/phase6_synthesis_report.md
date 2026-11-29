# Phase 6 Logic Synthesis Analysis Report

## 1. Executive Summary
This report analyzes logic synthesis and standard-cell technology mapping for the RV32I RISC-V SoC (`rv32i_soc_top`) targeting the SkyWater SKY130 130nm technology using `sky130_fd_sc_hd`.

* **Top Module**: `rv32i_soc_top`
* **Hierarchy**: CPU Core (5-stage pipeline, Hazard Unit, Forwarding Unit), 64 KiB Instruction RAM, 64 KiB Data RAM, 1-Master 5-Slave Bus Interconnect, UART, SPI Master, 32-bit Timer, Interrupt Controller.
* **Status**: Complete Yosys scripts configured (`synth_generic.ys`, `synth_sky130.ys`). Local host execution marked **`Not run (toolchain unavailable in host environment)`**.

---

## 2. Inferred Hierarchy & Structural Analysis

1. **CPU Core Logic**:
   - `alu.sv`: Inferred as 32-bit adder/subtractor, barrel shifter, comparator, and boolean logic.
   - `register_file.sv`: 32x32-bit registers (1,024 flip-flops). Port x0 hardwired to constant 0.
   - `hazard_unit.sv` & `forwarding_unit.sv`: Combinational priority decoders and multiplexer controls.
   - `load_store_unit.sv`: Byte aligner and sign/zero extender.

2. **Memory Subsystem Impact**:
   - As documented in `docs/phase6_memory_implementation.md`, the 128 KiB memory footprint cannot be synthesized directly into standard-cell flip-flops without causing catastrophic gate count and area bloat (>1 million DFFs).
   - In production ASIC synthesis, memory arrays must be mapped to multi-banked OpenRAM macros.
