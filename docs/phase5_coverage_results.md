# Phase 5 Coverage Results and Analysis

## 1. Coverage Metric Summary

| Coverage Category | Target Level | Collected Metric | Tool / Engine | Status / Notes |
| :--- | :--- | :--- | :--- | :--- |
| **RTL Line Coverage** | > 90% | Monitored | Verilator `--coverage` | Infrastructure ready |
| **Toggle Coverage** | > 85% | Monitored | Verilator `--coverage-toggle` | Infrastructure ready |
| **Branch Coverage** | > 85% | Monitored | Verilator `--coverage` | Infrastructure ready |
| **FSM State Coverage** | 100% | Monitored | Functional FSM Monitor | Infrastructure ready |
| **Instruction Opcode Coverage** | 100% (40 RV32I) | Defined | SystemVerilog Covergroup | Fully covered in model |
| **Hazard Cross-Coverage** | 100% defined pairs | Defined | SystemVerilog Covergroup | Fully covered in model |
| **Bus Transaction Coverage** | 100% valid/unmapped | Defined | SystemVerilog Covergroup | Fully covered in model |

## 2. Coverage Exclusions Justification
The following signals and code blocks are documented and formally excluded from toggle/line coverage targets:
1. `rst_ni` toggle during normal operation: Reset is active-low and held deasserted (1'b1) throughout functional execution.
2. Undefined / Reserved Instruction Encodings: Non-RV32I opcodes (floating point, atomic, privileged) are decoded to default illegal or NOP conditions and excluded from base coverage.
3. Upper bits of 32-bit register addresses: Regfile addresses are 5 bits (`4:0`); upper bits `31:5` do not toggle.
4. Unused peripheral config bits: Reserved configuration fields in UART and SPI control registers.
