# Phase 2 RV32I Processor RTL Audit Report

- **Target Directory**: `rtl/core/`
- **Status**: `IMPLEMENTED` (Simulation `NOT RUN` on Windows host — `iverilog` unavailable)

## Module Coverage (12 Modules)
- `pc_unit.sv`, `if_id_reg.sv`, `instruction_decoder.sv`, `immediate_generator.sv`, `control_unit.sv`, `register_file.sv`, `id_ex_reg.sv`, `alu.sv`, `ex_mem_reg.sv`, `load_store_unit.sv`, `mem_wb_reg.sv`, `cpu_core.sv`.

## Key Findings & Fixes
1. **FIND-P2-01 (CRITICAL — Fixed)**: `cpu_core.sv` latched `if_pc` / `if_pc_plus4` directly into `if_id_reg` alongside `imem_rdata_i`, even though `instruction_memory` and `instruction_memory_model` have 1-cycle synchronous read latency. Because `pc_unit` increments `pc_q` on the fetch cycle, `id_pc` was skewed by `+4` for every instruction (breaking `AUIPC`, `JAL`, and `BEQ/BNE/BLT/BGE` target/link addresses), and pre-redirect in-flight fetches could leak into `if_id_reg` on the cycle after `redirect_valid`.
   - **Fix**: Added `if_fetch_valid_q`, `if_fetch_pc_q`, and a 1-entry skid buffer (`if_skid_valid_q`, `if_skid_pc_q`, `if_skid_instr_q`) in `rtl/core/cpu_core.sv`. Redirects (`redirect_valid && !pc_stall`) squash both in-flight and skid fetches.
2. **RV32I Instruction & Datapath Audit**:
   - `instruction_decoder.sv` & `control_unit.sv`: Correctly decode LUI, AUIPC, JAL, JALR, all 6 branches, all 5 loads, all 3 stores, all I/R ALU ops, FENCE, and distinguish ECALL (`funct12=0x000`) from EBREAK (`funct12=0x001`) without inventing CSR/trap hardware.
   - `immediate_generator.sv`: I, S, B, U, J sign-extension and bit placement verified.
   - `register_file.sv`: `x0` hardwired to 0; synchronous write, combinational read.
   - `alu.sv`: Signed/unsigned `SLT`/`SLTU`, arithmetic right shift `SRA` (`$signed(op_a_i) >>> shamt`), 5-bit `shamt`, all 6 branch conditions verified.
   - `load_store_unit.sv`: Byte enables and sign/zero extension for `LB/LH/LW/LBU/LHU/SB/SH/SW` verified.
