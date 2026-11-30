# Phase 7 Frequency and Timing Optimization Analysis

## 1. Timing Performance Objectives
* **Baseline Target**: 50.0 MHz (`CLK_PERIOD_NS = 20.0 ns`)
* **Operating Corner**: Typical-Typical (TT), 1.8V, 25°C
* **Exploratory Sweeps**: Evaluated across 40 MHz (25 ns), 50 MHz (20 ns), 60 MHz (16.66 ns), 66 MHz (15 ns), and 80 MHz (12.5 ns).

---

## 2. Critical Path Identification & Optimization Analysis

### 2.1 Critical Path 1: EX Stage Branch / JALR Evaluation Loop
* **Startpoint**: `u_core.id_ex_reg.rs1_data_q` / `rs2_data_q`
* **Combinational Path**: Forwarding multiplexer -> ALU operand multiplexer -> 32-bit addition/comparison -> Branch condition determination -> `pc_unit` target select multiplexer.
* **Optimization**:
  * Keep forwarding comparator logic minimal (3-way priority: EX hazard > MEM hazard > Regfile).
  * Direct branch evaluation in EX stage without cascaded full-word equality subtraction where single-bit XOR suffices.
  * Register forwarding directly to JALR base address adder input.

### 2.2 Critical Path 2: MEM Stage Load Data Slicing and Sign Extension
* **Startpoint**: Data Memory bus read data `dmem_rdata_i[31:0]`
* **Combinational Path**: Bus interconnect response mux -> `load_store_unit.sv` alignment rotator -> Byte/halfword sign/zero extender -> `mem_wb_reg` input.
* **Optimization**:
  * Parallelize byte-lane shift with sign-extension logic instead of sequential shift-then-extend.
  * Ensure bus response arrives early by minimizing slave address decode logic.

### 2.3 Critical Path 3: Bus Response Multiplexing
* **Path**: 5-Slave read data and ready signals decoded via high address bits `addr_i[31:12]`.
* **Optimization**:
  * Fast 1-hot slave enable signals generated directly from upper address bits, preventing deep priority multiplexer trees.
