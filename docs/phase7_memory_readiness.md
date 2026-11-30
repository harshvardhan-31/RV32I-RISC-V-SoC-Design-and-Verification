# Phase 7 Memory Readiness and ASIC Implementation Gate

## 1. Storage Architecture Overview
The RV32I RISC-V SoC specifies a Harvard memory architecture comprising:
* **Instruction Memory (`instruction_memory.sv`)**: 64 KiB = 16,384 words × 32 bits = 524,288 bits.
* **Data Memory (`data_memory.sv`)**: 64 KiB = 16,384 words × 32 bits = 524,288 bits.
* **Total Storage**: **128 KiB = 1,048,576 storage bits** (1,048,576 flip-flops if unmapped).

---

## 2. Hard Macro Strategy and Collateral Requirements

### 2.1 Target SRAM Hard Macro
* **Selected Building Block**: OpenRAM SkyWater SKY130 macro:
  `sky130_sram_2kbyte_1rw1r_32x512_8`
  * Capacity: 2,048 bytes (2 KiB)
  * Organization: 512 words × 32 bits
  * Ports: 1 Read/Write port, 1 Read-only port (1RW1R)
  * Byte Write Mask: 4 independent 8-bit write strobes (`wmask[3:0]`)
  * Read Latency: 1 clock cycle synchronous

### 2.2 Macro Banking and Hierarchy Requirements
To construct the ratified 64 KiB + 64 KiB architecture:
* **Instruction Memory (64 KiB)**: Requires **32 macro instances** organized in an 8×4 or 16×2 spatial floorplan bank.
  * Upper address bits `addr_i[15:11]` select 1 of 32 macros via chip-select decoding.
* **Data Memory (64 KiB)**: Requires **32 macro instances** with 4-bit byte-enable lines connected to `wmask[3:0]`.
* **Total Macro Count**: **64 SRAM hard macros**.

### 2.3 Required Technology Collateral per Macro
To integrate into Yosys and OpenROAD, each macro requires:
1. Behavioral Verilog Simulation Model (`.v`)
2. Timing Liberty Models (`.lib`) across PVT corners (TT 1.8V 25°C, SS 1.6V 100°C, FF 1.98V -40°C)
3. Physical Abstract LEF (`.lef`) with obstruction layers and pin locations
4. Layout GDSII (`.gds`)
5. SPICE / CDL Netlist for LVS verification (`.sp` / `.cdl`)

---

## 3. Memory Readiness Gate Assessment

| Item | Requirement | Status | Audit Findings & Blocker Analysis |
| :--- | :--- | :--- | :--- |
| **OpenRAM Compiler** | Installed in environment | **Missing** | OpenRAM compiler is not installed on host workstation. |
| **SRAM Behavioral Model** | 2 KiB 1RW1R Verilog model | **Available** | Standard OpenRAM behavioral templates available in open source. |
| **SRAM Timing Liberty** | `.lib` with pin-to-pin delays | **Missing** | Characterized `.lib` for SKY130 2 KiB macro absent from repository. |
| **Physical LEF Abstract**| Layer pin blockage definition | **Missing** | Physical LEF absent; required for OpenROAD macro placement. |
| **GDSII Layout** | Full layout database | **Missing** | Required for final full-chip GDS stream-out. |
| **Overall Gate Status** | Full 64-macro SoC sign-off | **BLOCKED** | **Full-chip ASIC sign-off is gated upon OpenRAM macro compilation.** |

---

## 4. Scaled Physical-Design Experiment Policy

In strict accordance with project specifications:
1. **No Fake SRAM Macros**: We do NOT fabricate empty or dummy LEF/GDS files.
2. **No Unviable DFF Substitution**: We do NOT synthesize 1,048,576 bits into standard-cell flip-flops and falsely label it an ASIC design.
3. **Scaled Smoke Test Experiment**:
   * For physical flow validation (floorplanning, placement, CTS, and routing), a parameterizable configuration with **2 KiB Instruction RAM** and **2 KiB Data RAM** is supported.
   * This configuration must be explicitly labeled:
     **`SCALED PHYSICAL-DESIGN EXPERIMENT – NOT FULL SOC IMPLEMENTATION`**.
   * It exercises the complete flow and standard-cell core without exceeding placement limits.
   * It never replaces the official 64 KiB + 64 KiB architectural baseline.
