# Phase 5 RISC-V Architectural Testing (ACT4)

## 1. Overview
The RISC-V Architectural Certification Test (ACT) suite tests conformance of hardware implementations against the official RISC-V specification. This project integrates the latest ACT framework (ACT4) from `https://github.com/riscv/riscv-arch-test`.

## 2. Target Profile and DUT Configuration
* **ISA**: RV32I Base Integer Instruction Set (User-level ISA 2.2)
* **XLEN**: 32
* **Endianness**: Little-endian
* **Memory Map**:
  * Instruction Memory: `0x0000_0000 - 0x0000_FFFF` (64 KiB)
  * Data Memory: `0x1000_0000 - 0x1000_FFFF` (64 KiB)
* **Excluded Architectural Features**:
  * Privileged Architecture (`M-mode`, `S-mode`, `U-mode`)
  * Control and Status Registers (CSRs)
  * Hardware Traps and Interrupt Preemption
  * Standard Extensions: `M`, `A`, `F`, `D`, `C`

## 3. Test Suite Selection
The test suite executed is constrained strictly to implemented unprivileged RV32I instructions:
* **Arithmetic & Logic**: `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, `SLTU`, `SLL`, `SRL`, `SRA`
* **Immediate Operations**: `ADDI`, `ANDI`, `ORI`, `XORI`, `SLTI`, `SLTIU`, `SLLI`, `SRLI`, `SRAI`
* **Upper Immediate**: `LUI`, `AUIPC`
* **Control Transfer**: `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`, `JAL`, `JALR`
* **Load/Store**: `LW`, `LH`, `LHU`, `LB`, `LBU`, `SW`, `SH`, `SB`
* **Ordering**: `FENCE`

## 4. Test Execution and Signature Extraction
ACT4 tests compute architectural signatures written to memory bracketed between symbols `begin_signature` and `end_signature`. The execution flow is:
1. Compiled ELF is linked using `verification/arch_tests/config/link.ld` with code at `0x0000_0000` and data/signatures at `0x1000_0000`.
2. Binary hex is converted and loaded into `rtl/memory/instruction_memory.sv`.
3. `testbench/phase5/tb_arch_test.sv` executes the program on `rv32i_soc_top`.
4. Test completion is detected when `tb_arch_test` observes `ECALL` or write to signature completion flag.
5. The memory range containing the signature is dumped to `<test_name>.signature.output`.
6. The signature is compared against the reference signature produced by the ACT4 reference environment.
