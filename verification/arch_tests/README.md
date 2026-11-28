# RISC-V Architectural Test Suite (ACT4) Integration

## 1. Overview
This directory contains the target configuration, linker script, and environment macros to execute the official RISC-V Architectural Certification Test suite (ACT4) on the `rv32i_soc_top` DUT.

Upstream repository: `https://github.com/riscv/riscv-arch-test`
Pin / Release: ACT v4.0+ baseline

## 2. Directory Structure
```
verification/arch_tests/
|-- README.md
|-- config/
|   |-- test_config.yaml     # ACT4 test suite runner configuration
|   |-- rv32i_soc.yaml       # Target device description (XLEN=32, RV32I unprivileged)
|   |-- rvmodel_macros.h     # Target-specific test harness macros and signature markers
|   `-- link.ld              # Linker script mapping code to IMEM and data to DMEM
```

## 3. Memory Map Alignment
The linker script `link.ld` aligns test memory layout with the SoC hardware address space:
* **Text / Instructions**: Base `0x00000000` (within 64 KiB IMEM)
* **Data & Signatures**: Base `0x10000000` (within 64 KiB DMEM)
* **Signature Output**: Bracketed between `rvtest_sig_begin` and `rvtest_sig_end` symbols in Data Memory.

## 4. Execution Flow
1. Fetch official ACT suite:
   ```bash
   git clone --depth 1 https://github.com/riscv/riscv-arch-test.git external/riscv-arch-test
   ```
2. Compile tests using `riscv32-unknown-elf-gcc` with the provided `link.ld` and `rvmodel_macros.h`.
3. Convert the compiled ELF into 32-bit hex words.
4. Execute via `testbench/phase5/tb_arch_test.sv` in Icarus Verilog or Verilator.
5. Extract signature memory words and compare against golden reference signatures.
