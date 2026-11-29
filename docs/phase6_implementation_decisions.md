# Phase 6 Implementation Decisions: Synthesis and Physical Design

## 1. Physical Target and Technology Selection

* **PDK**: SkyWater SKY130 open-source 130nm CMOS PDK
* **Standard-Cell Library**: `sky130_fd_sc_hd` (High Density, 7-track, 1.8V nominal)
* **OpenROAD-flow-scripts Platform**: `sky130hd`
* **Metal Stack**: 5-metal stack (li1, met1, met2, met3, met4, met5)

---

## 2. Key Physical Design Decisions

### 2.1 Clock Frequency and Target Constraints
* In Phase 4/5 documentation, an initial exploratory clock period of **20.0 ns (50.0 MHz)** was targeted for functional testbenches.
* For the SkyWater 130nm High-Density library (`sky130_fd_sc_hd` typical corner: 1.8V, 25°C):
  * **Target Clock Period**: `CLK_PERIOD_NS = 20.0` (50 MHz baseline)
  * **Provisional Relaxed Margin for P&R**: `25.0 ns` (40 MHz) to facilitate routing closure without excessive congestion if standard-cell memories are inferred.
  * **Clock Uncertainty**: `0.5 ns` (setup), `0.25 ns` (hold)
  * **Clock Transition / Slew**: `0.2 ns` max

### 2.2 Memory Implementation Strategy
* **Total Storage**: 128 KiB (64 KiB Instruction RAM + 64 KiB Data RAM).
* **Storage Bit Count**: 1,048,576 bits (1 megabit).
* **Architecture Decision**:
  * An inferred flip-flop implementation of 1 megabit requires >1,000,000 D-flip-flops, which is physically infeasible for a standard ASIC die.
  * Two distinct flows are formally established:
    1. **Primary ASIC Target (SRAM Macro Based)**: Document requirements for multi-banked SkyWater 130nm OpenRAM macros (e.g. 2 KiB / 4 KiB 1RW1R macros).
    2. **Diagnostic & Scaled Experiment (Standard-Cell Based)**: Provide diagnostic synthesis reports showing the register overhead of mapping memory arrays, and provide parameterizable memory wrappers for scaled physical design tests (e.g., 2 KiB IMEM / 2 KiB DMEM).
  * Neither flow modifies the architectural specification of the 64 KiB + 64 KiB system.

### 2.3 Clock Tree Synthesis (CTS)
* Clock root: `clk_i`
* Standard clock buffers: `sky130_fd_sc_hd__clkbuf_*`
* Max slew: `0.5 ns`
* Max capacitance: `0.2 pF`

### 2.4 Asynchronous Inputs and Synchronizers
* External pins `uart_rx_i`, `spi_miso_i`, and `ext_irq_i` are synchronized using 2-stage flip-flop synchronizers inside their respective peripheral modules.
* Timing exception (`set_false_path`) is applied strictly to the input pad to the first synchronizer flip-flop (`D` pin), leaving the synchronous path between stage 1 and stage 2 fully constrained.
* Active-low reset `rst_ni` is synchronous internally and constrained as a standard recovery/removal or synchronous signal.
