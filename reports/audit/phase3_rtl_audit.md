# Phase 3 Hazard Detection and Forwarding Audit Report

- **Target Files**: `rtl/core/hazard_unit.sv`, `rtl/core/forwarding_unit.sv`, `testbench/system/tb_hazard_integration.sv`, `testbench/system/tb_cpu_forwarding.sv`
- **Status**: `IMPLEMENTED` (Simulation `NOT RUN` on Windows host — `iverilog` unavailable)

## Audit Findings & Fixes
1. **FIND-P3-01 (CRITICAL — Fixed)**: `testbench/system/tb_hazard_integration.sv` (line 157) and `testbench/system/tb_cpu_forwarding.sv` (line 104) loaded 32-bit instructions into `u_imem.mem[i]`, which is an 8-bit byte array (`logic [7:0] mem`), truncating every instruction to 8 bits and misaligning byte addresses.
   - **Fix**: Updated `load_imem` in both testbenches to call `u_imem.write_word(i * 4, prog[i])`.
2. **Hazard & Forwarding RTL Audit**:
   - `forwarding_unit.sv`: EX/MEM priority (`2'b10`) over MEM/WB (`2'b01`), `x0` exclusion (`rd != 5'd0`), `reg_write` and `valid` qualification, and `!ex_mem_mem_read_i` exclusion verified.
   - `cpu_core.sv`: Store data (`rs2`), branch operands (`rs1`, `rs2`), and JALR base (`rs1`) all consume forwarded operands.
   - `hazard_unit.sv`: Load-use inserts exactly 1 bubble (`stall_if`, `stall_id`, `bubble_id_ex`); `lsu_busy` freezes all pipeline stages while holding `id_ex_reg` so a pending EX branch redirect is preserved and executes immediately when `lsu_busy` clears.
