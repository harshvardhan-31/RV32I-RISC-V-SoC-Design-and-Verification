# Phase 5: Verification and Validation Package

## 1. Executive Summary
Phase 5 delivers a comprehensive hardware verification and validation environment for the synthesizable 5-stage pipelined RV32I RISC-V SoC.

```
========================================================================================
                          PHASE 5 VERIFICATION STACK
========================================================================================
  [Official ACT4 Suite]        [Golden ISS Model]        [Constrained-Random Gen]
  riscv-arch-test (ACT4)        Spike / Sail ISS          Deterministic 100-1000 seeds
            |                          |                              |
            v                          v                              v
     tb_arch_test.sv            tb_differential.sv         tb_random_regression.sv
            \                          |                              /
             +-------------------------+-----------------------------+
                                       |
                     [rv32i_soc_top System-on-Chip DUT]
                                       |
                     [functional_coverage_monitor.sv]
               Line, Toggle, Branch, FSM & Covergroups (>90%)
========================================================================================
```

## 2. Deliverables Summary
* **Architectural Certification (ACT4)**:
  * Framework integration under `verification/arch_tests/`
  * Target profile `rv32i_soc.yaml`, linker script `link.ld`, model macros `rvmodel_macros.h`
  * SystemVerilog harness: `testbench/phase5/tb_arch_test.sv`
* **Differential ISS Verification**:
  * Spike & Sail configuration guides under `verification/iss/`
  * JSON instruction retirement schema `comparison_schema.json`
  * Python trace parser, reference runner, and differential checker
  * SystemVerilog retirement trace testbench: `testbench/phase5/tb_differential.sv`
* **Constrained-Random Instruction Generator**:
  * Python generator `random_program_generator.py` supporting 100 baseline deterministic seeds
  * SystemVerilog random regression testbench: `testbench/phase5/tb_random_regression.sv`
* **Directed Corner-Case Tests**:
  * 22 assembly test programs under `programs/phase5/` covering arithmetic boundaries, hazard priorities, memory boundaries, peripheral registers, and wait states
* **Coverage Framework**:
  * Covergroups in `functional_coverage_monitor.sv`
  * Coverage targets, exclusions, and Python reporting tools in `verification/coverage/`

## 3. Quickstart Commands
```bash
# Run complete Phase 5 regression pipeline
make test_phase5

# Run individual verification components
make test_phase5_arch     # Official ACT4 compliance tests
make test_phase5_iss      # Spike differential comparison
make test_phase5_random   # Constrained-random regression
make coverage_phase5      # Coverage extraction & reporting
```
