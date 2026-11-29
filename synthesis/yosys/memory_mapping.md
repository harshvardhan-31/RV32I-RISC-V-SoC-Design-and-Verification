# Memory Mapping and Inference Analysis

## 1. Storage Architecture
* **Instruction Memory (`instruction_memory.sv`)**:
  * Depth: 16,384 words (32-bit width) = 64 KiB
  * Ports: 1 Synchronous Read Port
* **Data Memory (`data_memory.sv`)**:
  * Depth: 16,384 words (32-bit width) = 64 KiB
  * Ports: 1 Synchronous Read/Write Port with 4-bit byte write enable (`be_i[3:0]`)

## 2. Yosys Memory Inference Behavior
* In generic synthesis without `-nomap`, Yosys detects the 2D logic arrays `reg [31:0] mem [0:16383]` and infers `$mem_v2` memory cells.
* If forced to map to logic gates (`memory_map`), Yosys decomposes these cells into 1,048,576 D-flip-flops (`$dff`) plus wide multiplexer trees (14-bit address decode).
* **Storage Footprint**:
  * Flip-flops: >1,048,576
  * Mux cells: >1,000,000
  * Estimated Standard Cell Area: > 25 mm² in SkyWater 130nm.

## 3. Macro Mapping Recommendations
To avoid standard-cell bloat:
* The 64 KiB arrays must be bound to hard macro instances (e.g. OpenRAM multi-banked SRAM blocks) or black-boxed during initial logic synthesis of the core logic.
