# Phase 6 Clock Tree Synthesis (CTS)

## 1. Clock Distribution Architecture
* **Clock Root**: `clk_i`
* **CTS Engine**: TritonCTS (H-tree synthesis with balanced buffer insertion)
* **Target Clock Cells**:
  * Root buffer: `sky130_fd_sc_hd__clkbuf_16`
  * Branch buffers: `sky130_fd_sc_hd__clkbuf_4`, `sky130_fd_sc_hd__clkbuf_8`
* **Routing Layers for Clock**:
  * Preferred layers: `met3` and `met4` (lower sheet resistance, shielded routing)

## 2. Clock Tree Targets
* Target maximum skew: `< 0.35 ns`
* Target maximum slew: `< 0.50 ns`
* Target insertion latency: `< 1.8 ns`
