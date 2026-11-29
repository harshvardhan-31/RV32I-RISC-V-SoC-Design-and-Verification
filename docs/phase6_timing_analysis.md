# Phase 6 Static Timing Analysis (STA) Methodology

## 1. Timing Specifications and Goals
* **Target Frequency**: 50 MHz (`CLK_PERIOD_NS = 20.0 ns`)
* **Operating Corner**: Typical-Typical (TT), 1.8V, 25°C
* **Clock Uncertainty Budget**:
  * Setup Uncertainty: `0.50 ns`
  * Hold Uncertainty: `0.25 ns`
* **I/O Budgeting**:
  * Max input delay: `4.0 ns` (20% of cycle)
  * Max output delay: `4.0 ns` (20% of cycle)

## 2. Critical Path Analysis
In the five-stage RV32I pipeline, the critical paths are predominantly:
1. **EX Stage (Execute / Branch Resolution)**:
   - Source: `id_ex_reg` (operands)
   - Path: Forwarding multiplexer -> ALU 32-bit addition/comparison -> Branch condition evaluation -> PC redirect multiplexer in IF stage.
2. **MEM Stage (Load Data Extension)**:
   - Source: Data memory bus read data -> LSU alignment multiplexer -> Sign/zero extender -> `mem_wb_reg` input.
3. **Register File Writeback / Forwarding**:
   - Source: `mem_wb_reg` -> Register File write port and EX forwarding bypass.
